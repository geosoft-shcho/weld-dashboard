enum ScreenCommentSttKind {
  /// 글만 등 — STT를 걸지 않음.
  notRun,
  /// 음성은 있으나 STT run을 맡기지 못함.
  missing,
  queued,
  running,
  succeeded,
  failed,
  canceled,
}

class ScreenComment {
  const ScreenComment({
    required this.commentId,
    required this.body,
    required this.sttLabel,
    this.sttMessage = '',
    this.playClipId = '',
    this.playheadNs,
    this.videoAssetId = '',
    this.createdByDisplayName = '',
    this.updatedByDisplayName = '',
    this.createdByAccountId = 0,
    this.updatedByAccountId = 0,
    this.contextScreen = '',
    this.contextMediaAssetId = '',
    this.chartKind = '',
    this.chartChannel = '',
    this.chartUnit = '',
    this.createdAt,
    this.updatedAt,
  });

  final String commentId;
  final String body;
  final String sttLabel;
  final String sttMessage;
  final String playClipId;
  final int? playheadNs;
  final String videoAssetId;
  final String createdByDisplayName;
  final String updatedByDisplayName;
  final int createdByAccountId;
  final int updatedByAccountId;
  final String contextScreen;
  final String contextMediaAssetId;
  /// context view.chart.kind (예: timeseries).
  final String chartKind;
  /// context view.chart.channel (예: 전류).
  final String chartChannel;
  /// context view.chart.unit (예: A).
  final String chartUnit;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  bool get canPlay => playClipId.isNotEmpty || videoAssetId.isNotEmpty;

  /// 로그인 계정이 작성자 또는 수정자면 true. accountId 0은 비로그인으로 본다.
  bool isOwnedByAccount(int accountId) {
    if (accountId == 0) {
      return false;
    }
    return createdByAccountId == accountId || updatedByAccountId == accountId;
  }
}

String screenCommentSttLabel(ScreenCommentSttKind kind) {
  switch (kind) {
    case ScreenCommentSttKind.notRun:
      return '없음';
    case ScreenCommentSttKind.missing:
      return '맡기지 못함';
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
