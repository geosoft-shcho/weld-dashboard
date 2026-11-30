import 'package:flutter/foundation.dart';

import '../../../domain/entities/comparison_job_candidate.dart';
import '../../../domain/entities/pass_waveform_catalog.dart';
import '../../../domain/entities/quality_issue_board.dart';
import '../../../domain/entities/quality_job_media.dart';
import '../../../domain/entities/quality_result_report.dart';
import '../../../domain/entities/series_role.dart';
import '../../../domain/entities/waveform_row.dart';
import '../../../domain/entities/weld_pass.dart';
import '../../../domain/use_cases/get_report_set_use_case.dart';
import '../../../domain/use_cases/list_comparison_jobs_use_case.dart';
import '../../../domain/use_cases/list_quality_job_media_use_case.dart';
import '../../../domain/use_cases/list_quality_results_use_case.dart';
import '../../../domain/use_cases/load_comparison_passes_use_case.dart';
import '../../../domain/use_cases/load_pass_waveform_catalog_use_case.dart';
import '../../../domain/use_cases/load_pass_waveform_use_case.dart';
import '../../../domain/use_cases/pair_comparison_pass.dart';
import '../../../domain/use_cases/query_quality_issue_use_case.dart';
import '../../../domain/use_cases/resolve_pass_video_seek.dart';

class QualityIssueViewModel extends ChangeNotifier {
  QualityIssueViewModel({
    required LoadPassWaveformCatalogUseCase loadPassWaveformCatalogUseCase,
    required LoadPassWaveformUseCase loadPassWaveformUseCase,
    required ListComparisonJobsUseCase listComparisonJobsUseCase,
    required LoadComparisonPassesUseCase loadComparisonPassesUseCase,
    required QueryQualityIssueUseCase queryQualityIssueUseCase,
    required ListQualityResultsUseCase listQualityResultsUseCase,
    required ListQualityJobMediaUseCase listQualityJobMediaUseCase,
    required GetReportSetUseCase getReportSetUseCase,
    required this.commonKey,
    required this.jobId,
    String passId = '',
    String linkId = '',
  }) : _loadPassWaveformCatalogUseCase = loadPassWaveformCatalogUseCase,
       _loadPassWaveformUseCase = loadPassWaveformUseCase,
       _listComparisonJobsUseCase = listComparisonJobsUseCase,
       _loadComparisonPassesUseCase = loadComparisonPassesUseCase,
       _queryQualityIssueUseCase = queryQualityIssueUseCase,
       _listQualityResultsUseCase = listQualityResultsUseCase,
       _listQualityJobMediaUseCase = listQualityJobMediaUseCase,
       _getReportSetUseCase = getReportSetUseCase,
       _passId = passId,
       _linkId = linkId;

  final LoadPassWaveformCatalogUseCase _loadPassWaveformCatalogUseCase;
  final LoadPassWaveformUseCase _loadPassWaveformUseCase;
  final ListComparisonJobsUseCase _listComparisonJobsUseCase;
  final LoadComparisonPassesUseCase _loadComparisonPassesUseCase;
  final QueryQualityIssueUseCase _queryQualityIssueUseCase;
  final ListQualityResultsUseCase _listQualityResultsUseCase;
  final ListQualityJobMediaUseCase _listQualityJobMediaUseCase;
  final GetReportSetUseCase _getReportSetUseCase;
  final String commonKey;
  final String jobId;

  PassWaveformCatalog? _catalog;
  QualityIssueBoard? _board;
  List<QualityResultReport> _qualityReports = const [];
  List<QualityScanPdf> _reportPdfs = const [];
  List<QualityJobMedia> _jobMedia = const [];
  List<QualityJobMedia>? _jobMediaCache;
  String _jobMediaCacheJobId = '';
  String _jobMediaNextPageToken = '';
  bool _isLoadingMoreJobMedia = false;
  String _selectedJobMediaId = '';
  String _focusedMediaId = '';
  String? _selectedReportSetId;
  int _reportPdfPage = 1;
  bool _didLoadQualityResults = false;
  String _passId;
  String _comparisonJobId = '';
  List<ComparisonJobCandidate> _comparisonJobs = const [];
  List<WeldPass> _comparisonPasses = const [];
  String _comparisonNextPageToken = '';
  String _comparisonError = '';
  bool _isComparisonPageLoading = false;
  String _linkId;
  int? _pendingSeekToMs;
  int? _chartTimeNs;
  int? _videoSeekMs;
  String _videoSeekAssetId = '';
  String _videoSeekNotice = '';
  int _seekToken = 0;
  String _normalize = 'raw';
  bool _showMaster = false;
  bool _showBeginner = true;
  bool _showRobot = false;
  bool _isLoading = false;
  bool _isContentLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  String _contentError = '';
  int _loadVersion = 0;
  int _mediaLoadVersion = 0;

  QualityIssueBoard? get board => _board;
  List<QualityResultReport> get qualityReports => _qualityReports;
  List<QualityScanPdf> get reportPdfs => _reportPdfs;
  List<QualityJobMedia> get jobMedia => _jobMedia;
  bool get hasMoreJobMedia => _jobMediaNextPageToken.isNotEmpty;
  bool get isLoadingMoreJobMedia => _isLoadingMoreJobMedia;
  String get selectedJobMediaId => _selectedJobMediaId;
  String get focusedMediaId => _focusedMediaId;
  String? get selectedReportSetId => _selectedReportSetId;
  int get reportPdfPage => _reportPdfPage;
  bool get didLoadQualityResults => _didLoadQualityResults;
  String get selectedPassId => _passId;
  String get selectedComparisonJobId => _comparisonJobId;
  List<ComparisonJobCandidate> get comparisonJobs => _comparisonJobs;
  String get comparisonError => _comparisonError;
  String get normalize => _normalize;
  String get waveformNotice => _catalog?.waveformNotice ?? '';
  int? get pendingSeekToMs => _pendingSeekToMs;
  int? get chartTimeNs => _chartTimeNs;
  int? get videoSeekMs => _videoSeekMs;
  String get videoSeekAssetId => _videoSeekAssetId;
  String get videoSeekNotice => _videoSeekNotice;
  int get seekToken => _seekToken;
  bool get showMaster => _showMaster;
  bool get showBeginner => _showBeginner;
  bool get showRobot => _showRobot;
  bool get isLoading => _isLoading;
  bool get isContentLoading => _isContentLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  String get contentError => _contentError;
  String get selectedLinkId => _linkId;

  Future<void> loadBoard() {
    return _loadCatalog();
  }

  Future<void> _reloadPassContent() {
    return _reloadComparisonWaveform();
  }

  Future<void> _loadCatalog() async {
    final version = ++_loadVersion;
    _isLoading = true;
    _isContentLoading = false;
    _hasError = false;
    _errorMessage = '';
    _contentError = '';
    _didLoadQualityResults = false;
    _qualityReports = const [];
    _reportPdfs = const [];
    _selectedReportSetId = null;
    _reportPdfPage = 1;
    _jobMedia = const [];
    _jobMediaCache = null;
    _jobMediaCacheJobId = '';
    _jobMediaNextPageToken = '';
    _isLoadingMoreJobMedia = false;
    _selectedJobMediaId = '';
    _focusedMediaId = '';
    _clearVideoSeek();
    _clearComparison();
    notifyListeners();
    try {
      final loaded = await Future.wait<Object>([
        _listQualityResultsUseCase.execute(jobId: jobId),
        _loadPassWaveformCatalogUseCase.execute(
          commonKey: commonKey,
          jobId: jobId,
          passId: _passId,
          normalize: _normalize,
        ),
      ]);
      if (version != _loadVersion) {
        return;
      }
      _qualityReports = loaded[0] as List<QualityResultReport>;
      _didLoadQualityResults = jobId.isNotEmpty;
      final catalog = loaded[1] as PassWaveformCatalog;
      final pdfsFuture = _loadReportPdfs(_qualityReports);
      _catalog = catalog;
      _applyLoadedNormalize(catalog);
      _revealTargetSeries(catalog.waveformRows);
      _applyQuery();
      final passId = _passIdForMedia();
      if (_passId.isEmpty && passId.isNotEmpty) {
        _passId = passId;
        _applyQuery();
      }
      final mediaFuture = _loadJobMediaForPass(_passId);
      _reportPdfs = await pdfsFuture;
      if (version != _loadVersion) {
        return;
      }
      _selectFirstInspection();
      await mediaFuture;
      if (version != _loadVersion) {
        return;
      }
      _clearComparison();
      await _loadComparisonJobPage(version: version, pageToken: '');
      final boardPassId = _board?.selectedPass?.passId ?? '';
      final loadedPassId =
          _catalog?.waveformRows.firstOrNull?.passId ??
          _catalog?.passes.firstOrNull?.passId ??
          '';
      if (boardPassId.isNotEmpty && boardPassId != loadedPassId) {
        _passId = boardPassId;
        await _replaceCatalogWaveform(version: version);
      }
    } catch (error) {
      if (version != _loadVersion) {
        return;
      }
      if (_didLoadQualityResults) {
        _contentError = error.toString();
      } else {
        _hasError = true;
        _errorMessage = error.toString();
        _board = null;
        _qualityReports = const [];
        _reportPdfs = const [];
        _selectedReportSetId = null;
        _clearComparison();
      }
    } finally {
      if (version == _loadVersion) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  void didSelectInspection({
    required String reportSetId,
    required int? originalPage,
  }) {
    _selectInspection(reportSetId: reportSetId, originalPage: originalPage);
    _noteScreenCommentChange();
    notifyListeners();
  }

  void _selectFirstInspection() {
    for (final report in _qualityReports) {
      if (report.inspections.isEmpty) {
        continue;
      }
      final inspection = report.inspections.first;
      _selectInspection(
        reportSetId: report.reportSetId,
        originalPage: inspection.pageStart,
      );
      return;
    }
  }

  void _selectInspection({
    required String reportSetId,
    required int? originalPage,
  }) {
    final index = _reportPdfs.indexWhere(
      (pdf) => pdf.reportSetId == reportSetId,
    );
    _selectedReportSetId = reportSetId;
    _focusedMediaId = 'report:$reportSetId';
    final setPageStart = index >= 0 ? _reportPdfs[index].setPageStart : null;
    _reportPdfPage = _pageInSplitPdf(originalPage, setPageStart);
  }

  Future<List<QualityScanPdf>> _loadReportPdfs(
    List<QualityResultReport> reports,
  ) async {
    final reportSetIds = <String>[];
    final seen = <String>{};
    for (final report in reports) {
      final reportSetId = report.reportSetId;
      if (reportSetId.isEmpty || !seen.add(reportSetId)) {
        continue;
      }
      reportSetIds.add(reportSetId);
    }
    if (reportSetIds.isEmpty) {
      return const [];
    }
    return Future.wait([
      for (final reportSetId in reportSetIds) _loadOneReportPdf(reportSetId),
    ]);
  }

  Future<QualityScanPdf> _loadOneReportPdf(String reportSetId) async {
    try {
      final detail = await _getReportSetUseCase.execute(
        reportSetId: reportSetId,
      );
      return QualityScanPdf(
        reportSetId: detail.summary.reportSetId,
        url: detail.pdfUrl,
        setPageStart: detail.summary.pageStart,
        fileName: detail.pdfFileName,
      );
    } catch (_) {
      return QualityScanPdf(
        reportSetId: reportSetId,
        url: '',
        setPageStart: null,
      );
    }
  }

  int _pageInSplitPdf(int? originalPage, int? setPageStart) {
    if (originalPage == null || setPageStart == null) {
      return 1;
    }
    final page = originalPage - setPageStart + 1;
    return page < 1 ? 1 : page;
  }

  void didSelectFocusedMedia(String focusedMediaId) {
    if (_focusedMediaId == focusedMediaId) {
      return;
    }
    if (focusedMediaId.startsWith('asset:')) {
      didSelectJobMedia(focusedMediaId.substring('asset:'.length));
      return;
    }
    if (!focusedMediaId.startsWith('report:')) {
      return;
    }
    final reportSetId = focusedMediaId.substring('report:'.length);
    if (_selectedReportSetId != reportSetId) {
      _reportPdfPage = 1;
    }
    _videoSeekNotice = '';
    _focusedMediaId = focusedMediaId;
    _selectedReportSetId = reportSetId;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didSelectJobMedia(String assetId) {
    if (_selectedJobMediaId == assetId) {
      return;
    }
    for (final item in _jobMedia) {
      if (item.assetId == assetId) {
        _selectedJobMediaId = assetId;
        _focusedMediaId = 'asset:$assetId';
        _videoSeekNotice = '';
        _noteScreenCommentChange();
        notifyListeners();
        return;
      }
    }
  }

  void didSelectPass(String passId) {
    if (_passId == passId) {
      return;
    }
    _passId = passId;
    _linkId = '';
    _chartTimeNs = null;
    _noteScreenCommentChange();
    _loadJobMediaForPass(passId);
    if (_comparisonPasses.isNotEmpty) {
      _reloadComparisonWaveform();
      return;
    }
    _reloadPassContent();
  }

  Future<void> didSelectComparisonJob(String comparisonJobId) async {
    if (_comparisonJobId == comparisonJobId) {
      return;
    }
    _comparisonJobId = comparisonJobId;
    _comparisonError = '';
    if (comparisonJobId.isEmpty) {
      _comparisonPasses = const [];
      await _reloadComparisonWaveform();
      return;
    }
    final version = ++_loadVersion;
    _isContentLoading = true;
    notifyListeners();
    try {
      final passes = await _loadComparisonPassesUseCase.execute(
        jobId: comparisonJobId,
      );
      if (version != _loadVersion) {
        return;
      }
      _comparisonPasses = passes;
      _showMaster = true;
    } catch (_) {
      if (version != _loadVersion) {
        return;
      }
      _comparisonPasses = const [];
      _comparisonError = '비교 작업을 불러오지 못했습니다.';
      await _reloadComparisonWaveformAt(version);
      return;
    }
    await _reloadComparisonWaveformAt(version);
  }

  void didSelectNormalize(String normalize) {
    if (_normalize == normalize) {
      return;
    }
    _normalize = normalize;
    _noteScreenCommentChange();
    _reloadComparisonWaveform();
  }

  Future<void> didOpenComparisonJobs() async {
    final pageToken = _comparisonNextPageToken;
    if (pageToken.isEmpty || _isComparisonPageLoading) {
      return;
    }
    _isComparisonPageLoading = true;
    final version = _loadVersion;
    try {
      await _loadComparisonJobPage(version: version, pageToken: pageToken);
    } finally {
      _isComparisonPageLoading = false;
      if (version == _loadVersion) {
        notifyListeners();
      }
    }
  }

  void didSelectLink(String linkId) {
    if (_linkId == linkId) {
      return;
    }
    _linkId = linkId;
    final previousPassId = _passId;
    final catalog = _catalog;
    if (catalog != null) {
      for (final link in catalog.links) {
        if (link.linkId == linkId) {
          _passId = link.passId;
          break;
        }
      }
    }
    if (_passId != previousPassId) {
      _chartTimeNs = null;
      _loadJobMediaForPass(_passId);
      if (_comparisonPasses.isNotEmpty) {
        _reloadComparisonWaveform();
      } else {
        _reloadPassContent();
      }
    } else {
      _applyQuery();
      notifyListeners();
    }
  }

  void didTapBand(String linkId) {
    if (_linkId == linkId) {
      return;
    }
    _linkId = linkId;
    _applyQuery();
    notifyListeners();
  }

  void didTapWaveformTime(int timeMs) {
    final clamped = timeMs < 0 ? 0 : timeMs;
    _chartTimeNs = clamped;
    _noteScreenCommentChange();
    if (_reportPdfs.isNotEmpty || _jobMedia.isNotEmpty) {
      _seekPassVideo(clamped);
      notifyListeners();
      return;
    }
    _pendingSeekToMs = clamped;
    notifyListeners();
  }

  void _seekPassVideo(int passOffsetNs) {
    final passStartedAt = _selectedPassStartedAt();
    if (passStartedAt == null) {
      _videoSeekNotice = '이 시각의 영상이 없습니다';
      return;
    }
    final videos = <PassVideoSpan>[];
    for (final item in _jobMedia) {
      final recordedAt = item.recordedAt;
      final durationNs = item.durationNs;
      if (!item.isVideo || recordedAt == null || durationNs == null) {
        continue;
      }
      videos.add(
        PassVideoSpan(
          assetId: item.assetId,
          recordedAt: recordedAt,
          durationNs: durationNs,
        ),
      );
    }
    final seek = resolvePassVideoSeek(
      passOffsetNs: passOffsetNs,
      passStartedAt: passStartedAt,
      focusedAssetId: _focusedVideoAssetId(),
      videos: videos,
    );
    if (seek == null) {
      _videoSeekNotice = '이 시각의 영상이 없습니다';
      return;
    }
    _videoSeekNotice = '';
    _selectedJobMediaId = seek.assetId;
    _focusedMediaId = 'asset:${seek.assetId}';
    _videoSeekMs = seek.seekMs;
    _videoSeekAssetId = seek.assetId;
    _seekToken++;
  }

  DateTime? _selectedPassStartedAt() {
    for (final pass in _catalog?.passes ?? const <WeldPass>[]) {
      if (pass.passId == _passId && pass.startedAt != null) {
        return pass.startedAt;
      }
    }
    return null;
  }

  String _focusedVideoAssetId() {
    if (!_focusedMediaId.startsWith('asset:')) {
      return '';
    }
    final assetId = _focusedMediaId.substring('asset:'.length);
    for (final item in _jobMedia) {
      if (item.assetId == assetId && item.isVideo) {
        return assetId;
      }
    }
    return '';
  }

  void _clearVideoSeek() {
    _chartTimeNs = null;
    _videoSeekMs = null;
    _videoSeekAssetId = '';
    _videoSeekNotice = '';
    _pendingSeekToMs = null;
  }

  void didTapToggleMaster(bool isOn) {
    _showMaster = isOn;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapToggleBeginner(bool isOn) {
    _showBeginner = isOn;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapToggleRobot(bool isOn) {
    _showRobot = isOn;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapReload() {
    loadBoard();
  }

  Future<void> _reloadComparisonWaveform() async {
    final version = ++_loadVersion;
    await _reloadComparisonWaveformAt(version);
  }

  Future<void> _reloadComparisonWaveformAt(int version) async {
    if (_catalog == null) {
      if (version == _loadVersion) {
        _isContentLoading = false;
        notifyListeners();
      }
      return;
    }
    _isContentLoading = true;
    _contentError = '';
    notifyListeners();
    try {
      await _replaceCatalogWaveform(version: version);
    } catch (error) {
      if (version != _loadVersion) {
        return;
      }
      _contentError = error.toString();
      _restoreSelectionFromBoard();
    } finally {
      if (version == _loadVersion) {
        _isContentLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> _replaceCatalogWaveform({required int version}) async {
    final catalog = _catalog;
    if (catalog == null) {
      return;
    }
    final item = catalog.historyItems.firstOrNull;
    final comparisonPassId = _comparisonPasses.isEmpty
        ? ''
        : pairComparisonPassId(
            targetPasses: catalog.passes,
            selectedPassId: _passId,
            comparisonPasses: _comparisonPasses,
          );
    final series = await _loadPassWaveformUseCase.execute(
      passId: _passId,
      commonKey: item?.commonKey.isNotEmpty == true
          ? item!.commonKey
          : commonKey,
      workerId: item?.workerId ?? '',
      comparisonPassId: comparisonPassId,
      normalize: _normalize,
    );
    if (version != _loadVersion) {
      return;
    }
    _catalog = PassWaveformCatalog(
      passes: catalog.passes,
      waveformRows: series.rows,
      links: catalog.links,
      qualityGroups: catalog.qualityGroups,
      historyItems: catalog.historyItems,
      workers: catalog.workers,
      context: catalog.context,
      compareSummary: series.compareSummary,
      waveformNotice: series.notice,
      didFallBackToRaw: series.didFallBackToRaw,
    );
    _applyLoadedNormalize(_catalog!);
    _applyQuery();
  }

  Future<void> _loadComparisonJobPage({
    required int version,
    required String pageToken,
  }) async {
    final contextData = _catalog?.context;
    if (contextData == null) {
      return;
    }
    try {
      final page = await _listComparisonJobsUseCase.execute(
        projectNo: contextData.projectNo,
        itemCode: contextData.itemCode,
        unitNo: contextData.unitNo,
        excludeJobId: jobId,
        pageToken: pageToken,
      );
      if (version != _loadVersion) {
        return;
      }
      final merged = pageToken.isEmpty
          ? <ComparisonJobCandidate>[]
          : [..._comparisonJobs];
      final seen = {for (final job in merged) job.jobId};
      for (final job in page.jobs) {
        if (seen.add(job.jobId)) {
          merged.add(job);
        }
      }
      _comparisonJobs = merged;
      _comparisonNextPageToken = page.nextPageToken;
    } catch (_) {
      if (version != _loadVersion || pageToken.isNotEmpty) {
        return;
      }
      _comparisonJobs = const [];
      _comparisonNextPageToken = '';
    }
  }

  void _applyLoadedNormalize(PassWaveformCatalog catalog) {
    if (catalog.didFallBackToRaw) {
      _normalize = 'raw';
    }
  }

  String _passIdForMedia() {
    if (_passId.isNotEmpty) {
      return _passId;
    }
    WeldPass? first;
    for (final pass in _catalog?.passes ?? const <WeldPass>[]) {
      if (pass.passId.isEmpty) {
        continue;
      }
      if (first == null || pass.passNo < first.passNo) {
        first = pass;
      }
    }
    return first?.passId ?? '';
  }

  Future<void> _ensureJobMediaCache() async {
    if (jobId.isEmpty) {
      _jobMediaCache = const [];
      _jobMediaCacheJobId = '';
      _jobMediaNextPageToken = '';
      return;
    }
    if (_jobMediaCache != null && _jobMediaCacheJobId == jobId) {
      return;
    }
    try {
      final page = await _listQualityJobMediaUseCase.execute(jobId: jobId);
      _jobMediaCache = page.items;
      _jobMediaCacheJobId = jobId;
      _jobMediaNextPageToken = page.nextPageToken;
    } catch (_) {
      _jobMediaCache = const [];
      _jobMediaCacheJobId = jobId;
      _jobMediaNextPageToken = '';
    }
  }

  void _applyJobMediaPassFilter(String passId) {
    final cache = _jobMediaCache ?? const <QualityJobMedia>[];
    _jobMedia = [
      for (final item in cache)
        if (item.passId == passId) item,
    ];
  }

  Future<void> _loadJobMediaForPass(String passId) async {
    final version = ++_mediaLoadVersion;
    _jobMedia = const [];
    _videoSeekMs = null;
    _videoSeekAssetId = '';
    _videoSeekNotice = '';
    _selectedJobMediaId = '';
    if (_focusedMediaId.startsWith('asset:')) {
      _focusedMediaId = '';
    }
    if (passId.isEmpty) {
      notifyListeners();
      return;
    }
    await _ensureJobMediaCache();
    if (version != _mediaLoadVersion) {
      return;
    }
    _applyJobMediaPassFilter(passId);
    _syncJobMediaSelection();
    notifyListeners();
  }

  Future<void> didTapLoadMoreJobMedia() async {
    final pageToken = _jobMediaNextPageToken;
    if (pageToken.isEmpty || _isLoadingMoreJobMedia || jobId.isEmpty) {
      return;
    }
    _isLoadingMoreJobMedia = true;
    notifyListeners();
    try {
      final page = await _listQualityJobMediaUseCase.execute(
        jobId: jobId,
        pageToken: pageToken,
      );
      final existing = _jobMediaCache ?? const <QualityJobMedia>[];
      final seen = {for (final item in existing) item.assetId};
      final merged = [...existing];
      for (final item in page.items) {
        if (seen.add(item.assetId)) {
          merged.add(item);
        }
      }
      _jobMediaCache = merged;
      _jobMediaCacheJobId = jobId;
      _jobMediaNextPageToken = page.nextPageToken;
      if (_passId.isNotEmpty) {
        _applyJobMediaPassFilter(_passId);
        _syncJobMediaSelection();
      }
    } catch (_) {
      // 더보기 실패 시 기존 목록·token 유지
    } finally {
      _isLoadingMoreJobMedia = false;
      notifyListeners();
    }
  }

  void _syncJobMediaSelection() {
    if (_focusedMediaId.startsWith('report:')) {
      final reportSetId = _focusedMediaId.substring('report:'.length);
      for (final pdf in _reportPdfs) {
        if (pdf.reportSetId == reportSetId) {
          return;
        }
      }
    }
    if (_focusedMediaId.startsWith('asset:')) {
      final assetId = _focusedMediaId.substring('asset:'.length);
      for (final item in _jobMedia) {
        if (item.assetId == assetId) {
          _selectedJobMediaId = assetId;
          return;
        }
      }
    }
    if (_reportPdfs.isNotEmpty) {
      final reportSetId = _selectedReportSetId ?? _reportPdfs.first.reportSetId;
      _focusedMediaId = 'report:$reportSetId';
      _selectedJobMediaId = '';
      return;
    }
    final visible = _jobMedia;
    for (final item in visible) {
      if (item.assetId == _selectedJobMediaId) {
        _focusedMediaId = 'asset:${item.assetId}';
        return;
      }
    }
    QualityJobMedia? firstPdf;
    QualityJobMedia? firstVideo;
    for (final item in visible) {
      if (!item.isVideo && firstPdf == null) {
        firstPdf = item;
      } else if (item.isVideo && firstVideo == null) {
        firstVideo = item;
      }
    }
    _selectedJobMediaId = (firstPdf ?? firstVideo)?.assetId ?? '';
    _focusedMediaId = _selectedJobMediaId.isEmpty
        ? ''
        : 'asset:$_selectedJobMediaId';
  }

  void _revealTargetSeries(List<WaveformRow> rows) {
    for (final row in rows) {
      switch (row.seriesRole) {
        case SeriesRole.master:
          _showMaster = true;
        case SeriesRole.beginner:
          _showBeginner = true;
        case SeriesRole.robot:
          _showRobot = true;
      }
    }
  }

  void _clearComparison() {
    _comparisonJobId = '';
    _comparisonJobs = const [];
    _comparisonPasses = const [];
    _comparisonNextPageToken = '';
    _comparisonError = '';
  }

  void _restoreSelectionFromBoard() {
    final board = _board;
    if (board == null) {
      return;
    }
    _passId =
        board.selectedPass?.passId ?? board.selectedGroup?.passId ?? _passId;
    _linkId = board.selectedLink?.linkId ?? _linkId;
  }

  void _applyQuery() {
    final catalog = _catalog;
    if (catalog == null) {
      return;
    }
    _board = _queryQualityIssueUseCase.execute(
      catalog: catalog,
      commonKey: commonKey,
      jobId: jobId,
      passId: _passId,
      linkId: _linkId,
    );
    final board = _board;
    if (board != null) {
      _passId =
          board.selectedPass?.passId ?? board.selectedGroup?.passId ?? _passId;
      _linkId = board.selectedLink?.linkId ?? _linkId;
      _syncJobMediaSelection();
    }
  }

  void didBeginScreenCommentCapture() {
    _isCapturingScreenComment = true;
    _screenCommentStartedAt = DateTime.now();
    _screenCommentRows
      ..clear()
      ..add(_screenCommentRow(0));
  }

  List<Map<String, Object?>> takeScreenCommentContext() {
    if (_screenCommentRows.isEmpty) {
      return [_screenCommentRow(0)];
    }
    return [
      for (final row in _screenCommentRows) Map<String, Object?>.from(row),
    ];
  }

  void _noteScreenCommentChange() {
    if (!_isCapturingScreenComment || _screenCommentStartedAt == null) {
      return;
    }
    final elapsed = DateTime.now().difference(_screenCommentStartedAt!);
    final tMs = elapsed.inMilliseconds < 0 ? 0 : elapsed.inMilliseconds;
    final row = _screenCommentRow(tMs);
    final previous = _screenCommentRows.last;
    if (_screenCommentSignature(previous) == _screenCommentSignature(row)) {
      return;
    }
    _screenCommentRows.add(row);
  }

  String _screenCommentSignature(Map<String, Object?> row) {
    return '${row['pass_id']}|${row['media']}|${row['range']}|${row['view']}';
  }

  Map<String, Object?> _screenCommentRow(int tMs) {
    final row = <String, Object?>{'t_ms': tMs, 'screen': 'quality'};
    final job = int.tryParse(jobId);
    if (job != null) {
      row['job_id'] = job;
    }
    final pass = int.tryParse(_passId);
    if (pass != null && pass != 0) {
      row['pass_id'] = pass;
    }
    final assetRaw = _focusedMediaId.startsWith('asset:')
        ? _focusedMediaId.substring('asset:'.length)
        : _selectedJobMediaId;
    final mediaId = int.tryParse(assetRaw);
    if (mediaId != null) {
      row['media'] = {'asset_id': mediaId};
    }
    final chartNs = _chartTimeNs;
    if (chartNs != null) {
      row['range'] = {'start_ns': chartNs, 'end_ns': chartNs};
    }
    final series = <String>[
      if (_showMaster) 'master',
      if (_showBeginner) 'worker',
      if (_showRobot) 'robot',
    ];
    final view = <String, Object?>{
      'basis': _normalize,
      if (series.isNotEmpty) 'series': series,
    };
    final comparePass = int.tryParse(_comparisonJobId);
    if (comparePass != null && comparePass != 0) {
      view['compare_pass_id'] = comparePass;
    }
    row['view'] = view;
    return row;
  }

  bool _isCapturingScreenComment = false;
  DateTime? _screenCommentStartedAt;
  final List<Map<String, Object?>> _screenCommentRows = [];

  @override
  void dispose() {
    _loadVersion++;
    _mediaLoadVersion++;
    super.dispose();
  }
}
