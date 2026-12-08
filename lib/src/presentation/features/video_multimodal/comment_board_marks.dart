import '../../../domain/entities/screen_comment.dart';
import '../../../domain/timeline_time.dart';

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

/// playheadNs가 있는 코멘트만 보드 마커로 만든다.
List<CommentBoardMark> commentBoardMarksFromComments(
  List<ScreenComment> comments,
) {
  final marks = <CommentBoardMark>[];
  for (final comment in comments) {
    final playheadNs = comment.playheadNs;
    if (playheadNs == null) {
      continue;
    }
    final startSeconds = secondsFromNanoseconds('$playheadNs');
    marks.add(
      CommentBoardMark(
        commentId: comment.commentId,
        startSeconds: startSeconds,
        clipId: comment.playClipId,
        chartKind: comment.chartKind,
        chartChannel: comment.chartChannel,
        chartUnit: comment.chartUnit,
        tooltipText: commentBoardMarkTooltipText(
          body: comment.body,
          startSeconds: startSeconds,
          clipId: comment.playClipId,
          authorDisplayName: comment.createdByDisplayName,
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

/// Stage 로컬 스텁 박스. CreateComment에는 넣지 않는다.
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
