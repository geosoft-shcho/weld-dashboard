import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../screen_comment/comment_register_context_menu.dart';
import '../comment_board_marks.dart';
import 'multimodal_studio_palette.dart';
import 'video_frame_mark_layer.dart';

/// 오른쪽 드래그로 박스를 그리고 ViewModel 스텁에만 남긴다. 좌표는 CreateComment에 안 넣는다.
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
            if (event.buttons != kSecondaryMouseButton) {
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

  @override
  void paint(Canvas canvas, Size size) {
    if (frame.isEmpty) {
      return;
    }
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = MultimodalStudioPalette.GRAPE_500;
    for (final box in boxes) {
      final rect = Rect.fromLTWH(
        frame.left + box.left * frame.width,
        frame.top + box.top * frame.height,
        box.width * frame.width,
        box.height * frame.height,
      );
      canvas.drawRect(rect, stroke);
      _drawDiamond(
        canvas,
        Offset(rect.center.dx, rect.top - 8),
      );
    }
    final start = draftStart;
    final end = draftEnd;
    if (start != null && end != null) {
      final draft = Rect.fromPoints(start, end).intersect(frame);
      if (!draft.isEmpty) {
        canvas.drawRect(draft, stroke);
      }
    }
  }

  void _drawDiamond(Canvas canvas, Offset center) {
    final path = Path()
      ..moveTo(center.dx, center.dy - 5)
      ..lineTo(center.dx + 5, center.dy)
      ..lineTo(center.dx, center.dy + 5)
      ..lineTo(center.dx - 5, center.dy)
      ..close();
    canvas.drawPath(
      path,
      Paint()..color = MultimodalStudioPalette.GRAPE_500,
    );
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
