import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../screen_comment/comment_register_context_menu.dart';
import '../../screen_comment/text_screen_comment_dialog.dart';
import '../video_multimodal_view_model.dart';
import 'audio_clip_chart.dart';
import 'multimodal_studio_palette.dart';
import 'timeline_board_helpers.dart';
import 'timeseries_clip_chart.dart';

/// 타임라인 한 클립(바) UI. 드래그·리사이즈·차트 표시.
class TimelineBoardClipBar extends StatelessWidget {
  const TimelineBoardClipBar({
    super.key,
    required this.viewModel,
    required this.clip,
    required this.row,
    required this.edit,
    required this.isSelected,
    required this.onTap,
    required this.onBeginEdit,
    required this.onMove,
    required this.onResize,
    required this.onCommit,
    required this.onClear,
    this.onCommentAtPoint,
    this.onCommentAtRange,
    this.onRegisterSelectedCommentTargets,
  });

  final VideoMultimodalViewModel viewModel;
  final TimelineBoardClip clip;
  final TimelineBoardRow row;
  final TimelineClipEdit? edit;
  final bool isSelected;
  final VoidCallback onTap;
  final ValueChanged<TimelineBoardClip> onBeginEdit;
  final void Function(String clipId, double deltaSeconds) onMove;
  final void Function(String clipId, double deltaSeconds, {required bool isLeading})
      onResize;
  final VoidCallback onCommit;
  final VoidCallback onClear;
  final void Function(TimelineBoardClip clip, double seconds)? onCommentAtPoint;
  final void Function(
    TimelineBoardClip clip,
    double startSeconds,
    double endSeconds,
  )? onCommentAtRange;
  final Future<void> Function()? onRegisterSelectedCommentTargets;

  @override
  Widget build(BuildContext context) {
    final range = _shownRange();
    final left = range.startSeconds * viewModel.pixelsPerSecond;
    var width =
        (range.endSeconds - range.startSeconds) * viewModel.pixelsPerSecond;
    final minimum = VideoMultimodalViewModel.MIN_CLIP_WIDTH;
    if (width < minimum) {
      width = minimum;
    }
    final canEdit = rangeIdOf(clip).isNotEmpty && !clip.isChartExpanded;
    if (canEdit && isSelected && width < 12) {
      width = 12;
    }
    if (clip.isChartExpanded) {
      final rawDurationMs = ((range.endSeconds - range.startSeconds) * 1000)
          .round();
      final durationMs = rawDurationMs < 1 ? 1 : rawDurationMs;
      final chartKind = clipChartKindOf(clip.kind);
      final Widget chart;
      switch (chartKind) {
        case ClipChartKind.audio:
          chart = AudioClipChart(
            amplitudes: viewModel.audioAmplitudes,
            isLoading: viewModel.isAudioChartLoading,
            errorMessage: viewModel.audioChartError,
            durationMs: durationMs,
            selectedTimeMs: viewModel.timeseriesSelectedTimeMs,
            onTimeTapMs: viewModel.didTapAudioChartTime,
          );
        case ClipChartKind.timeseries:
          chart = TimeseriesClipChart(
            key: ValueKey<String>('timeseries-chart-${clip.clipId}'),
            series: viewModel.timeseriesSeries,
            isLoading: viewModel.isTimeseriesChartLoading,
            errorMessage: viewModel.timeseriesChartError,
            durationMs: durationMs,
            selectedTimeMs: viewModel.timeseriesSelectedTimeMs,
            selectedTimeLabel: viewModel.playheadLabel,
            onTimeTapMs: viewModel.didTapTimeseriesChartTime,
            commentMarks: viewModel.timeseriesCommentChartMarks,
            onCommentMarkTap: (mark) {
              viewModel.didSelectCommentBoardMark(mark.boardMark);
            },
            onCommentAtChart: ({
              required int timeMs,
              required String channelName,
              required String valueUnit,
              double? value,
            }) {
              _didCommentAtTimeseriesChart(
                context,
                timeMs: timeMs,
                channelName: channelName,
                valueUnit: valueUnit,
                value: value,
              );
            },
          );
        case null:
          chart = const SizedBox.shrink();
      }
      return Positioned(
        left: left,
        top: 0,
        width: width,
        height: row.height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: Border.all(
              color: MultimodalStudioPalette.GRAPE_400,
              width: 1,
            ),
          ),
          child: chart,
        ),
      );
    }
    double secondsAt(double dx) {
      final span = range.endSeconds - range.startSeconds;
      final fraction = width <= 0 ? 0.0 : (dx / width).clamp(0.0, 1.0);
      return range.startSeconds + span * fraction;
    }

    final canComment = onCommentAtPoint != null && clip.clipId.isNotEmpty;
    return Positioned(
      left: left,
      top: 4 + row.laneTop(clip.laneIndex),
      width: width,
      height: 20,
      child: GestureDetector(
        onTap: onTap,
        onHorizontalDragStart: canEdit ? (_) => onBeginEdit(clip) : null,
        onHorizontalDragUpdate: canEdit
            ? (details) => onMove(
                rangeIdOf(clip),
                details.delta.dx / viewModel.pixelsPerSecond,
              )
            : null,
        onHorizontalDragEnd: canEdit ? (_) => onCommit() : null,
        onHorizontalDragCancel: canEdit ? () => onClear() : null,
        child: _ClipCommentPointer(
          isEnabled: canComment,
          width: width,
          onClick: (globalPosition, dx) => _didSecondaryClick(
            context,
            globalPosition: globalPosition,
            seconds: secondsAt(dx),
          ),
          onRange: (startDx, endDx) => onCommentAtRange?.call(
            clip,
            secondsAt(startDx),
            secondsAt(endDx),
          ),
          child: DecoratedBox(
          decoration: BoxDecoration(
            color: clip.background,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: isSelected
                  ? MultimodalStudioPalette.GRAPE_500
                  : clip.border,
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text(
                  clip.rateLabel.isEmpty
                      ? clip.text
                      : '${clip.text} ${clip.rateLabel}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: clip.foreground,
                    fontSize: 11,
                    height: 1.6,
                    fontWeight: clip.hasLabel
                        ? FontWeight.w700
                        : FontWeight.w400,
                  ),
                ),
              ),
              if (canEdit && isSelected) ...[
                Positioned(
                  left: 0,
                  top: 0,
                  bottom: 0,
                  width: 6,
                  child: _resizeHandle(isLeading: true),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  bottom: 0,
                  width: 6,
                  child: _resizeHandle(isLeading: false),
                ),
              ],
            ],
          ),
        ),
        ),
      ),
    );
  }

  /// 짧은 우클릭: 대상 선택 모드면 시점을 토글하고, 「코멘트 등록」을 고르면 등록한다.
  Future<void> _didSecondaryClick(
    BuildContext context, {
    required Offset globalPosition,
    required double seconds,
  }) async {
    if (viewModel.isCommentTargetSelectMode) {
      onCommentAtPoint!(clip, seconds);
    }
    final didSelect = await showCommentRegisterContextMenu(
      context,
      globalPosition: globalPosition,
    );
    if (!context.mounted || !didSelect) {
      return;
    }
    if (viewModel.isCommentTargetSelectMode) {
      await onRegisterSelectedCommentTargets?.call();
      return;
    }
    onCommentAtPoint!(clip, seconds);
  }

  Widget _resizeHandle({required bool isLeading}) {
    return GestureDetector(
      onHorizontalDragStart: (_) => onBeginEdit(clip),
      onHorizontalDragUpdate: (details) => onResize(
        rangeIdOf(clip),
        details.delta.dx / viewModel.pixelsPerSecond,
        isLeading: isLeading,
      ),
      onHorizontalDragEnd: (_) => onCommit(),
      onHorizontalDragCancel: onClear,
      child: const MouseRegion(
        cursor: SystemMouseCursors.resizeColumn,
        child: ColoredBox(color: Color(0x66FFFFFF)),
      ),
    );
  }

  TimelineClipEdit _shownRange() {
    final active = edit;
    final rangeId = rangeIdOf(clip);
    if (active != null && active.clipId == rangeId) {
      return active;
    }
    return TimelineClipEdit(
      clipId: rangeId,
      isBar: clip.clipId.isEmpty,
      startSeconds: clip.startSeconds,
      endSeconds: clip.endSeconds,
    );
  }

  Future<void> _didCommentAtTimeseriesChart(
    BuildContext context, {
    required int timeMs,
    required String channelName,
    required String valueUnit,
    double? value,
  }) async {
    final range = _shownRange();
    final seconds = (range.startSeconds + timeMs / 1000.0).clamp(
      range.startSeconds,
      range.endSeconds,
    );
    if (viewModel.isCommentTargetSelectMode) {
      onCommentAtPoint?.call(clip, seconds);
      return;
    }
    viewModel.prepareTimeseriesChartCommentContext(
      clipId: clip.clipId,
      seconds: seconds,
      channelName: channelName,
      valueUnit: valueUnit,
      value: value,
    );
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }
}

/// 클립 바 오른쪽 버튼: 짧게 누르면 시점, 끌면 구간. 끄는 동안 구간 밴드를 그린다.
class _ClipCommentPointer extends StatefulWidget {
  const _ClipCommentPointer({
    required this.isEnabled,
    required this.width,
    required this.onClick,
    required this.onRange,
    required this.child,
  });

  /// 이 거리(px) 미만으로 움직이면 짧은 우클릭으로 본다.
  static const double DRAG_THRESHOLD = 4;

  final bool isEnabled;
  final double width;
  final void Function(Offset globalPosition, double dx) onClick;
  final void Function(double startDx, double endDx) onRange;
  final Widget child;

  @override
  State<_ClipCommentPointer> createState() => _ClipCommentPointerState();
}

class _ClipCommentPointerState extends State<_ClipCommentPointer> {
  int? _pointer;
  double? _startDx;
  double? _currentDx;
  bool _isDragging = false;

  double _clampedDx(double dx) => dx.clamp(0.0, widget.width);

  void _reset() {
    _pointer = null;
    _startDx = null;
    _currentDx = null;
    _isDragging = false;
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isEnabled) {
      return widget.child;
    }
    final startDx = _startDx;
    final currentDx = _currentDx;
    final bandLeft = (startDx == null || currentDx == null)
        ? 0.0
        : (startDx < currentDx ? startDx : currentDx);
    final bandWidth = (startDx == null || currentDx == null)
        ? 0.0
        : (currentDx - startDx).abs();
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (event) {
        if ((event.buttons & kSecondaryMouseButton) == 0) {
          return;
        }
        setState(() {
          _pointer = event.pointer;
          _startDx = _clampedDx(event.localPosition.dx);
          _currentDx = _startDx;
          _isDragging = false;
        });
      },
      onPointerMove: (event) {
        final start = _startDx;
        if (_pointer != event.pointer || start == null) {
          return;
        }
        final dx = _clampedDx(event.localPosition.dx);
        setState(() {
          _currentDx = dx;
          if ((dx - start).abs() >= _ClipCommentPointer.DRAG_THRESHOLD) {
            _isDragging = true;
          }
        });
      },
      onPointerUp: (event) {
        final start = _startDx;
        if (_pointer != event.pointer || start == null) {
          return;
        }
        final end = _clampedDx(event.localPosition.dx);
        final isDragging = _isDragging;
        setState(_reset);
        if (isDragging) {
          widget.onRange(start, end);
          return;
        }
        widget.onClick(event.position, start);
      },
      onPointerCancel: (event) {
        if (_pointer == event.pointer) {
          setState(_reset);
        }
      },
      child: Stack(
        children: [
          widget.child,
          if (_isDragging)
            Positioned(
              left: bandLeft,
              top: 0,
              bottom: 0,
              width: bandWidth,
              child: const IgnorePointer(
                child: ColoredBox(color: Color(0x66FFC857)),
              ),
            ),
        ],
      ),
    );
  }
}
