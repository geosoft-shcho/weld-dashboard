import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/themes/app_theme.dart';
import '../comment_board_marks.dart';
import 'multimodal_studio_palette.dart';
import 'timeline_board_helpers.dart';

const Duration _COMMENT_MARK_TOOLTIP_WAIT = Duration(milliseconds: 400);

/// CommentOriginBadge와 동일. unspecified·빈 라벨은 기존 COMMENT_MARK.
Color _commentMarkColor(String originDisplayLabel) {
  return AppTheme.commentOriginColor(originDisplayLabel) ??
      MultimodalStudioPalette.COMMENT_MARK;
}

/// 보드에 없는(또는 빈) clipId 코멘트 점을 눈금자 깃발로 그린다.
List<Widget> buildCommentBoardMarkWidgets({
  required List<CommentBoardMark> marks,
  required Set<String> boardClipIds,
  required double pixelsPerSecond,
  required double rulerHeight,
  required void Function(CommentBoardMark mark) onSelectMark,
  String selectedCommentId = '',
  bool Function(CommentBoardMark mark)? isMarkSelected,
}) {
  final widgets = <Widget>[];
  for (final mark in marks) {
    if (mark.clipId.isNotEmpty && boardClipIds.contains(mark.clipId)) {
      continue;
    }
    final selected =
        (selectedCommentId.isNotEmpty && mark.commentId == selectedCommentId) ||
        (isMarkSelected?.call(mark) ?? false);
    final color = _commentMarkColor(mark.originDisplayLabel);
    final left = mark.startSeconds * pixelsPerSecond - (selected ? 9 : 7);
    widgets.add(
      Positioned(
        left: left,
        top: 0,
        width: selected ? 18 : 14,
        height: rulerHeight,
        child: _commentMarkHitTarget(
          mark: mark,
          tooltipRows: mark.tooltipRows,
          onSelectMark: onSelectMark,
          child: Center(
            child: Icon(Icons.flag, size: selected ? 18 : 14, color: color),
          ),
        ),
      ),
    );
  }
  return widgets;
}

/// 보드 클립 바 안 코멘트 구간: 하단 밴드 + 시작·끝 마름모.
/// 동일 구간 다중 건은 세로로 펼쳐 각각 그린다.
List<Widget> buildCommentClipDiamondWidgets({
  required TimelineBoardClip clip,
  required List<CommentBoardMark> marks,
  required double pixelsPerSecond,
  required void Function(CommentBoardMark mark) onSelectMark,
  String selectedCommentId = '',
  List<double> commentLaneExtras = const [],
  bool Function(CommentBoardMark mark)? isMarkSelected,
}) {
  if (clip.clipId.isEmpty) {
    return const [];
  }
  final groups = groupCommentBoardMarksForClip(
    clipId: clip.clipId,
    marks: marks,
  );
  if (groups.isEmpty) {
    return const [];
  }
  final widgets = <Widget>[];
  final laneTop = 4.0 + timelineLaneTop(clip.laneIndex, commentLaneExtras);
  final span = clip.endSeconds - clip.startSeconds;
  const minEndGapPx = 14.0;
  for (final group in groups) {
    for (var stackIndex = 0; stackIndex < group.marks.length; stackIndex++) {
      final mark = group.marks[stackIndex];
      final selected =
          (selectedCommentId.isNotEmpty &&
              mark.commentId == selectedCommentId) ||
          (isMarkSelected?.call(mark) ?? false);
      final color = _commentMarkColor(mark.originDisplayLabel);
      final markTop = laneTop + stackIndex * COMMENT_BOARD_MARK_STACK_STEP;
      final markStart = span <= 0
          ? clip.startSeconds
          : mark.startSeconds.clamp(clip.startSeconds, clip.endSeconds);
      final markEnd = span <= 0
          ? clip.startSeconds
          : mark.endSeconds.clamp(clip.startSeconds, clip.endSeconds);
      final hasRange = mark.hasRange && markEnd > markStart;
      final rangeLeft = markStart * pixelsPerSecond;
      final rangeWidth = hasRange
          ? ((markEnd - markStart) * pixelsPerSecond).clamp(
              2.0,
              double.infinity,
            )
          : 12.0;
      final tooltipRows = mark.tooltipRows;
      if (selected) {
        widgets.add(
          Positioned(
            left: hasRange ? rangeLeft : markStart * pixelsPerSecond - 6,
            top: markTop,
            width: hasRange ? rangeWidth : 12,
            height: 20,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.28),
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(color: color, width: 1.5),
                ),
              ),
            ),
          ),
        );
      }
      if (hasRange) {
        widgets.add(
          Positioned(
            left: rangeLeft,
            top: markTop + 16,
            width: rangeWidth,
            height: selected ? 4 : 3,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: color.withValues(alpha: selected ? 0.9 : 0.55),
                  borderRadius: BorderRadius.circular(1),
                ),
              ),
            ),
          ),
        );
      }
      widgets.add(
        _clipDiamondAt(
          seconds: markStart,
          top: markTop,
          pixelsPerSecond: pixelsPerSecond,
          color: color,
          mark: mark,
          tooltipRows: tooltipRows,
          onSelectMark: onSelectMark,
          selected: selected,
        ),
      );
      if (hasRange && (markEnd - markStart) * pixelsPerSecond >= minEndGapPx) {
        widgets.add(
          _clipDiamondAt(
            seconds: markEnd,
            top: markTop,
            pixelsPerSecond: pixelsPerSecond,
            color: color,
            mark: mark,
            tooltipRows: tooltipRows,
            onSelectMark: onSelectMark,
            selected: selected,
          ),
        );
      }
    }
  }
  return widgets;
}

/// 등록 전 대기 대상: 그 클립 줄에 구간 띠 또는 시점 마름모.
List<Widget> buildPendingClipTargetPreviewWidgets({
  required TimelineBoardClip clip,
  required List<({String clipId, double startSeconds, double endSeconds})>
  previews,
  required double pixelsPerSecond,
  List<double> commentLaneExtras = const [],
}) {
  if (clip.clipId.isEmpty) {
    return const [];
  }
  const color = MultimodalStudioPalette.GRAPE_500;
  final top = 4.0 + timelineLaneTop(clip.laneIndex, commentLaneExtras);
  final widgets = <Widget>[];
  for (final preview in previews) {
    if (preview.clipId != clip.clipId) {
      continue;
    }
    final start = preview.startSeconds.clamp(
      clip.startSeconds,
      clip.endSeconds,
    );
    final end = preview.endSeconds.clamp(clip.startSeconds, clip.endSeconds);
    if (end > start) {
      widgets.add(
        Positioned(
          left: start * pixelsPerSecond,
          top: top,
          width: ((end - start) * pixelsPerSecond).clamp(2.0, double.infinity),
          height: 20,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.28),
                borderRadius: BorderRadius.circular(3),
                border: Border.all(color: color, width: 1.5),
              ),
            ),
          ),
        ),
      );
      continue;
    }
    widgets.add(
      _pendingDiamondAt(
        seconds: start,
        top: top,
        height: 20,
        pixelsPerSecond: pixelsPerSecond,
        color: color,
      ),
    );
  }
  return widgets;
}

/// 등록 전 대기 대상 중 클립 없는 타임라인 시점: 눈금자 마름모.
List<Widget> buildPendingRulerTargetPreviewWidgets({
  required List<({String clipId, double startSeconds, double endSeconds})>
  previews,
  required double pixelsPerSecond,
  required double rulerHeight,
}) {
  return [
    for (final preview in previews)
      if (preview.clipId.isEmpty)
        _pendingDiamondAt(
          seconds: preview.startSeconds,
          top: 0,
          height: rulerHeight,
          pixelsPerSecond: pixelsPerSecond,
          color: MultimodalStudioPalette.CANTELOUPE_700,
        ),
  ];
}

Positioned _pendingDiamondAt({
  required double seconds,
  required double top,
  required double height,
  required double pixelsPerSecond,
  required Color color,
}) {
  const hit = 16.0;
  return Positioned(
    left: seconds * pixelsPerSecond - hit / 2,
    top: top,
    width: hit,
    height: height,
    child: IgnorePointer(
      child: Center(
        child: Transform.rotate(
          angle: math.pi / 4,
          child: Icon(Icons.square, size: 11, color: color),
        ),
      ),
    ),
  );
}

Positioned _clipDiamondAt({
  required double seconds,
  required double top,
  required double pixelsPerSecond,
  required Color color,
  required CommentBoardMark mark,
  required List<CommentBoardTooltipRow> tooltipRows,
  required void Function(CommentBoardMark mark) onSelectMark,
  bool selected = false,
}) {
  final size = selected ? 11.0 : 8.0;
  final hit = selected ? 16.0 : 12.0;
  return Positioned(
    left: seconds * pixelsPerSecond - hit / 2,
    top: top,
    width: hit,
    height: 20,
    child: _commentMarkHitTarget(
      mark: mark,
      tooltipRows: tooltipRows,
      onSelectMark: onSelectMark,
      child: Center(
        child: Transform.rotate(
          angle: math.pi / 4,
          child: Icon(Icons.square, size: size, color: color),
        ),
      ),
    ),
  );
}

Widget _commentMarkHitTarget({
  required CommentBoardMark mark,
  required List<CommentBoardTooltipRow> tooltipRows,
  required void Function(CommentBoardMark mark) onSelectMark,
  required Widget child,
}) {
  final hit = GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => onSelectMark(mark),
    child: child,
  );
  if (tooltipRows.isEmpty) {
    return hit;
  }
  return Tooltip(
    waitDuration: _COMMENT_MARK_TOOLTIP_WAIT,
    padding: EdgeInsets.zero,
    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: const BoxDecoration(color: Colors.transparent),
    richMessage: WidgetSpan(
      alignment: PlaceholderAlignment.middle,
      child: _TimelineCommentTooltipCard(rows: tooltipRows),
    ),
    child: hit,
  );
}

/// 타임라인 코멘트 마커용 항목·값 툴팁 카드.
class _TimelineCommentTooltipCard extends StatelessWidget {
  const _TimelineCommentTooltipCard({required this.rows});

  final List<CommentBoardTooltipRow> rows;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 280, minWidth: 160),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: MultimodalStudioPalette.SAND_100,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: MultimodalStudioPalette.SAND_300),
            boxShadow: const [
              BoxShadow(
                color: Color(0x66000000),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  if (i > 0) const SizedBox(height: 6),
                  _TooltipEntry(row: rows[i]),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TooltipEntry extends StatelessWidget {
  const _TooltipEntry({required this.row});

  final CommentBoardTooltipRow row;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 52,
          child: Text(
            row.label,
            style: const TextStyle(
              color: MultimodalStudioPalette.SAND_600,
              fontSize: 11,
              height: 1.35,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            row.value,
            style: const TextStyle(
              color: MultimodalStudioPalette.SAND_900,
              fontSize: 12,
              height: 1.35,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
