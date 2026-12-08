import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../comment_board_marks.dart';
import 'multimodal_studio_palette.dart';
import 'timeline_board_helpers.dart';

const Duration _COMMENT_MARK_TOOLTIP_WAIT = Duration(milliseconds: 400);

/// 보드에 없는(또는 빈) clipId 코멘트 점을 눈금자 깃발로 그린다.
/// 탭은 [onSelectMark] → ViewModel `didSelectCommentBoardMark` 공통.
List<Widget> buildCommentBoardMarkWidgets({
  required List<CommentBoardMark> marks,
  required Set<String> boardClipIds,
  required double pixelsPerSecond,
  required double rulerHeight,
  required String selectedCommentId,
  required void Function(CommentBoardMark mark) onSelectMark,
}) {
  final widgets = <Widget>[];
  for (final mark in marks) {
    if (mark.clipId.isNotEmpty && boardClipIds.contains(mark.clipId)) {
      continue;
    }
    final selected = mark.commentId == selectedCommentId;
    final left = mark.startSeconds * pixelsPerSecond - 7;
    widgets.add(
      Positioned(
        left: left,
        top: 0,
        width: 14,
        height: rulerHeight,
        child: _commentMarkHitTarget(
          mark: mark,
          onSelectMark: onSelectMark,
          child: Center(
            child: Icon(
              Icons.flag,
              size: 14,
              color: selected
                  ? MultimodalStudioPalette.COMMENT_MARK_SELECTED
                  : MultimodalStudioPalette.COMMENT_MARK,
            ),
          ),
        ),
      ),
    );
  }
  return widgets;
}

/// 보드 클립 바(모든 kind) 안 해당 시각에 코멘트 마름모를 그린다.
/// 탭은 [onSelectMark] → ViewModel `didSelectCommentBoardMark` 공통.
List<Widget> buildCommentClipDiamondWidgets({
  required TimelineBoardClip clip,
  required List<CommentBoardMark> marks,
  required double pixelsPerSecond,
  required String selectedCommentId,
  required void Function(CommentBoardMark mark) onSelectMark,
}) {
  if (clip.clipId.isEmpty) {
    return const [];
  }
  final widgets = <Widget>[];
  final top = 4.0 + clip.laneIndex * TIMELINE_TRACK_LANE_HEIGHT;
  final span = clip.endSeconds - clip.startSeconds;
  for (final mark in marks) {
    if (mark.clipId != clip.clipId) {
      continue;
    }
    final clamped = span <= 0
        ? clip.startSeconds
        : mark.startSeconds.clamp(clip.startSeconds, clip.endSeconds);
    final selected = mark.commentId == selectedCommentId;
    final left = clamped * pixelsPerSecond - 6;
    widgets.add(
      Positioned(
        left: left,
        top: top,
        width: 12,
        height: 20,
        child: _commentMarkHitTarget(
          mark: mark,
          onSelectMark: onSelectMark,
          child: Center(
            child: Transform.rotate(
              angle: math.pi / 4,
              child: Icon(
                Icons.square,
                size: 8,
                color: selected
                    ? MultimodalStudioPalette.COMMENT_MARK_SELECTED
                    : MultimodalStudioPalette.COMMENT_MARK,
              ),
            ),
          ),
        ),
      ),
    );
  }
  return widgets;
}

Widget _commentMarkHitTarget({
  required CommentBoardMark mark,
  required void Function(CommentBoardMark mark) onSelectMark,
  required Widget child,
}) {
  final hit = GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: () => onSelectMark(mark),
    child: child,
  );
  if (mark.tooltipText.isEmpty) {
    return hit;
  }
  return Tooltip(
    message: mark.tooltipText,
    waitDuration: _COMMENT_MARK_TOOLTIP_WAIT,
    child: hit,
  );
}
