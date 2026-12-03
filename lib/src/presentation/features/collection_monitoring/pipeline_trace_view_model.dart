import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../domain/entities/pipeline_trace_graph.dart';
import '../../../domain/entities/upload_trace.dart';
import '../../../domain/use_cases/trace_use_case.dart';

class PipelineTraceViewModel extends ChangeNotifier {
  PipelineTraceViewModel({
    required this._traceUseCase,
  });

  /// ListTraces 한 페이지 크기.
  static const int recentPageSize = 80;

  final TraceUseCase _traceUseCase;

  Timer? _pollTimer;
  int _pollVersion = 0;

  List<TraceSnapshot> _traces = const [];
  TraceSnapshot? _selected;
  /// null = 전체(ListTraces status 비움).
  UploadTraceStatus? _statusFilter;
  bool _mineOnly = false;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasError = false;
  String _errorMessage = '';
  String _tracesSignature = '';
  String _selectionSignature = '';
  String _nextPageToken = '';
  int _totalCount = 0;
  int _runningCount = 0;
  int _doneCount = 0;
  int _failedCount = 0;
  List<TraceStageCountSnapshot> _stageCountRows = const [];

  List<TraceSnapshot> get traces => List.unmodifiable(_traces);
  TraceSnapshot? get selected => _selected;
  UploadTraceStatus? get statusFilter => _statusFilter;
  bool get mineOnly => _mineOnly;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  int get totalCount => _totalCount;
  bool get doesHaveMore => _nextPageToken.isNotEmpty;

  /// ListTraces 응답 순서(새것부터). 상태별 재정렬하지 않는다.
  List<TraceSnapshot> get visibleTraces => List.unmodifiable(_traces);

  /// 헤더용. total이 있으면 `표시 N / 전체 T`.
  String get listCountLabel {
    final shown = _traces.length;
    if (_totalCount > 0) {
      return '표시 $shown / 전체 $_totalCount';
    }
    return '표시 $shown';
  }

  /// ListTracesResponse 조건 전체 집계(목록 page와 무관).
  int get runningCount => _runningCount;

  int get doneCount => _doneCount;

  int get failedCount => _failedCount;

  Map<String, int> get stageCounts => {
        for (final row in _stageCountRows) row.stageId: row.total,
      };

  Map<String, bool> get stageHasFailed => {
        for (final row in _stageCountRows) row.stageId: row.hasFailed,
      };

  bool get doesShowToolStage => pipelineListHasToolStage(visibleTraces);

  bool get doesShowEmbedStage => pipelineListHasEmbedStage(visibleTraces);

  List<PipelineStageDef> get visibleStages {
    return [
      for (final stage in pipelineStages)
        if ((stage.id != 'tool' || doesShowToolStage) &&
            (stage.id != 'embed' || doesShowEmbedStage))
          stage,
    ];
  }

  /// 커맨드바 「새로고침 주기」와 동일. [intervalSeconds]≤0이면 자동 폴링 중지.
  void applyRefreshInterval(int intervalSeconds) {
    stopPolling();
    unawaited(refresh());
    if (intervalSeconds <= 0) {
      return;
    }
    _pollTimer = Timer.periodic(Duration(seconds: intervalSeconds), (_) {
      unawaited(refresh());
    });
  }

  void stopPolling() {
    _pollTimer?.cancel();
    _pollTimer = null;
  }

  @override
  void dispose() {
    stopPolling();
    super.dispose();
  }

  Future<void> refresh() async {
    final version = ++_pollVersion;
    final showLoading = _traces.isEmpty;
    _isLoadingMore = false;
    if (showLoading) {
      _isLoading = true;
      notifyListeners();
    }
    try {
      final page = await _traceUseCase.listTraces(
        pageSize: recentPageSize,
        pageToken: '',
        status: _statusFilter,
        mine: _mineOnly,
      );
      if (version != _pollVersion) {
        return;
      }
      final enriched = await _enrichListedWithGetTrace(
        page.items,
        version: version,
      );
      if (version != _pollVersion) {
        return;
      }
      final nextTracesSignature = _signatureOfTraces(enriched);
      final nextAggSignature = _signatureOfAggregates(page);
      var didChange = nextTracesSignature != _tracesSignature ||
          _nextPageToken != page.nextPageToken ||
          _totalCount != page.totalCount ||
          nextAggSignature != _signatureOfAggregatesStored();
      _traces = enriched;
      _tracesSignature = nextTracesSignature;
      _nextPageToken = page.nextPageToken;
      _applyAggregates(page);
      _hasError = false;
      _errorMessage = '';

      final selectedId = _selected?.traceId ?? '';
      if (selectedId.isNotEmpty) {
        TraceSnapshot? preloaded;
        for (final trace in enriched) {
          if (trace.traceId == selectedId && trace.events.isNotEmpty) {
            preloaded = trace;
            break;
          }
        }
        final selectionChanged = await _loadSelection(
          selectedId,
          version: version,
          preloaded: preloaded,
        );
        didChange = didChange || selectionChanged;
      }

      if (version != _pollVersion) {
        return;
      }
      if (showLoading) {
        _isLoading = false;
        notifyListeners();
        return;
      }
      if (didChange) {
        notifyListeners();
      }
    } catch (error) {
      if (version != _pollVersion) {
        return;
      }
      final message = error.toString();
      if (!_hasError || _errorMessage != message || showLoading) {
        _hasError = true;
        _errorMessage = message;
        _isLoading = false;
        _isLoadingMore = false;
        notifyListeners();
      }
    }
  }

  Future<void> didLoadMore() async {
    if (!doesHaveMore || _isLoading || _isLoadingMore) {
      return;
    }
    final version = _pollVersion;
    final pageToken = _nextPageToken;
    _isLoadingMore = true;
    notifyListeners();
    try {
      final page = await _traceUseCase.listTraces(
        pageSize: recentPageSize,
        pageToken: pageToken,
        status: _statusFilter,
        mine: _mineOnly,
      );
      if (version != _pollVersion) {
        return;
      }
      final enriched = await _enrichListedWithGetTrace(
        page.items,
        version: version,
      );
      if (version != _pollVersion) {
        return;
      }
      final existingIds = {for (final trace in _traces) trace.traceId};
      final appended = [
        for (final trace in enriched)
          if (!existingIds.contains(trace.traceId)) trace,
      ];
      if (appended.isNotEmpty) {
        _traces = [..._traces, ...appended];
        _tracesSignature = _signatureOfTraces(_traces);
      }
      _nextPageToken = page.nextPageToken;
      _applyAggregates(page);
      _isLoadingMore = false;
      _hasError = false;
      _errorMessage = '';
      notifyListeners();
    } catch (error) {
      if (version != _pollVersion) {
        return;
      }
      _isLoadingMore = false;
      _hasError = true;
      _errorMessage = error.toString();
      notifyListeners();
    }
  }

  void _applyAggregates(TraceListPage page) {
    _totalCount = page.totalCount;
    _runningCount = page.runningCount;
    _doneCount = page.doneCount;
    _failedCount = page.failedCount;
    _stageCountRows = page.stageCounts;
  }

  String _signatureOfAggregates(TraceListPage page) {
    return [
      page.totalCount,
      page.runningCount,
      page.doneCount,
      page.failedCount,
      for (final row in page.stageCounts)
        '${row.stageId}:${row.running}:${row.done}:${row.failed}',
    ].join('|');
  }

  String _signatureOfAggregatesStored() {
    return [
      _totalCount,
      _runningCount,
      _doneCount,
      _failedCount,
      for (final row in _stageCountRows)
        '${row.stageId}:${row.running}:${row.done}:${row.failed}',
    ].join('|');
  }

  /// 목록 선택: 항상 GetTrace로 상세(events)를 받아 그래프 path에 쓴다.
  Future<void> didSelectTrace(String traceId) async {
    if (traceId.isEmpty) {
      return;
    }
    if (_selected?.traceId == traceId) {
      return;
    }
    final version = _pollVersion;
    final changed = await _loadSelection(traceId, version: version);
    if (changed && _selected != null && _selected!.traceId == traceId) {
      _replaceTraceInList(_selected!);
    }
    notifyListeners();
  }

  void _replaceTraceInList(TraceSnapshot detail) {
    _traces = [
      for (final trace in _traces)
        if (trace.traceId == detail.traceId) detail else trace,
    ];
    _tracesSignature = _signatureOfTraces(_traces);
  }

  Future<void> didSelectStatusFilter(UploadTraceStatus? status) async {
    if (_statusFilter == status) {
      return;
    }
    _statusFilter = status;
    notifyListeners();
    await refresh();
  }

  Future<void> didToggleMineOnly(bool value) async {
    if (_mineOnly == value) {
      return;
    }
    _mineOnly = value;
    notifyListeners();
    await refresh();
  }

  void didClearSelection() {
    if (_selected == null) {
      return;
    }
    _selected = null;
    _selectionSignature = '';
    notifyListeners();
  }

  /// ListTraces 요약에 RUNNING(+선택) GetTrace events를 붙인다.
  Future<List<TraceSnapshot>> _enrichListedWithGetTrace(
    List<TraceSnapshot> listed, {
    required int version,
  }) async {
    final selectedId = _selected?.traceId ?? '';
    final ids = <String>{};
    for (final trace in listed) {
      if (trace.status == UploadTraceStatus.running) {
        ids.add(trace.traceId);
      }
    }
    if (selectedId.isNotEmpty) {
      ids.add(selectedId);
    }

    final details = <String, TraceSnapshot>{};
    if (ids.isNotEmpty) {
      await Future.wait([
        for (final id in ids)
          _fetchTraceDetail(id).then((detail) {
            if (detail != null) {
              details[id] = detail;
            }
          }),
      ]);
    }
    if (version != _pollVersion) {
      return listed;
    }

    return [
      for (final listedTrace in listed)
        details[listedTrace.traceId] ??
            _listedWithPriorEvents(listedTrace),
    ];
  }

  Future<TraceSnapshot?> _fetchTraceDetail(String traceId) async {
    try {
      return await _traceUseCase.getTrace(traceId: traceId);
    } catch (_) {
      return null;
    }
  }

  /// GetTrace를 안 부른 DONE/FAILED는 직전 폴링 events를 유지한다.
  TraceSnapshot _listedWithPriorEvents(TraceSnapshot listed) {
    if (listed.events.isNotEmpty) {
      return listed;
    }
    TraceSnapshot? prior;
    for (final trace in _traces) {
      if (trace.traceId == listed.traceId) {
        prior = trace;
        break;
      }
    }
    if (prior == null || prior.events.isEmpty) {
      return listed;
    }
    return TraceSnapshot(
      traceId: listed.traceId,
      fileName: listed.fileName,
      lastEvent: listed.lastEvent,
      status: listed.status,
      errorMessage: listed.errorMessage,
      progressPercent: listed.progressPercent,
      run: listed.run ?? prior.run,
      events: prior.events,
      uploadId: listed.uploadId,
      stalled: listed.stalled,
      registrable: listed.registrable,
      keptUntil: listed.keptUntil,
      totalBytes: listed.totalBytes,
      receivedBytes: listed.receivedBytes,
      createdByName: listed.createdByName,
      stage: listed.stage.isNotEmpty ? listed.stage : prior.stage,
    );
  }

  /// 선택이 바뀌었으면 true.
  /// [preloaded]는 폴링 enrich가 방금 받은 상세만 넘긴다. 목록 선택은 preloaded 없이 GetTrace.
  Future<bool> _loadSelection(
    String traceId, {
    required int version,
    TraceSnapshot? preloaded,
  }) async {
    try {
      final detail =
          preloaded ?? await _traceUseCase.getTrace(traceId: traceId);
      if (version != _pollVersion) {
        return false;
      }
      final nextSignature = detail.pollSignature;
      if (nextSignature == _selectionSignature) {
        return false;
      }
      _selected = detail;
      _selectionSignature = nextSignature;
      return true;
    } catch (_) {
      if (version != _pollVersion) {
        return false;
      }
      if (_selected == null) {
        return false;
      }
      _selected = null;
      _selectionSignature = '';
      return true;
    }
  }

  String _signatureOfTraces(List<TraceSnapshot> traces) {
    return [
      for (final trace in traces) trace.pollSignature,
    ].join('\n');
  }
}
