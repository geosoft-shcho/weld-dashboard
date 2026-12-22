import '../../../domain/clip_file_position.dart';
import '../../../domain/entities/job_timeline.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/timeline_time.dart';
import 'timeline_clip_helpers.dart';

/// 타임라인 코멘트 툴팁 한 줄(항목 · 값).
class CommentBoardTooltipRow {
  const CommentBoardTooltipRow({required this.label, required this.value});

  final String label;
  final String value;
}

/// ListComments placements·targets로 눈금자 깃발·클립 마름모(·구간 밴드)를 그릴 마커.
class CommentBoardMark {
  const CommentBoardMark({
    required this.commentId,
    required this.startSeconds,
    double? endSeconds,
    this.clipId = '',
    this.labelText = '',
    this.tooltipRows = const [],
    this.tooltipText = '',
    this.originDisplayLabel = '',
    this.chartKind = '',
    this.chartChannel = '',
    this.chartUnit = '',
  }) : endSeconds = endSeconds ?? startSeconds;

  final String commentId;
  final double startSeconds;
  /// 구간이면 start보다 큼. 시점이면 start와 같음.
  final double endSeconds;
  final String clipId;
  /// labelPath 또는 labelValueId 표시.
  final String labelText;
  final List<CommentBoardTooltipRow> tooltipRows;
  /// 테스트·폴백용 평문(행을 `\n`으로 이은 것).
  final String tooltipText;
  /// ScreenComment.originDisplayLabel (사람 / AI / AI · 사람 수정).
  final String originDisplayLabel;
  final String chartKind;
  final String chartChannel;
  final String chartUnit;

  bool get hasRange => endSeconds > startSeconds;
}

/// 같은 클립·같은 구간(초) 마크를 그려 묶을 때 쓰는 그룹.
class CommentBoardMarkGroup {
  const CommentBoardMarkGroup({
    required this.primary,
    required this.marks,
    required this.commentIds,
    required this.count,
  });

  final CommentBoardMark primary;
  final List<CommentBoardMark> marks;
  final List<String> commentIds;
  final int count;

  bool containsCommentId(String commentId) {
    if (commentId.isEmpty) {
      return false;
    }
    return commentIds.contains(commentId);
  }

  /// 선택 id가 있으면 그 마크, 없으면 primary.
  CommentBoardMark markForSelection(String selectedCommentId) {
    if (selectedCommentId.isEmpty) {
      return primary;
    }
    for (final mark in marks) {
      if (mark.commentId == selectedCommentId) {
        return mark;
      }
    }
    return primary;
  }

  List<CommentBoardTooltipRow> tooltipRowsForSelection(String selectedCommentId) {
    return markForSelection(selectedCommentId).tooltipRows;
  }
}

/// 동일 구간 코멘트를 세로로 펼칠 때 한 칸 높이(px).
const double COMMENT_BOARD_MARK_STACK_STEP = 12;

/// [clipId]에 해당하는 마크를 start/end가 같으면 한 그룹으로 묶는다.
List<CommentBoardMarkGroup> groupCommentBoardMarksForClip({
  required String clipId,
  required List<CommentBoardMark> marks,
}) {
  if (clipId.isEmpty) {
    return const [];
  }
  final byRange = <String, List<CommentBoardMark>>{};
  for (final mark in marks) {
    if (mark.clipId != clipId) {
      continue;
    }
    final key =
        '${mark.startSeconds.toStringAsFixed(3)}|${mark.endSeconds.toStringAsFixed(3)}';
    byRange.putIfAbsent(key, () => []).add(mark);
  }
  final groups = <CommentBoardMarkGroup>[];
  for (final entry in byRange.entries) {
    final uniqueByCommentId = <String, CommentBoardMark>{};
    for (final mark in entry.value) {
      uniqueByCommentId.putIfAbsent(mark.commentId, () => mark);
    }
    final list = uniqueByCommentId.values.toList(growable: false);
    groups.add(
      CommentBoardMarkGroup(
        primary: list.first,
        marks: list,
        commentIds: [for (final mark in list) mark.commentId],
        count: list.length,
      ),
    );
  }
  groups.sort(
    (a, b) => a.primary.startSeconds.compareTo(b.primary.startSeconds),
  );
  return groups;
}

/// 클립의 동일 구간 그룹 중 가장 큰 건수. 없으면 0.
int maxIdenticalRangeCommentCountForClip({
  required String clipId,
  required List<CommentBoardMark> marks,
}) {
  final groups = groupCommentBoardMarksForClip(clipId: clipId, marks: marks);
  var maxCount = 0;
  for (final group in groups) {
    if (group.count > maxCount) {
      maxCount = group.count;
    }
  }
  return maxCount;
}

/// 레인별 코멘트 세로 펼침에 필요한 추가 높이(px). 길이 = [laneCount].
List<double> commentBoardLaneExtras({
  required int laneCount,
  required Map<String, int> clipLaneById,
  required List<CommentBoardMark> marks,
}) {
  final count = laneCount < 1 ? 1 : laneCount;
  final extras = List<double>.filled(count, 0);
  for (final entry in clipLaneById.entries) {
    final stack = maxIdenticalRangeCommentCountForClip(
      clipId: entry.key,
      marks: marks,
    );
    if (stack <= 1) {
      continue;
    }
    final lane = entry.value;
    if (lane < 0 || lane >= extras.length) {
      continue;
    }
    final extra = (stack - 1) * COMMENT_BOARD_MARK_STACK_STEP;
    if (extra > extras[lane]) {
      extras[lane] = extra;
    }
  }
  return extras;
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

/// placements가 있으면 각 placement로 마크. 없으면 targets/playhead 시점 폴백.
/// 같은 코멘트·클립·구간의 placement는 마크 하나로 둔다.
List<CommentBoardMark> commentBoardMarksFromComments(
  List<ScreenComment> comments,
) {
  final marks = <CommentBoardMark>[];
  final seenPlacementKeys = <String>{};
  for (final comment in comments) {
    final labelText = _commentLabelText(comment);
    if (comment.placements.isNotEmpty) {
      for (final placement in comment.placements) {
        final startNs = placement.timelineStartNs;
        final rawEnd = placement.timelineEndNs;
        final endNs = rawEnd >= startNs ? rawEnd : startNs;
        final clipId = placement.clipId;
        final placementKey =
            '${comment.commentId}|$clipId|$startNs|$endNs';
        if (!seenPlacementKeys.add(placementKey)) {
          continue;
        }
        final startSeconds = secondsFromNanoseconds('$startNs');
        final endSeconds = secondsFromNanoseconds('$endNs');
        final rows = commentBoardMarkTooltipRows(
          commentId: comment.commentId,
          labelText: labelText,
          body: comment.displayBody,
          startSeconds: startSeconds,
          endSeconds: endSeconds,
          clipId: clipId,
          authorDisplayName: comment.displayAuthorLabel,
          originDisplayLabel: comment.originDisplayLabel,
          chartChannel: comment.chartChannel,
          chartUnit: comment.chartUnit,
        );
        marks.add(
          CommentBoardMark(
            commentId: comment.commentId,
            startSeconds: startSeconds,
            endSeconds: endSeconds,
            clipId: clipId,
            labelText: labelText,
            tooltipRows: rows,
            tooltipText: commentBoardMarkTooltipPlainText(rows),
            originDisplayLabel: comment.originDisplayLabel,
            chartKind: comment.chartKind,
            chartChannel: comment.chartChannel,
            chartUnit: comment.chartUnit,
          ),
        );
      }
      continue;
    }
    final fromTargets = screenCommentPlaybackFromTargets(
      targets: comment.targets,
      placements: const [],
    );
    final clipId = fromTargets?.clipId ?? comment.playClipId;
    final playheadNs = fromTargets?.playheadNs ?? comment.playheadNs;
    if (playheadNs == null) {
      continue;
    }
    final startSeconds = secondsFromNanoseconds('$playheadNs');
    final rows = commentBoardMarkTooltipRows(
      commentId: comment.commentId,
      labelText: labelText,
      body: comment.displayBody,
      startSeconds: startSeconds,
      clipId: clipId,
      authorDisplayName: comment.displayAuthorLabel,
      originDisplayLabel: comment.originDisplayLabel,
      chartChannel: comment.chartChannel,
      chartUnit: comment.chartUnit,
    );
    marks.add(
      CommentBoardMark(
        commentId: comment.commentId,
        startSeconds: startSeconds,
        endSeconds: startSeconds,
        clipId: clipId,
        labelText: labelText,
        tooltipRows: rows,
        tooltipText: commentBoardMarkTooltipPlainText(rows),
        originDisplayLabel: comment.originDisplayLabel,
        chartKind: comment.chartKind,
        chartChannel: comment.chartChannel,
        chartUnit: comment.chartUnit,
      ),
    );
  }
  return marks;
}

String _commentLabelText(ScreenComment comment) {
  final path = comment.labelPath
      .map((part) => part.trim())
      .where((part) => part.isNotEmpty)
      .join(' › ');
  if (path.isNotEmpty) {
    return path;
  }
  if (comment.labelValueId.trim().isNotEmpty) {
    return '#${comment.labelValueId.trim()}';
  }
  return '';
}

List<CommentBoardTooltipRow> commentBoardMarkTooltipRows({
  required String commentId,
  required double startSeconds,
  String labelText = '',
  String body = '',
  double? endSeconds,
  String clipId = '',
  String authorDisplayName = '',
  String originDisplayLabel = '',
  String chartChannel = '',
  String chartUnit = '',
}) {
  final end = endSeconds ?? startSeconds;
  final timeValue = end > startSeconds
      ? '${_clockFromSeconds(startSeconds)} ~ ${_clockFromSeconds(end)}'
      : _clockFromSeconds(startSeconds);
  final chartLabel = chartChannel.isEmpty
      ? ''
      : (chartUnit.isEmpty ? chartChannel : '$chartChannel ($chartUnit)');
  final bodyText = body.trim();
  return [
    CommentBoardTooltipRow(
      label: '라벨',
      value: labelText.trim().isEmpty ? '라벨 없음' : labelText.trim(),
    ),
    CommentBoardTooltipRow(label: '코멘트', value: commentId),
    CommentBoardTooltipRow(
      label: end > startSeconds ? '구간' : '시각',
      value: timeValue,
    ),
    if (clipId.isNotEmpty) CommentBoardTooltipRow(label: '클립', value: clipId),
    if (chartLabel.isNotEmpty)
      CommentBoardTooltipRow(label: '차트', value: chartLabel),
    if (bodyText.isNotEmpty && bodyText != '삭제된 코멘트')
      CommentBoardTooltipRow(label: '내용', value: bodyText),
    if (bodyText == '삭제된 코멘트')
      const CommentBoardTooltipRow(label: '내용', value: '삭제된 코멘트'),
    if (authorDisplayName.trim().isNotEmpty)
      CommentBoardTooltipRow(label: '작성자', value: authorDisplayName.trim()),
    if (originDisplayLabel.trim().isNotEmpty)
      CommentBoardTooltipRow(label: '출처', value: originDisplayLabel.trim()),
  ];
}

String commentBoardMarkTooltipPlainText(List<CommentBoardTooltipRow> rows) {
  return [
    for (final row in rows) '${row.label} ${row.value}',
  ].join('\n');
}

/// 테스트·구버전 호환. 구조화 행을 만든 뒤 평문으로 돌린다.
String commentBoardMarkTooltipText({
  required String body,
  required double startSeconds,
  double? endSeconds,
  String clipId = '',
  String authorDisplayName = '',
  String chartChannel = '',
  String chartUnit = '',
  String commentId = '',
  String labelText = '',
  String originDisplayLabel = '',
}) {
  return commentBoardMarkTooltipPlainText(
    commentBoardMarkTooltipRows(
      commentId: commentId,
      labelText: labelText,
      body: body,
      startSeconds: startSeconds,
      endSeconds: endSeconds,
      clipId: clipId,
      authorDisplayName: authorDisplayName,
      originDisplayLabel: originDisplayLabel,
      chartChannel: chartChannel,
      chartUnit: chartUnit,
    ),
  );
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

/// 클립 구간 [clipStartNs, clipEndNs] 안으로 시점(또는 [endSeconds]까지 구간)을
/// 클램핑한 clip_range target을 만든다. 끝이 시작보다 앞이면 순서를 바꾼다.
ScreenCommentTarget clipRangeCommentTarget({
  required String clipId,
  required double seconds,
  double? endSeconds,
  String clipStartNs = '',
  String clipEndNs = '',
  Map<String, Object?> locator = const <String, Object?>{},
}) {
  var startNs = int.tryParse(nanosecondsFromSeconds(seconds)) ?? 0;
  var endNs = endSeconds == null
      ? startNs
      : int.tryParse(nanosecondsFromSeconds(endSeconds)) ?? startNs;
  if (endNs < startNs) {
    (startNs, endNs) = (endNs, startNs);
  }
  final clipStart = int.tryParse(clipStartNs);
  final clipEnd = int.tryParse(clipEndNs);
  if (clipStart != null && clipEnd != null && clipStart <= clipEnd) {
    startNs = startNs.clamp(clipStart, clipEnd);
    endNs = endNs.clamp(clipStart, clipEnd);
  }
  return ScreenCommentTarget.clipRangePoint(
    clipId: clipId,
    timelineStartNs: startNs,
    timelineEndNs: endNs,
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
    this.commentId = '',
    this.labelText = '',
  });

  /// 영상 프레임 기준 0~1.
  final double left;
  final double top;
  final double width;
  final double height;
  final double playheadSeconds;
  final String commentId;
  /// 표시용 라벨 경로·이름. 비어 있으면 UI에서 "라벨 없음".
  final String labelText;
}

/// 서버 코멘트 목록에서 [clip]에 placement가 있는 코멘트의 `targets[].locator`
/// 박스 중, [playheadSeconds]가 **그 대상의** 시각±[toleranceSeconds] 안인 것만 뽑는다.
///
/// 계약: 멀티모달 표시 자리는 placements. 이 클립 placement가 없는 코멘트는
/// 그리지 않는다. asset 대상 시각은 파일 축이라 클립 기준 타임라인 초로 바꾼다.
List<StubVideoCommentBox> stageCommentBoxesFromComments({
  required List<ScreenComment> comments,
  required TimelineClip clip,
  required double playheadSeconds,
  double toleranceSeconds = 1.0,
  String Function(String labelValueId)? labelTextOf,
}) {
  if (clip.clipId.isEmpty) {
    return const [];
  }
  final result = <StubVideoCommentBox>[];
  for (final comment in comments) {
    final isPlacedOnClip = comment.placements.any(
      (placement) => placement.clipId == clip.clipId,
    );
    if (!isPlacedOnClip) {
      continue;
    }
    final labelText = labelTextOf?.call(comment.labelValueId) ?? '';
    for (final target in comment.targets) {
      final range = _targetSecondsOnClip(target, clip);
      if (range == null ||
          playheadSeconds < range.startSeconds - toleranceSeconds ||
          playheadSeconds > range.endSeconds + toleranceSeconds) {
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
      result.add(
        StubVideoCommentBox(
          left: x.clamp(0.0, 1.0),
          top: y.clamp(0.0, 1.0),
          width: width.clamp(0.0, 1.0),
          height: height.clamp(0.0, 1.0),
          playheadSeconds: range.startSeconds,
          commentId: comment.commentId,
          labelText: labelText,
        ),
      );
    }
  }
  return result;
}

/// [target]이 [clip]에 놓이는 타임라인 구간(초). asset은 파일 축을 바꾸고,
/// clipRange는 타임라인 축 그대로. 이 클립 대상이 아니거나 시각이 없으면 null.
({double startSeconds, double endSeconds})? _targetSecondsOnClip(
  ScreenCommentTarget target,
  TimelineClip clip,
) {
  final startNs = target.startNs;
  if (startNs == null) {
    return null;
  }
  final rawEndNs = target.endNs ?? startNs;
  final endNs = rawEndNs >= startNs ? rawEndNs : startNs;
  if (target.kind == ScreenCommentTargetKind.clipRange &&
      target.clipId == clip.clipId) {
    return (
      startSeconds: secondsFromNanoseconds('$startNs'),
      endSeconds: secondsFromNanoseconds('$endNs'),
    );
  }
  if (target.kind != ScreenCommentTargetKind.asset ||
      target.assetId != clip.assetId) {
    return null;
  }
  final playbackInput = clipPlaybackInputFrom(clip);
  final fileStartSeconds = secondsFromNanoseconds(clip.assetStartTimeNs);
  final startSeconds = playheadSecondsFromFilePosition(
    clip: playbackInput,
    fileSeconds: fileStartSeconds + secondsFromNanoseconds('$startNs'),
  );
  final endSeconds = playheadSecondsFromFilePosition(
    clip: playbackInput,
    fileSeconds: fileStartSeconds + secondsFromNanoseconds('$endNs'),
  );
  if (startSeconds == null || endSeconds == null) {
    return null;
  }
  return (startSeconds: startSeconds, endSeconds: endSeconds);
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
