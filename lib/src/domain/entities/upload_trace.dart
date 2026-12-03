import 'tool_run.dart';

enum UploadTraceStatus { running, done, failed }

class TraceEventSnapshot {
  const TraceEventSnapshot({
    required this.name,
    required this.status,
    this.errorMessage = '',
    this.runId = '',
    this.at,
  });

  final String name;
  final String status;
  final String errorMessage;
  final String runId;
  final DateTime? at;
}

/// GetTrace `events`는 오래된 순. 같은 [name]이 여러 줄이면
/// `succeeded`/`failed`/`canceled` 중 **마지막 종결**을 쓰고, 없으면 **마지막** 줄.
/// 여정 완료 여부는 [TraceSnapshot.status] / [TraceSnapshot.lastEvent]로 판정한다.
TraceEventSnapshot? traceEventNamed(
  Iterable<TraceEventSnapshot> events,
  String name,
) {
  final want = name.trim();
  if (want.isEmpty) {
    return null;
  }
  TraceEventSnapshot? last;
  TraceEventSnapshot? lastTerminal;
  for (final event in events) {
    if (event.name.trim() != want) {
      continue;
    }
    last = event;
    final status = event.status.trim().toLowerCase();
    if (status == 'succeeded' ||
        status == 'failed' ||
        status == 'canceled' ||
        status == 'cancelled') {
      lastTerminal = event;
    }
  }
  return lastTerminal ?? last;
}

/// ListTracesResponse.stage_counts 한 줄. stageId는 receive·register·postprocess·embed·done.
class TraceStageCountSnapshot {
  const TraceStageCountSnapshot({
    required this.stageId,
    this.running = 0,
    this.done = 0,
    this.failed = 0,
  });

  final String stageId;
  final int running;
  final int done;
  final int failed;

  int get total => running + done + failed;

  bool get hasFailed => failed > 0;
}

/// ListTraces 한 응답. 집계는 page_size·page_token과 무관한 조건 전체.
class TraceListPage {
  const TraceListPage({
    required this.items,
    required this.nextPageToken,
    this.totalCount = 0,
    this.runningCount = 0,
    this.doneCount = 0,
    this.failedCount = 0,
    this.stageCounts = const [],
  });

  final List<TraceSnapshot> items;
  final String nextPageToken;
  final int totalCount;
  final int runningCount;
  final int doneCount;
  final int failedCount;
  final List<TraceStageCountSnapshot> stageCounts;

  bool get doesHaveMore => nextPageToken.isNotEmpty;
}

class TraceSnapshot {
  const TraceSnapshot({
    required this.traceId,
    required this.lastEvent,
    required this.status,
    required this.errorMessage,
    this.fileName = '',
    this.progressPercent = 0,
    this.run,
    this.events = const [],
    this.uploadId = '',
    this.stalled = false,
    this.registrable = false,
    this.keptUntil,
    this.totalBytes = 0,
    this.receivedBytes = 0,
    this.createdByName = '',
    this.stage = '',
  });

  final String traceId;
  final String fileName;
  final String lastEvent;
  final UploadTraceStatus status;
  final String errorMessage;
  final double progressPercent;
  final ToolRunSnapshot? run;
  final List<TraceEventSnapshot> events;
  final String uploadId;
  final bool stalled;
  final bool registrable;
  final DateTime? keptUntil;
  final int totalBytes;
  final int receivedBytes;
  final String createdByName;

  /// Trace.stage 매핑(receive·register·…). 비면 lastEvent로 stageId를 낸다.
  final String stage;

  bool get isTerminal {
    return status == UploadTraceStatus.done ||
        status == UploadTraceStatus.failed;
  }

  bool get canResumeUpload => stalled && uploadId.isNotEmpty;

  bool get canReregister => registrable && uploadId.isNotEmpty;

  String get stageId {
    if (stage.isNotEmpty) {
      return stage;
    }
    final event = lastEvent.trim();
    if (event.isEmpty) {
      return '';
    }
    final dot = event.indexOf('.');
    return dot <= 0 ? event : event.substring(0, dot);
  }

  /// 폴링 UI 갱신 여부 비교용. 바뀐 칸만 반영할 때 쓴다.
  String get pollSignature {
    final run = this.run;
    return [
      traceId,
      fileName,
      lastEvent,
      status.index,
      errorMessage,
      progressPercent.toStringAsFixed(1),
      uploadId,
      stalled,
      registrable,
      keptUntil?.millisecondsSinceEpoch ?? 0,
      totalBytes,
      receivedBytes,
      createdByName,
      stage,
      if (run != null) run.pollSignature,
      for (final event in events)
        '${event.name}|${event.status}|${event.errorMessage}|${event.runId}',
    ].join('·');
  }
}

class TraceException implements Exception {
  const TraceException(this.message);

  final String message;

  @override
  String toString() => message;
}
