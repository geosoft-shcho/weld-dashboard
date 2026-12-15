import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../screen_comment/comment_register_context_menu.dart';
import '../comment_board_marks.dart';
import 'multimodal_studio_palette.dart';
import 'video_frame_mark_layer.dart';

/// 오른쪽 드래그로 Stage 영상 위 영역(0~1)을 지정하고 서버 locator 박스를 표시한다.
class StubVideoCommentOverlay extends StatefulWidget {
  const StubVideoCommentOverlay({
    super.key,
    required this.boxes,
    required this.playheadSeconds,
    required this.videoSize,
    required this.onBoxCommitted,
    this.onCommentAtPlayhead,
  });

  final List<StubVideoCommentBox> boxes;
  final double playheadSeconds;
  final Size videoSize;
  final void Function(StubVideoCommentBox box) onBoxCommitted;

  /// 드래그가 짧으면 시각만 CreateComment하는 경로.
  final VoidCallback? onCommentAtPlayhead;

  @override
  State<StubVideoCommentOverlay> createState() =>
      _StubVideoCommentOverlayState();
}

class _StubVideoCommentOverlayState extends State<StubVideoCommentOverlay> {
  Offset? _dragStart;
  Offset? _dragCurrent;
  int? _pointer;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final view = Size(constraints.maxWidth, constraints.maxHeight);
        final frame = fittedVideoFrame(widget.videoSize, view);
        return Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: (event) {
            if ((event.buttons & kSecondaryMouseButton) == 0) {
              return;
            }
            if (frame.isEmpty || !frame.contains(event.localPosition)) {
              return;
            }
            setState(() {
              _pointer = event.pointer;
              _dragStart = event.localPosition;
              _dragCurrent = event.localPosition;
            });
          },
          onPointerMove: (event) {
            if (_pointer != event.pointer || _dragStart == null) {
              return;
            }
            setState(() {
              _dragCurrent = event.localPosition;
            });
          },
          onPointerUp: (event) async {
            if (_pointer != event.pointer) {
              return;
            }
            final start = _dragStart;
            final end = event.localPosition;
            _pointer = null;
            _dragStart = null;
            _dragCurrent = null;
            setState(() {});
            if (start == null || frame.isEmpty) {
              return;
            }
            final box = _normalizedBox(start, end, frame);
            if (box == null) {
              final didSelect = await showCommentRegisterContextMenu(
                context,
                globalPosition: event.position,
              );
              if (!mounted || !didSelect) {
                return;
              }
              widget.onCommentAtPlayhead?.call();
              return;
            }
            widget.onBoxCommitted(box);
          },
          onPointerCancel: (event) {
            if (_pointer != event.pointer) {
              return;
            }
            setState(() {
              _pointer = null;
              _dragStart = null;
              _dragCurrent = null;
            });
          },
          child: CustomPaint(
            painter: _StubCommentPainter(
              boxes: widget.boxes,
              playheadSeconds: widget.playheadSeconds,
              frame: frame,
              draftStart: _dragStart,
              draftEnd: _dragCurrent,
            ),
            child: const SizedBox.expand(),
          ),
        );
      },
    );
  }

  StubVideoCommentBox? _normalizedBox(Offset start, Offset end, Rect frame) {
    final left = (start.dx < end.dx ? start.dx : end.dx).clamp(
      frame.left,
      frame.right,
    );
    final top = (start.dy < end.dy ? start.dy : end.dy).clamp(
      frame.top,
      frame.bottom,
    );
    final right = (start.dx > end.dx ? start.dx : end.dx).clamp(
      frame.left,
      frame.right,
    );
    final bottom = (start.dy > end.dy ? start.dy : end.dy).clamp(
      frame.top,
      frame.bottom,
    );
    final width = right - left;
    final height = bottom - top;
    if (width < 4 || height < 4 || frame.width <= 0 || frame.height <= 0) {
      return null;
    }
    return StubVideoCommentBox(
      left: (left - frame.left) / frame.width,
      top: (top - frame.top) / frame.height,
      width: width / frame.width,
      height: height / frame.height,
      playheadSeconds: widget.playheadSeconds,
    );
  }
}

class _StubCommentPainter extends CustomPainter {
  const _StubCommentPainter({
    required this.boxes,
    required this.playheadSeconds,
    required this.frame,
    required this.draftStart,
    required this.draftEnd,
  });

  final List<StubVideoCommentBox> boxes;
  final double playheadSeconds;
  final Rect frame;
  final Offset? draftStart;
  final Offset? draftEnd;

  static const Color _detect = MultimodalStudioPalette.KALE_300;
  static const Color _labelInk = Color(0xFF0A0A0A);

  @override
  void paint(Canvas canvas, Size size) {
    if (frame.isEmpty) {
      return;
    }
    for (final box in boxes) {
      final rect = Rect.fromLTWH(
        frame.left + box.left * frame.width,
        frame.top + box.top * frame.height,
        box.width * frame.width,
        box.height * frame.height,
      );
      _drawDetectionBox(canvas, rect);
      _drawCornerBrackets(canvas, rect);
      _drawCaption(canvas, box, rect);
    }
    final start = draftStart;
    final end = draftEnd;
    if (start != null && end != null) {
      final draft = Rect.fromPoints(start, end).intersect(frame);
      if (!draft.isEmpty) {
        _drawDetectionBox(canvas, draft);
        _drawCornerBrackets(canvas, draft);
      }
    }
  }

  void _drawDetectionBox(Canvas canvas, Rect rect) {
    canvas.drawRect(
      rect,
      Paint()..color = _detect.withValues(alpha: 0.12),
    );
    canvas.drawRect(
      rect,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..color = _detect,
    );
  }

  void _drawCornerBrackets(Canvas canvas, Rect rect) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.square
      ..color = _detect;
    final arm = (rect.shortestSide * 0.18).clamp(8.0, 18.0);
    // top-left
    canvas.drawPath(
      Path()
        ..moveTo(rect.left, rect.top + arm)
        ..lineTo(rect.left, rect.top)
        ..lineTo(rect.left + arm, rect.top),
      paint,
    );
    // top-right
    canvas.drawPath(
      Path()
        ..moveTo(rect.right - arm, rect.top)
        ..lineTo(rect.right, rect.top)
        ..lineTo(rect.right, rect.top + arm),
      paint,
    );
    // bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(rect.left, rect.bottom - arm)
        ..lineTo(rect.left, rect.bottom)
        ..lineTo(rect.left + arm, rect.bottom),
      paint,
    );
    // bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(rect.right - arm, rect.bottom)
        ..lineTo(rect.right, rect.bottom)
        ..lineTo(rect.right, rect.bottom - arm),
      paint,
    );
  }

  void _drawCaption(Canvas canvas, StubVideoCommentBox box, Rect rect) {
    final label = box.labelText.trim().isEmpty ? '라벨 없음' : box.labelText.trim();
    final idLine = box.commentId.isEmpty ? '#—' : '#${box.commentId}';
    final painter = TextPainter(
      text: TextSpan(
        text: '$label  $idLine',
        style: const TextStyle(
          color: _labelInk,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout(maxWidth: 240);
    const padX = 6.0;
    const padY = 3.0;
    final chipWidth = painter.width + padX * 2;
    final chipHeight = painter.height + padY * 2;
    var left = rect.left;
    var top = rect.top - chipHeight;
    if (top < frame.top) {
      top = rect.top;
    }
    if (left + chipWidth > frame.right) {
      left = (frame.right - chipWidth).clamp(frame.left, frame.right);
    }
    final chip = Rect.fromLTWH(left, top, chipWidth, chipHeight);
    canvas.drawRect(chip, Paint()..color = _detect);
    painter.paint(canvas, Offset(left + padX, top + padY));
  }

  @override
  bool shouldRepaint(covariant _StubCommentPainter oldDelegate) {
    return oldDelegate.boxes != boxes ||
        oldDelegate.playheadSeconds != playheadSeconds ||
        oldDelegate.frame != frame ||
        oldDelegate.draftStart != draftStart ||
        oldDelegate.draftEnd != draftEnd;
  }
}
