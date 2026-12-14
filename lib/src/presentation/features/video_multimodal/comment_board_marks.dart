import '../../../domain/entities/screen_comment.dart';
import '../../../domain/timeline_time.dart';

/// 합성 태그 트랙 행 id (서버 트랙 아님).
const String COMMENT_TAG_TRACK_ID = 'comment-tag-track';

/// 합성 태그 막대 clipId 접두사 — `comment:{commentId}`.
const String COMMENT_TAG_CLIP_PREFIX = 'comment:';

/// 시점 태그 막대 최소 길이(초).
const double COMMENT_TAG_POINT_SECONDS = 0.2;

bool isCommentTagClipId(String clipId) =>
    clipId.startsWith(COMMENT_TAG_CLIP_PREFIX);

String commentTagClipId(String commentId) =>
    '$COMMENT_TAG_CLIP_PREFIX$commentId';

String commentIdFromTagClipId(String clipId) {
  if (!isCommentTagClipId(clipId)) {
    return '';
  }
  return clipId.substring(COMMENT_TAG_CLIP_PREFIX.length);
}

/// 태그 트랙 막대용 작업 시간축 구간. 없으면 null.
({int startNs, int endNs})? commentTagTimelineRange(ScreenComment comment) {
  if (comment.placements.isNotEmpty) {
    final first = comment.placements.first;
    return (
      startNs: first.timelineStartNs,
      endNs: first.timelineEndNs < first.timelineStartNs
          ? first.timelineStartNs
          : first.timelineEndNs,
    );
  }
  for (final target in comment.targets) {
    switch (target.kind) {
      case ScreenCommentTargetKind.timeline:
      case ScreenCommentTargetKind.clipRange:
      case ScreenCommentTargetKind.asset:
        final start = target.startNs;
        if (start == null) {
          break;
        }
        final end = target.endNs ?? start;
        return (startNs: start, endNs: end < start ? start : end);
      case ScreenCommentTargetKind.clipId:
      case ScreenCommentTargetKind.inspection:
      case ScreenCommentTargetKind.job:
      case ScreenCommentTargetKind.passId:
        break;
    }
  }
  return null;
}

/// ListComments context.range를 눈금자 깃발·클립 마름모로 그릴 점 마커.
class CommentBoardMark {
  const CommentBoardMark({
    required this.commentId,
    required this.startSeconds,
    this.clipId = '',
    this.tooltipText = '',
    this.chartKind = '',
    this.chartChannel = '',
    this.chartUnit = '',
  });

  final String commentId;
  final double startSeconds;
  final String clipId;
  final String tooltipText;
  final String chartKind;
  final String chartChannel;
  final String chartUnit;
}

/// 관계 코멘트(targets 2개: clipId → clipId)를 타임라인 연결선으로 그리기 위한 모델.
class CommentRelationLink {
  const CommentRelationLink({
    required this.commentId,
    required this.fromClipId,
    required this.toClipId,
    this.label = '',
  });

  final String commentId;
  final String fromClipId;
  final String toClipId;
  final String label;
}

/// targets가 2개 이상이고 두 대상의 clipId가 모두 있는 관계 코멘트를 연결선 목록으로 변환한다.
List<CommentRelationLink> commentRelationLinksFromComments(
  List<ScreenComment> comments,
) {
  final links = <CommentRelationLink>[];
  for (final comment in comments) {
    if (comment.isDeleted || comment.targets.length < 2) {
      continue;
    }
    final fromClipId = comment.targets[0].clipId;
    final toClipId = comment.targets[1].clipId;
    if (fromClipId.isEmpty || toClipId.isEmpty) {
      continue;
    }
    links.add(
      CommentRelationLink(
        commentId: comment.commentId,
        fromClipId: fromClipId,
        toClipId: toClipId,
        label: comment.displayBody,
      ),
    );
  }
  return links;
}

/// placements·timeline targets 우선, 없으면 context 재생 위치로 보드 마커를 만든다.
List<CommentBoardMark> commentBoardMarksFromComments(
  List<ScreenComment> comments,
) {
  final marks = <CommentBoardMark>[];
  for (final comment in comments) {
    final fromTargets = screenCommentPlaybackFromTargets(
      targets: comment.targets,
      placements: comment.placements,
    );
    final clipId = fromTargets?.clipId ?? comment.playClipId;
    final playheadNs = fromTargets?.playheadNs ?? comment.playheadNs;
    if (playheadNs == null) {
      continue;
    }
    final startSeconds = secondsFromNanoseconds('$playheadNs');
    marks.add(
      CommentBoardMark(
        commentId: comment.commentId,
        startSeconds: startSeconds,
        clipId: clipId,
        chartKind: comment.chartKind,
        chartChannel: comment.chartChannel,
        chartUnit: comment.chartUnit,
        tooltipText: commentBoardMarkTooltipText(
          body: comment.displayBody,
          startSeconds: startSeconds,
          clipId: clipId,
          authorDisplayName: comment.displayAuthorLabel,
          chartChannel: comment.chartChannel,
          chartUnit: comment.chartUnit,
        ),
      ),
    );
  }
  return marks;
}

String commentBoardMarkTooltipText({
  required String body,
  required double startSeconds,
  String clipId = '',
  String authorDisplayName = '',
  String chartChannel = '',
  String chartUnit = '',
}) {
  final chartLabel = chartChannel.isEmpty
      ? ''
      : (chartUnit.isEmpty ? '차트 $chartChannel' : '차트 $chartChannel ($chartUnit)');
  final lines = <String>[
    body.trim().isEmpty ? '코멘트 없음' : body.trim(),
    '시각 ${_clockFromSeconds(startSeconds)}',
    if (clipId.isNotEmpty) '클립 $clipId',
    if (chartLabel.isNotEmpty) chartLabel,
    if (authorDisplayName.trim().isNotEmpty)
      '작성자 ${authorDisplayName.trim()}',
  ];
  return lines.join('\n');
}

String _clockFromSeconds(double seconds) {
  final total = seconds.floor();
  if (total < 0) {
    return '00:00:00';
  }
  final hours = total ~/ 3600;
  final minutes = (total ~/ 60) % 60;
  final secs = total % 60;
  return [
    hours.toString().padLeft(2, '0'),
    minutes.toString().padLeft(2, '0'),
    secs.toString().padLeft(2, '0'),
  ].join(':');
}

/// 펼친 시계열 차트 X(클립 시작=0 ms)에 올릴 코멘트 점.
class TimeseriesCommentChartMark {
  const TimeseriesCommentChartMark({
    required this.commentId,
    required this.timeMs,
    required this.tooltipText,
    required this.boardMark,
    this.chartChannel = '',
  });

  final String commentId;
  final int timeMs;
  final String tooltipText;
  final CommentBoardMark boardMark;
  final String chartChannel;
}

/// 보드 마크 중 [clipId]에 묶이고 클립 구간 안이며 **차트 채널이 있는** 것만.
List<TimeseriesCommentChartMark> timeseriesCommentChartMarksFromBoardMarks({
  required List<CommentBoardMark> marks,
  required String clipId,
  required double clipStartSeconds,
  required double clipEndSeconds,
}) {
  if (clipId.isEmpty) {
    return const [];
  }
  final result = <TimeseriesCommentChartMark>[];
  for (final mark in marks) {
    if (mark.clipId != clipId || mark.chartChannel.isEmpty) {
      continue;
    }
    if (mark.startSeconds < clipStartSeconds ||
        mark.startSeconds > clipEndSeconds) {
      continue;
    }
    final timeMs =
        ((mark.startSeconds - clipStartSeconds) * 1000).round();
    if (timeMs < 0) {
      continue;
    }
    result.add(
      TimeseriesCommentChartMark(
        commentId: mark.commentId,
        timeMs: timeMs,
        tooltipText: mark.tooltipText,
        boardMark: mark,
        chartChannel: mark.chartChannel,
      ),
    );
  }
  return result;
}

/// 채널 이름 → 해당 채널에만 그릴 timeMs 목록.
Map<String, List<int>> timeseriesCommentMarkTimesByChannel(
  List<TimeseriesCommentChartMark> marks,
) {
  final byChannel = <String, List<int>>{};
  for (final mark in marks) {
    if (mark.chartChannel.isEmpty) {
      continue;
    }
    byChannel.putIfAbsent(mark.chartChannel, () => <int>[]).add(mark.timeMs);
  }
  return byChannel;
}

/// 클립 구간 [clipStartNs, clipEndNs] 안으로 시점을 클램핑한 clip_range target을 만든다.
ScreenCommentTarget clipRangeCommentTarget({
  required String clipId,
  required double seconds,
  String clipStartNs = '',
  String clipEndNs = '',
  Map<String, Object?> locator = const <String, Object?>{},
}) {
  var ns = int.tryParse(nanosecondsFromSeconds(seconds)) ?? 0;
  final start = int.tryParse(clipStartNs);
  final end = int.tryParse(clipEndNs);
  if (start != null && end != null && start <= end) {
    ns = ns.clamp(start, end);
  }
  return ScreenCommentTarget.clipRangePoint(
    clipId: clipId,
    timelineStartNs: ns,
    timelineEndNs: ns,
    locator: locator,
  );
}

/// Stage 영상 위 0~1 정규화 영역 박스.
class StubVideoCommentBox {
  const StubVideoCommentBox({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.playheadSeconds,
  });

  /// 영상 프레임 기준 0~1.
  final double left;
  final double top;
  final double width;
  final double height;
  final double playheadSeconds;
}

/// 서버 코멘트 목록에서 [clipId]와 [playheadSeconds]에 해당하는
/// `targets[].locator`(x, y, width, height) 박스를 뽑는다.
///
/// [toleranceSeconds] 이내이거나 [selectedCommentId]와 일치하면 포함한다.
List<StubVideoCommentBox> stageCommentBoxesFromComments({
  required List<ScreenComment> comments,
  required String clipId,
  required double playheadSeconds,
  String selectedCommentId = '',
  double toleranceSeconds = 1.0,
}) {
  if (clipId.isEmpty) {
    return const [];
  }
  final result = <StubVideoCommentBox>[];
  for (final comment in comments) {
    final locator = _firstBoxLocator(comment.targets);
    if (locator == null) {
      continue;
    }
    final range = _commentClipRangeNs(comment, clipId);
    if (range == null) {
      continue;
    }
    final startSec = secondsFromNanoseconds('${range.startNs}');
    final endSec = secondsFromNanoseconds('${range.endNs}');
    final isSelected =
        selectedCommentId.isNotEmpty && comment.commentId == selectedCommentId;
    if (!isSelected &&
        (playheadSeconds < startSec - toleranceSeconds ||
            playheadSeconds > endSec + toleranceSeconds)) {
      continue;
    }
    result.add(
      StubVideoCommentBox(
        left: locator.x,
        top: locator.y,
        width: locator.width,
        height: locator.height,
        playheadSeconds: startSec,
      ),
    );
  }
  return result;
}

({double x, double y, double width, double height})? _firstBoxLocator(
  List<ScreenCommentTarget> targets,
) {
  for (final target in targets) {
    if (target.kind != ScreenCommentTargetKind.asset &&
        target.kind != ScreenCommentTargetKind.clipRange) {
      continue;
    }
    final x = _unitDouble(target.locator['x']);
    final y = _unitDouble(target.locator['y']);
    final width = _unitDouble(target.locator['width']);
    final height = _unitDouble(target.locator['height']);
    if (x == null || y == null || width == null || height == null) {
      continue;
    }
    if (width <= 0 || height <= 0) {
      continue;
    }
    return (
      x: x.clamp(0.0, 1.0),
      y: y.clamp(0.0, 1.0),
      width: width.clamp(0.0, 1.0),
      height: height.clamp(0.0, 1.0),
    );
  }
  return null;
}

({int startNs, int endNs})? _commentClipRangeNs(
  ScreenComment comment,
  String clipId,
) {
  for (final placement in comment.placements) {
    if (placement.clipId == clipId) {
      final end = placement.timelineEndNs >= placement.timelineStartNs
          ? placement.timelineEndNs
          : placement.timelineStartNs;
      return (startNs: placement.timelineStartNs, endNs: end);
    }
  }
  for (final target in comment.targets) {
    if (target.kind == ScreenCommentTargetKind.clipRange &&
        target.clipId == clipId &&
        target.startNs != null) {
      final start = target.startNs!;
      final rawEnd = target.endNs ?? start;
      return (startNs: start, endNs: rawEnd >= start ? rawEnd : start);
    }
  }
  if (comment.playClipId == clipId && comment.playheadNs != null) {
    return (startNs: comment.playheadNs!, endNs: comment.playheadNs!);
  }
  return null;
}

double? _unitDouble(Object? raw) {
  if (raw is num) {
    return raw.toDouble();
  }
  if (raw is String) {
    return double.tryParse(raw.trim());
  }
  return null;
}
