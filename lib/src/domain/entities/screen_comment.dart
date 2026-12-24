enum ScreenCommentSttKind {
  /// 글만 · 소리 없는 영상 등 — STT 줄이 없음.
  notRun,
  queued,
  running,
  succeeded,
  failed,
  canceled,
}

enum ScreenCommentTargetKind {
  asset,
  timeline,
  clipId,
  inspection,
  clipRange,
  job,
  passId,
  commentId,
}

/// Create/List에서 쓰는 코멘트 대상 한 줄.
class ScreenCommentTarget {
  const ScreenCommentTarget({
    required this.kind,
    this.targetId = '',
    this.jobId = '',
    this.assetId = '',
    this.startNs,
    this.endNs,
    this.locator = const <String, Object?>{},
    this.clipId = '',
    this.commentId = '',
    this.inspectionTable = '',
    this.inspectionRowId = '',
    this.passId = '',
    this.jobWhole = false,
  });

  /// 눈금자 시점 T.
  factory ScreenCommentTarget.timelinePoint({
    required String jobId,
    required int startNs,
    int? endNs,
  }) {
    return ScreenCommentTarget(
      kind: ScreenCommentTargetKind.timeline,
      jobId: jobId,
      startNs: startNs,
      endNs: endNs ?? startNs,
    );
  }

  /// 파일 있는 클립 바/차트 시점.
  factory ScreenCommentTarget.clipRangePoint({
    required String clipId,
    required int timelineStartNs,
    int? timelineEndNs,
    Map<String, Object?> locator = const <String, Object?>{},
  }) {
    return ScreenCommentTarget(
      kind: ScreenCommentTargetKind.clipRange,
      clipId: clipId,
      startNs: timelineStartNs,
      endNs: timelineEndNs ?? timelineStartNs,
      locator: locator,
    );
  }

  /// 태그·자막 등 파일 없는 클립.
  factory ScreenCommentTarget.clipWhole({required String clipId}) {
    return ScreenCommentTarget(
      kind: ScreenCommentTargetKind.clipId,
      clipId: clipId,
    );
  }

  final ScreenCommentTargetKind kind;
  final String targetId;
  final String jobId;
  final String assetId;
  final int? startNs;
  final int? endNs;
  final Map<String, Object?> locator;
  final String clipId;
  final String commentId;
  final String inspectionTable;
  final String inspectionRowId;
  final String passId;
  final bool jobWhole;

  bool sameAs(ScreenCommentTarget other) {
    if (kind != other.kind) {
      return false;
    }
    switch (kind) {
      case ScreenCommentTargetKind.asset:
        return assetId == other.assetId &&
            startNs == other.startNs &&
            endNs == other.endNs &&
            _sameBoxLocator(locator, other.locator);
      case ScreenCommentTargetKind.timeline:
        return jobId == other.jobId &&
            startNs == other.startNs &&
            endNs == other.endNs;
      case ScreenCommentTargetKind.clipId:
        return clipId == other.clipId;
      case ScreenCommentTargetKind.inspection:
        return inspectionTable == other.inspectionTable &&
            inspectionRowId == other.inspectionRowId;
      case ScreenCommentTargetKind.clipRange:
        return clipId == other.clipId &&
            startNs == other.startNs &&
            endNs == other.endNs &&
            _sameBoxLocator(locator, other.locator);
      case ScreenCommentTargetKind.job:
        return jobId == other.jobId;
      case ScreenCommentTargetKind.passId:
        return passId == other.passId;
      case ScreenCommentTargetKind.commentId:
        return commentId == other.commentId;
    }
  }
}

bool _sameBoxLocator(Map<String, Object?> left, Map<String, Object?> right) {
  return _locatorNumber(left['x']) == _locatorNumber(right['x']) &&
      _locatorNumber(left['y']) == _locatorNumber(right['y']) &&
      _locatorNumber(left['width']) == _locatorNumber(right['width']) &&
      _locatorNumber(left['height']) == _locatorNumber(right['height']);
}

double? _locatorNumber(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  return null;
}

/// 코멘트에 달린 라벨 하나. path는 맨 위 분류부터 이 라벨 이름까지.
class ScreenCommentLabel {
  const ScreenCommentLabel({
    required this.labelValueId,
    this.path = const [],
  });

  final String labelValueId;
  final List<String> path;

  String get pathDisplay => path.join(' > ');

  String get leafName => path.isEmpty ? '' : path.last;
}

enum ScreenCommentSourceKind {
  audio,
  video,
  stt,
}

/// 코멘트 원본 하나(음성 · 영상 · STT). STT면 assetId는 자막 파일(끝나기 전이면 '').
class ScreenCommentSource {
  const ScreenCommentSource({
    required this.kind,
    this.assetId = '',
    this.fromAssetId = '',
    this.runId = '',
    this.sttKind = ScreenCommentSttKind.notRun,
    this.errorMessage = '',
  });

  final ScreenCommentSourceKind kind;
  final String assetId;
  final String fromAssetId;
  final String runId;
  final ScreenCommentSttKind sttKind;
  final String errorMessage;
}

class ScreenCommentPlacement {
  const ScreenCommentPlacement({
    required this.clipId,
    required this.trackId,
    required this.timelineStartNs,
    required this.timelineEndNs,
  });

  final String clipId;
  final String trackId;
  final int timelineStartNs;
  final int timelineEndNs;
}

enum ScreenCommentOrigin {
  unspecified,
  manual,
  auto,
}

class ScreenComment {
  const ScreenComment({
    required this.commentId,
    this.jobId = '',
    this.passId = '',
    required this.body,
    required this.sttLabel,
    this.sttMessage = '',
    this.playClipId = '',
    this.playheadNs,
    this.title = '',
    this.sources = const [],
    this.createdByDisplayName = '',
    this.updatedByDisplayName = '',
    this.createdByAccountId = 0,
    this.updatedByAccountId = 0,
    this.authorDisplayName = '',
    this.authorAccountId = 0,
    this.origin = ScreenCommentOrigin.unspecified,
    this.runId = '',
    this.externalId = '',
    this.confidence,
    this.contextScreen = '',
    this.contextMediaAssetId = '',
    this.chartKind = '',
    this.chartChannel = '',
    this.chartUnit = '',
    this.startedAt,
    this.createdAt,
    this.updatedAt,
    this.targets = const [],
    this.placements = const [],
    this.parentCommentId = '',
    this.replyCount = 0,
    this.deletedAt,
    this.labels = const [],
  });

  final String commentId;
  final String jobId;
  final String passId;
  final String body;
  final String sttLabel;
  final String sttMessage;
  final String playClipId;
  final int? playheadNs;
  /// 제목(선택). 없으면 ''.
  final String title;
  /// 응답 전용. 음성 · 영상 · STT 원본, 서버 순서(STT는 받아쓴 파일 바로 다음).
  final List<ScreenCommentSource> sources;
  final String createdByDisplayName;
  final String updatedByDisplayName;
  final int createdByAccountId;
  final int updatedByAccountId;
  /// 화면에 보일 작성자. 비어 있으면 createdBy를 쓴다.
  final String authorDisplayName;
  final int authorAccountId;
  final ScreenCommentOrigin origin;
  final String runId;
  final String externalId;
  /// 응답 전용. AUTO 도구가 처음 낸 신뢰도 0~1. 없으면 null.
  final double? confidence;
  final String contextScreen;
  final String contextMediaAssetId;
  /// context view.chart.kind (예: timeseries).
  final String chartKind;
  /// context view.chart.channel (예: 전류).
  final String chartChannel;
  /// context view.chart.unit (예: A).
  final String chartUnit;
  final DateTime? startedAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<ScreenCommentTarget> targets;
  final List<ScreenCommentPlacement> placements;
  final String parentCommentId;
  final int replyCount;
  final DateTime? deletedAt;
  /// 응답 전용. 달린 라벨 전부, 단 순서.
  final List<ScreenCommentLabel> labels;

  bool get isDeleted => deletedAt != null;

  List<String> get labelValueIds => [
    for (final label in labels) label.labelValueId,
  ];

  /// 첫 라벨 번호. 라벨 하나 고르기 UI의 값. 없으면 ''.
  String get primaryLabelValueId =>
      labels.isEmpty ? '' : labels.first.labelValueId;

  /// 라벨마다 경로를 ` > `로 잇고(경로가 비면 '#번호') 라벨끼리 ` · `로 잇는다. 없으면 ''.
  String get labelPathDisplay => [
    for (final label in labels)
      label.path.isEmpty ? '#${label.labelValueId}' : label.pathDisplay,
  ].join(' · ');

  /// 표 좁은 칸용. 첫 라벨 이름. 없으면 ''.
  String get labelPathLeaf => labels.isEmpty ? '' : labels.first.leafName;

  /// 라벨 칩용. 라벨마다 이름(경로가 비면 '#번호').
  List<String> get labelLeafs => [
    for (final label in labels)
      label.leafName.isNotEmpty ? label.leafName : '#${label.labelValueId}',
  ];

  /// 라벨 칸 문자열. 라벨마다 이름을 ` · `로 잇는다. 없으면 ''.
  String get labelLeafsDisplay => labelLeafs.join(' · ');

  /// 라벨 칸 툴팁. 라벨마다 전체 경로를 줄바꿈으로 잇는다. 없으면 ''.
  String get labelPathsDisplay => [
    for (final label in labels)
      label.path.isEmpty ? '#${label.labelValueId}' : label.pathDisplay,
  ].join('\n');

  List<String> labelValueIdsWithPrimary(String valueId) =>
      replacePrimaryLabelValueId(labelValueIds, valueId);

  String get audioAssetId => _firstSourceAssetId(ScreenCommentSourceKind.audio);

  String get videoAssetId => _firstSourceAssetId(ScreenCommentSourceKind.video);

  /// 끝난 STT의 자막 파일. 없으면 ''.
  String get subtitleAssetId =>
      _firstSourceAssetId(ScreenCommentSourceKind.stt);

  String _firstSourceAssetId(ScreenCommentSourceKind kind) {
    for (final source in sources) {
      if (source.kind == kind && source.assetId.isNotEmpty) {
        return source.assetId;
      }
    }
    return '';
  }

  /// STT가 기다리거나 도는 중이면 true — 그동안 본문을 저장하면 붙던 글이 지워질 수 있다.
  bool get isSttInProgress => sources.any(
    (source) =>
        source.kind == ScreenCommentSourceKind.stt &&
        (source.sttKind == ScreenCommentSttKind.queued ||
            source.sttKind == ScreenCommentSttKind.running),
  );

  bool get canPlay => playClipId.isNotEmpty || videoAssetId.isNotEmpty;

  bool get isAutoOrigin => origin == ScreenCommentOrigin.auto;

  /// AUTO · 미수정(`updated_by` 없음) · 값 있을 때만 신뢰도를 보여 준다.
  bool get showsConfidence =>
      isAutoOrigin && updatedByAccountId == 0 && confidence != null;

  /// `showsConfidence`일 때만 비지 않음. 예: `신뢰도 85%`.
  String get confidenceDisplayLabel {
    if (!showsConfidence) {
      return '';
    }
    return '신뢰도 ${(confidence! * 100).round()}%';
  }

  /// author 우선. accountId가 createdBy와 다르면 "이름 (입력: 입력자)".
  String get displayAuthorLabel {
    final authorName = authorDisplayName.trim().isNotEmpty
        ? authorDisplayName.trim()
        : createdByDisplayName.trim();
    final authorId = authorAccountId != 0
        ? authorAccountId
        : createdByAccountId;
    if (authorId != 0 &&
        createdByAccountId != 0 &&
        authorId != createdByAccountId) {
      final inputName = createdByDisplayName.trim().isNotEmpty
          ? createdByDisplayName.trim()
          : '알 수 없음';
      final shown = authorName.isNotEmpty ? authorName : '알 수 없음';
      return '$shown (입력: $inputName)';
    }
    return authorName;
  }

  /// AUTO + updatedBy 없음 → AI, AUTO + updatedBy → AI · 사람 수정, MANUAL → 사람.
  String get originDisplayLabel {
    switch (origin) {
      case ScreenCommentOrigin.auto:
        return updatedByAccountId == 0 ? 'AI' : 'AI · 사람 수정';
      case ScreenCommentOrigin.manual:
        return '사람';
      case ScreenCommentOrigin.unspecified:
        return '';
    }
  }

  /// 표시용 본문. 삭제 → body → 첫 라벨 이름 → '코멘트 없음'.
  String get displayBody {
    if (isDeleted) {
      return '삭제된 코멘트';
    }
    if (body.trim().isNotEmpty) {
      return body.trim();
    }
    return labelPathLeaf.isNotEmpty ? labelPathLeaf : '코멘트 없음';
  }

  /// 목록 헤더 한 줄용. 삭제 → 제목 → 모든 라벨 경로 → 본문 첫 줄 → '코멘트 #id'.
  String get displayTitle {
    if (isDeleted) {
      return '삭제된 코멘트';
    }
    if (title.trim().isNotEmpty) {
      return title.trim();
    }
    if (labelPathDisplay.isNotEmpty) {
      return labelPathDisplay;
    }
    final written = body.trim();
    if (written.isNotEmpty) {
      return written.split('\n').first.trim();
    }
    return '코멘트 #$commentId';
  }

  /// 로그인 계정이 작성자 또는 수정자면 true. accountId 0은 비로그인으로 본다.
  bool isOwnedByAccount(int accountId) {
    if (accountId == 0) {
      return false;
    }
    return createdByAccountId == accountId || updatedByAccountId == accountId;
  }
}

/// 첫 라벨만 [valueId]로 바꾸고 나머지는 순서대로 남긴다. [valueId]가 비면 첫 라벨만 뺀다.
/// UpdateComment의 label_value_ids는 통째로 바뀌므로 라벨 하나 고르기 UI도 이것으로 보낸다.
List<String> replacePrimaryLabelValueId(
  List<String> labelValueIds,
  String valueId,
) {
  final next = <String>[];
  for (final id in [if (valueId.isNotEmpty) valueId, ...labelValueIds.skip(1)]) {
    if (id.isNotEmpty && !next.contains(id)) {
      next.add(id);
    }
  }
  return next;
}

String screenCommentSttLabel(ScreenCommentSttKind kind) {
  switch (kind) {
    case ScreenCommentSttKind.notRun:
      return '없음';
    case ScreenCommentSttKind.queued:
    case ScreenCommentSttKind.running:
      return '처리 중';
    case ScreenCommentSttKind.succeeded:
      return '완료';
    case ScreenCommentSttKind.failed:
      return '실패';
    case ScreenCommentSttKind.canceled:
      return '취소';
  }
}

/// context 첫 줄에서 screen · media.asset_id를 읽는다.
({String screen, String mediaAssetId}) screenCommentContextSummary(
  List<Object?> rows,
) {
  for (final row in rows) {
    if (row is! Map) {
      continue;
    }
    final screen = _text(row['screen']);
    final mediaAssetId = _mediaAssetId(row['media']);
    if (screen.isEmpty && mediaAssetId.isEmpty) {
      continue;
    }
    return (screen: screen, mediaAssetId: mediaAssetId);
  }
  return (screen: '', mediaAssetId: '');
}

/// context에서 재생할 클립과 작업 시간축 시각을 고른다.
/// 클립이 있는 첫 줄을 쓰고, 없으면 유효 range만 있는 줄의 playheadNs를 쓴다.
({String clipId, int? playheadNs}) screenCommentPlayback(List<Object?> rows) {
  int? rangeOnlyNs;
  for (final row in rows) {
    if (row is! Map) {
      continue;
    }
    final clipId = _clipId(row['selected']);
    final startNs = _startNs(row['range']);
    if (clipId.isNotEmpty) {
      return (clipId: clipId, playheadNs: startNs);
    }
    if (rangeOnlyNs == null && startNs != null) {
      rangeOnlyNs = startNs;
    }
  }
  return (clipId: '', playheadNs: rangeOnlyNs);
}

/// targets · placements로 보드 재생 위치를 고른다. 없으면 context 폴백용 null.
({String clipId, int? playheadNs})? screenCommentPlaybackFromTargets({
  required List<ScreenCommentTarget> targets,
  required List<ScreenCommentPlacement> placements,
}) {
  if (placements.isNotEmpty) {
    final first = placements.first;
    return (clipId: first.clipId, playheadNs: first.timelineStartNs);
  }
  for (final target in targets) {
    switch (target.kind) {
      case ScreenCommentTargetKind.timeline:
        if (target.startNs != null) {
          return (clipId: '', playheadNs: target.startNs);
        }
      case ScreenCommentTargetKind.clipRange:
      case ScreenCommentTargetKind.clipId:
        if (target.clipId.isNotEmpty) {
          return (clipId: target.clipId, playheadNs: target.startNs);
        }
      case ScreenCommentTargetKind.asset:
        if (target.startNs != null) {
          return (clipId: '', playheadNs: target.startNs);
        }
      case ScreenCommentTargetKind.inspection:
      case ScreenCommentTargetKind.job:
      case ScreenCommentTargetKind.passId:
      case ScreenCommentTargetKind.commentId:
        break;
    }
  }
  return null;
}

/// context view.chart에서 시계열 채널 정보를 읽는다.
({String kind, String channel, String unit}) screenCommentChart(
  List<Object?> rows,
) {
  for (final row in rows) {
    if (row is! Map) {
      continue;
    }
    final view = row['view'];
    if (view is! Map) {
      continue;
    }
    final chart = view['chart'];
    if (chart is! Map) {
      continue;
    }
    final kind = _text(chart['kind']);
    final channel = _text(chart['channel']);
    final unit = _text(chart['unit']);
    if (kind.isEmpty && channel.isEmpty && unit.isEmpty) {
      continue;
    }
    return (kind: kind, channel: channel, unit: unit);
  }
  return (kind: '', channel: '', unit: '');
}

String _clipId(Object? selected) {
  if (selected is! List) {
    return '';
  }
  for (final item in selected) {
    if (item is! Map) {
      continue;
    }
    final id = _whole(item['clip_id'] ?? item['clipId']);
    if (id != null && id != 0) {
      return '$id';
    }
  }
  return '';
}

int? _startNs(Object? range) {
  if (range is! Map) {
    return null;
  }
  final start = _whole(range['start_ns']);
  final end = _whole(range['end_ns']);
  if (start == null || end == null || start > end) {
    return null;
  }
  return start;
}

int? _whole(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is double) {
    return value.round();
  }
  if (value is String) {
    return int.tryParse(value.trim());
  }
  return null;
}

String _text(Object? value) {
  if (value is String) {
    return value.trim();
  }
  if (value == null) {
    return '';
  }
  return value.toString().trim();
}

String _mediaAssetId(Object? media) {
  if (media is! Map) {
    return '';
  }
  final id = _whole(media['asset_id'] ?? media['assetId']);
  if (id == null || id == 0) {
    return '';
  }
  return '$id';
}
