import 'dart:math' as math;
import 'dart:ui' show FontFeature, PointerDeviceKind;

import 'package:fluent_ui/fluent_ui.dart' show FluentLocalizations;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/widgets/waveform_material_scope.dart';
import '../../screen_comment/comment_register_context_menu.dart';
import '../../screen_comment/edit_screen_comment_dialog.dart';
import '../../screen_comment/screen_comment_session.dart';
import '../../screen_comment/text_screen_comment_dialog.dart';
import '../comment_board_marks.dart';
import '../video_multimodal_view_model.dart';
import 'comment_board_mark_layer.dart';
import 'multimodal_dialogs.dart';
import 'multimodal_studio_palette.dart';
import 'pose_board_mark_layer.dart';
import 'timeline_board_clip_bar.dart';
import 'timeline_board_helpers.dart';
import 'timeline_board_toolbar.dart';
import 'timeline_board_track_labels.dart';
import 'timeline_board_track_tools.dart';

class MultimodalTimelineBoard extends StatefulWidget {
  const MultimodalTimelineBoard({
    super.key,
    required this.viewModel,
    required this.maxHeight,
  });

  final VideoMultimodalViewModel viewModel;
  final double maxHeight;

  @override
  State<MultimodalTimelineBoard> createState() =>
      _MultimodalTimelineBoardState();
}

class _MultimodalTimelineBoardState extends State<MultimodalTimelineBoard> {
  static const double _RULER_HEIGHT = 22;
  static const double _ZOOM_STEP = VideoMultimodalViewModel.TIMELINE_ZOOM_STEP;
  final ScrollController _scrollController = ScrollController();
  final ScrollController _trackLabelScrollController = ScrollController();
  final ScrollController _trackScrollController = ScrollController();
  DateTime _lastAutoScrollAt = DateTime.fromMillisecondsSinceEpoch(0);
  double _trackedPlayhead = -1;
  String _trackedClipId = '';
  String _trackedChartClipId = '';
  double _trackedPixelsPerSecond = -1;
  TimelineClipEdit? _edit;

  VideoMultimodalViewModel get viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();
    _trackedPlayhead = widget.viewModel.playheadSeconds;
    _trackedClipId = widget.viewModel.selectedClipId;
    _trackedChartClipId = widget.viewModel.chartExpandedClipId;
    _trackedPixelsPerSecond = widget.viewModel.pixelsPerSecond;
    _trackLabelScrollController.addListener(_syncTrackRowsFromLabels);
    _trackScrollController.addListener(_syncTrackLabelsFromRows);
  }

  @override
  void didUpdateWidget(covariant MultimodalTimelineBoard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final headMoved = _trackedPlayhead != viewModel.playheadSeconds;
    _trackedPlayhead = viewModel.playheadSeconds;
    final clipChanged = _trackedClipId != viewModel.selectedClipId;
    _trackedClipId = viewModel.selectedClipId;
    final chartClipChanged =
        _trackedChartClipId != viewModel.chartExpandedClipId;
    _trackedChartClipId = viewModel.chartExpandedClipId;
    final previousPps = _trackedPixelsPerSecond;
    final zoomChanged = (previousPps - viewModel.pixelsPerSecond).abs() >= 0.01;
    final previousScroll = _scrollController.hasClients
        ? _scrollController.offset
        : 0.0;
    _trackedPixelsPerSecond = viewModel.pixelsPerSecond;
    if (clipChanged && viewModel.selectedClipId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _revealSelectedTrackLabel();
        }
      });
    }
    if (chartClipChanged && viewModel.chartExpandedClipId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          _scrollToPlayhead();
        }
      });
    } else if (zoomChanged) {
      final anchor = viewModel.takePendingZoomAnchorSeconds();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        if (anchor != null) {
          _scrollToZoomAnchor(
            anchorSeconds: anchor,
            previousPps: previousPps,
            previousScroll: previousScroll,
          );
        } else {
          _scrollToPlayhead();
        }
      });
    }
    if (!headMoved || !viewModel.isVideoPlaying) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _followPlayhead());
  }

  @override
  void dispose() {
    _trackLabelScrollController.removeListener(_syncTrackRowsFromLabels);
    _trackScrollController.removeListener(_syncTrackLabelsFromRows);
    _scrollController.dispose();
    _trackLabelScrollController.dispose();
    _trackScrollController.dispose();
    super.dispose();
  }

  bool _isSyncingRowScroll = false;

  void _syncTrackRowsFromLabels() {
    _alignRowScroll(_trackLabelScrollController, _trackScrollController);
  }

  void _syncTrackLabelsFromRows() {
    _alignRowScroll(_trackScrollController, _trackLabelScrollController);
  }

  void _alignRowScroll(ScrollController source, ScrollController target) {
    if (_isSyncingRowScroll || !source.hasClients || !target.hasClients) {
      return;
    }
    if (!source.position.hasContentDimensions ||
        !target.position.hasContentDimensions) {
      return;
    }
    final offset = source.offset.clamp(0.0, target.position.maxScrollExtent);
    if ((target.offset - offset).abs() < 0.5) {
      return;
    }
    _isSyncingRowScroll = true;
    target.jumpTo(offset);
    _isSyncingRowScroll = false;
  }

  Future<void> _confirmDeleteSelection() async {
    if (viewModel.isSelectedServerClip) {
      final didConfirm = await showDialog<bool>(
        context: context,
        builder: (dialogContext) {
          return WaveformMaterialScope(
            child: AlertDialog(
              content: const Text('이 클립을 삭제할까요?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, false),
                  child: const Text('취소'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext, true),
                  child: const Text('확인'),
                ),
              ],
            ),
          );
        },
      );
      if (didConfirm != true || !mounted) {
        return;
      }
    }
    await viewModel.didTapDeleteSelection();
  }

  void _followPlayhead() {
    if (!_scrollController.hasClients) {
      return;
    }
    final now = DateTime.now();
    if (now.difference(_lastAutoScrollAt).inMilliseconds < 80) {
      return;
    }
    final position = _scrollController.position;
    final head = viewModel.playheadSeconds * viewModel.pixelsPerSecond;
    const margin = 48.0;
    final viewLeft = position.pixels;
    final viewRight = viewLeft + position.viewportDimension;
    if (head >= viewLeft + margin && head <= viewRight - margin) {
      return;
    }
    _lastAutoScrollAt = now;
    _scrollToPlayhead();
  }

  void _scrollToPlayhead() {
    if (!_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    final head = viewModel.playheadSeconds * viewModel.pixelsPerSecond;
    final target = (head - position.viewportDimension * 0.15).clamp(
      0.0,
      position.maxScrollExtent,
    );
    _scrollController.jumpTo(target);
  }

  void _scrollToZoomAnchor({
    required double anchorSeconds,
    required double previousPps,
    required double previousScroll,
  }) {
    if (!_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    final viewportX = anchorSeconds * previousPps - previousScroll;
    final target = (anchorSeconds * viewModel.pixelsPerSecond - viewportX)
        .clamp(0.0, position.maxScrollExtent);
    _scrollController.jumpTo(target);
  }

  void _revealSelectedTrackLabel() {
    if (!_trackLabelScrollController.hasClients) {
      return;
    }
    final rows = buildTimelineBoardRows(viewModel);
    final rowIndex = rows.indexWhere(
      (row) => row.clips.any((clip) => clip.clipId == viewModel.selectedClipId),
    );
    if (rowIndex < 0) {
      return;
    }
    var rowTop = 0.0;
    for (var index = 0; index < rowIndex; index++) {
      rowTop += rows[index].height;
    }
    final position = _trackLabelScrollController.position;
    final offset = revealOffsetForPlacedRow(
      rowTop: rowTop,
      rowExtent: rows[rowIndex].height,
      pixels: position.pixels,
      viewport: position.viewportDimension,
      maxScrollExtent: position.maxScrollExtent,
    );
    if (offset == null) {
      return;
    }
    _trackLabelScrollController.jumpTo(offset);
  }

  double _secondsInBox(BuildContext dropContext, Offset global) {
    final box = dropContext.findRenderObject();
    if (box is! RenderBox) {
      return viewModel.playheadSeconds;
    }
    final local = box.globalToLocal(global);
    return (local.dx / viewModel.pixelsPerSecond)
        .clamp(0.0, viewModel.spanSeconds)
        .toDouble();
  }

  double _secondsAt(double localDx) {
    // 룰러와 트랙의 로컬 좌표에는 이미 가로 스크롤이 반영되어 있다.
    final seconds = localDx / viewModel.pixelsPerSecond;
    return seconds.clamp(0, viewModel.spanSeconds);
  }

  @override
  Widget build(BuildContext context) {
    final rows = buildTimelineBoardRows(viewModel);
    final height = viewModel.timelineBoardHeight.clamp(
      VideoMultimodalViewModel.MIN_TIMELINE_HEIGHT,
      widget.maxHeight,
    );
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 8, 0, 12),
      decoration: BoxDecoration(
        color: MultimodalStudioPalette.SAND_100,
        border: Border.all(color: MultimodalStudioPalette.SAND_300),
        borderRadius: BorderRadius.circular(8),
      ),
      clipBehavior: Clip.antiAlias,
      height: height,
      child: Stack(
        children: [
          _filled(rows),
          if (viewModel.isTrackMenuOpen)
            TimelineBoardTrackMenu(viewModel: viewModel, boardHeight: height),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 6,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onVerticalDragUpdate: (details) {
                viewModel.didDragTimelineBoardHeight(
                  details.delta.dy,
                  maxHeight: widget.maxHeight,
                );
              },
              child: const MouseRegion(
                cursor: SystemMouseCursors.resizeRow,
                child: ColoredBox(color: Color(0x00000000)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filled(List<TimelineBoardRow> rows) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TimelineBoardToolbar(
          viewModel: viewModel,
          onConfirmDeleteSelection: _confirmDeleteSelection,
          onRegisterSelectedCommentTargets: _didRegisterSelectedCommentTargets,
        ),
        _header(),
        if (viewModel.hasTimelineHint) _hint(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: (constraints.maxWidth - 120).clamp(96.0, 420.0),
                    ),
                    child: _trackLabels(rows),
                  ),
                  Expanded(child: _tracks(rows)),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _trackLabels(List<TimelineBoardRow> rows) {
    return TimelineBoardTrackLabels(
      viewModel: viewModel,
      rows: rows,
      scrollController: _trackLabelScrollController,
      onSelectClip: _selectClip,
    );
  }

  void _zoomTimelineByWheel(PointerScrollEvent event, {double? contentX}) {
    final keys = HardwareKeyboard.instance;
    if (!keys.isMetaPressed && !keys.isControlPressed) {
      return;
    }
    final delta = event.scrollDelta.dy != 0
        ? event.scrollDelta.dy
        : event.scrollDelta.dx;
    if (delta == 0) {
      return;
    }
    final factor = delta > 0 ? 1 / _ZOOM_STEP : _ZOOM_STEP;
    final anchor = contentX == null
        ? viewModel.playheadSeconds
        : (contentX / viewModel.pixelsPerSecond).clamp(
            0.0,
            viewModel.spanSeconds,
          );
    viewModel.didZoomTimeline(factor: factor, anchorSeconds: anchor);
  }

  Widget _header() {
    return Listener(
      onPointerSignal: (PointerSignalEvent signal) {
        if (signal is PointerScrollEvent) {
          _zoomTimelineByWheel(signal);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: const BoxDecoration(
          color: MultimodalStudioPalette.SAND_0,
          border: Border(
            bottom: BorderSide(color: MultimodalStudioPalette.SAND_300),
          ),
        ),
        child: Row(
          children: [
            TimelineBoardToolButton(
              viewModel.isVideoPlaying ? '❚❚' : '▶',
              onPressed: viewModel.didTapTogglePlayback,
            ),
            const SizedBox(width: 8),
            TimelineBoardToolButton(
              viewModel.timelinePlaybackRateLabel,
              onPressed: viewModel.didTapCycleTimelinePlaybackRate,
            ),
            const SizedBox(width: 8),
            Text(
              '${viewModel.playheadLabel} | ${viewModel.spanLabel}',
              style: const TextStyle(
                color: MultimodalStudioPalette.GRAPE_500,
                fontSize: 11,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _hint() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 4, 10, 4),
      color: MultimodalStudioPalette.CANTELOUPE_0,
      child: Text(
        viewModel.timelineHint,
        style: const TextStyle(
          color: MultimodalStudioPalette.CANTELOUPE_700,
          fontSize: 11,
        ),
      ),
    );
  }

  void _seekRulerAtContentX(double contentX) {
    final rawSeconds = contentX / viewModel.pixelsPerSecond;
    final seconds = rawSeconds.clamp(0.0, viewModel.spanSeconds);
    viewModel.didSeekToSeconds(seconds);
  }

  Widget _tracks(List<TimelineBoardRow> rows) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (viewModel.chartExpandedClipId.isNotEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) {
              return;
            }
            viewModel.didUpdateTimelineViewportWidth(constraints.maxWidth);
          });
        }
        final width = viewModel.trackWidth > constraints.maxWidth
            ? viewModel.trackWidth
            : constraints.maxWidth;
        return Listener(
          onPointerSignal: (PointerSignalEvent signal) {
            if (signal is! PointerScrollEvent) {
              return;
            }
            final keys = HardwareKeyboard.instance;
            if (!keys.isMetaPressed && !keys.isControlPressed) {
              return;
            }
            final contentX =
                signal.localPosition.dx +
                (_scrollController.hasClients ? _scrollController.offset : 0.0);
            _zoomTimelineByWheel(signal, contentX: contentX);
          },
          child: ScrollConfiguration(
            behavior: ScrollConfiguration.of(context).copyWith(
              dragDevices: {
                PointerDeviceKind.touch,
                PointerDeviceKind.trackpad,
              },
            ),
            child: SingleChildScrollView(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width: width,
                height: constraints.maxHeight,
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ruler(width),
                        Expanded(
                          child: SingleChildScrollView(
                            key: const Key('timeline-track-rows'),
                            controller: _trackScrollController,
                            child: Stack(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    for (final row in rows) _track(row, width),
                                  ],
                                ),
                                if (viewModel.commentRelationLinks.isNotEmpty)
                                  Positioned.fill(
                                    child: IgnorePointer(
                                      child: CustomPaint(
                                        painter: _TimelineRelationLinksPainter(
                                          rows: rows,
                                          links: viewModel.commentRelationLinks,
                                          pixelsPerSecond:
                                              viewModel.pixelsPerSecond,
                                          selectedCommentId:
                                              viewModel.selectedCommentId,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      left:
                          viewModel.playheadSeconds *
                              viewModel.pixelsPerSecond -
                          6,
                      top: 0,
                      bottom: 0,
                      width: 12,
                      child: const IgnorePointer(child: _PlayheadMarker()),
                    ),
                    ...buildCommentBoardMarkWidgets(
                      marks: viewModel.commentBoardMarks,
                      boardClipIds: {
                        for (final row in rows)
                          for (final clip in row.clips)
                            if (clip.clipId.isNotEmpty) clip.clipId,
                      },
                      pixelsPerSecond: viewModel.pixelsPerSecond,
                      rulerHeight: _RULER_HEIGHT,
                      onSelectMark: _didSelectCommentBoardMark,
                      selectedCommentId: viewModel.selectedCommentId,
                      isMarkSelected: viewModel.isCommentTargetSelectMode
                          ? viewModel.doesPendingCommentTargetContainMark
                          : null,
                    ),
                    ...buildPendingRulerTargetPreviewWidgets(
                      previews: viewModel.pendingCommentTargetPreviews,
                      pixelsPerSecond: viewModel.pixelsPerSecond,
                      rulerHeight: _RULER_HEIGHT,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _didCommentAtClipPoint(
    TimelineBoardClip clip,
    double seconds,
  ) async {
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didTogglePendingPointTarget(
        clipId: clip.clipId,
        seconds: seconds,
      );
      _didNotifyCommentTargets();
      return;
    }
    viewModel.preparePointCommentContext(clipId: clip.clipId, seconds: seconds);
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }

  /// 클립 바 우클릭 드래그: 대상 선택 모드면 구간 대상 토글, 아니면 구간으로 등록 창.
  Future<void> _didCommentAtClipRange(
    TimelineBoardClip clip,
    double startSeconds,
    double endSeconds,
  ) async {
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didTogglePendingRangeTarget(
        clipId: clip.clipId,
        startSeconds: startSeconds,
        endSeconds: endSeconds,
      );
      _didNotifyCommentTargets();
      return;
    }
    viewModel.prepareRangeCommentContext(
      clipId: clip.clipId,
      startSeconds: startSeconds,
      endSeconds: endSeconds,
    );
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }

  /// 눈금자 우클릭: range만 등록(selected.clip_id 없음) → 깃발.
  Future<void> _didCommentAtRulerPoint(double localX) async {
    final seconds = (localX / viewModel.pixelsPerSecond).clamp(
      0.0,
      viewModel.spanSeconds,
    );
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didTogglePendingPointTarget(clipId: '', seconds: seconds);
      _didNotifyCommentTargets();
      return;
    }
    viewModel.preparePointCommentContext(clipId: '', seconds: seconds);
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }

  Future<void> _didRegisterSelectedCommentTargets(BuildContext context) async {
    if (!viewModel.prepareSelectedCommentTargetsForRegister()) {
      return;
    }
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
    _didNotifyCommentTargets();
  }

  void _didSelectCommentBoardMark(CommentBoardMark mark) {
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didTogglePendingMarkTargets(mark);
      _didNotifyCommentTargets();
      return;
    }
    viewModel.didSelectCommentBoardMark(mark);
  }

  void _didNotifyCommentTargets() {
    if (!mounted) {
      return;
    }
    context.read<ScreenCommentSession>().didChangeCommentTargets();
  }

  Widget _ruler(double width) {
    final span = viewModel.spanSeconds;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onHorizontalDragDown: (details) =>
            _seekRulerAtContentX(details.localPosition.dx),
        onHorizontalDragStart: (details) =>
            _seekRulerAtContentX(details.localPosition.dx),
        onHorizontalDragUpdate: (details) =>
            _seekRulerAtContentX(details.localPosition.dx),
        onSecondaryTapUp: (details) async {
          if (viewModel.isCommentTargetSelectMode) {
            await _didCommentAtRulerPoint(details.localPosition.dx);
          }
          if (!mounted) {
            return;
          }
          final didSelect = await showCommentRegisterContextMenu(
            context,
            globalPosition: details.globalPosition,
          );
          if (!mounted || !didSelect) {
            return;
          }
          if (viewModel.isCommentTargetSelectMode) {
            await _didRegisterSelectedCommentTargets(context);
            return;
          }
          await _didCommentAtRulerPoint(details.localPosition.dx);
        },
        child: CustomPaint(
          size: Size(width, _RULER_HEIGHT),
          painter: TimelineRulerPainter(
            spanSeconds: span,
            pixelsPerSecond: viewModel.pixelsPerSecond,
          ),
        ),
      ),
    );
  }

  Widget _track(TimelineBoardRow row, double width) {
    final previews = viewModel.pendingCommentTargetPreviews;
    Widget content = Stack(
      children: [
        for (final clip in row.clips)
          TimelineBoardClipBar(
            viewModel: viewModel,
            clip: clip,
            row: row,
            edit: _edit,
            isSelected: _isClipSelected(clip),
            onTap: () => _selectClip(clip),
            onBeginEdit: _beginEdit,
            onMove: _moveEdit,
            onResize: _resizeEdit,
            onCommit: _commitEdit,
            onClear: _clearEdit,
            onCommentAtPoint: _didCommentAtClipPoint,
            onCommentAtRange: _didCommentAtClipRange,
            onRegisterSelectedCommentTargets: () =>
                _didRegisterSelectedCommentTargets(context),
          ),
        for (final clip in row.clips)
          if (clip.poseMarks.isNotEmpty)
            ...buildPoseBoardMarkWidgets(
              clip: clip,
              pixelsPerSecond: viewModel.pixelsPerSecond,
              seekHandler: viewModel.didSeekToSeconds,
              commentLaneExtras: row.commentLaneExtras,
            ),
        for (final clip in row.clips)
          ...buildCommentClipDiamondWidgets(
            clip: clip,
            marks: viewModel.commentBoardMarks,
            pixelsPerSecond: viewModel.pixelsPerSecond,
            onSelectMark: _didSelectCommentBoardMark,
            selectedCommentId: viewModel.selectedCommentId,
            isMarkSelected: viewModel.isCommentTargetSelectMode
                ? viewModel.doesPendingCommentTargetContainMark
                : null,
            commentLaneExtras: row.commentLaneExtras,
          ),
        for (final clip in row.clips)
          ...buildPendingClipTargetPreviewWidgets(
            clip: clip,
            previews: previews,
            pixelsPerSecond: viewModel.pixelsPerSecond,
            commentLaneExtras: row.commentLaneExtras,
          ),
      ],
    );
    if (!row.isEnabled) {
      content = IgnorePointer(child: Opacity(opacity: 0.4, child: content));
    }
    final track = GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: row.isEnabled
          ? (details) =>
                viewModel.didSeekToSeconds(_secondsAt(details.localPosition.dx))
          : null,
      child: Container(
        height: row.height,
        width: width,
        color: MultimodalStudioPalette.SAND_0,
        child: content,
      ),
    );
    if (!viewModel.isServerTimelineTrack(row.trackId) || !row.isEnabled) {
      return track;
    }
    return Builder(
      builder: (dropContext) {
        return DragTarget<String>(
          onAcceptWithDetails: (details) {
            _acceptDroppedAsset(
              dragData: details.data,
              trackId: row.trackId,
              startSeconds: _secondsInBox(dropContext, details.offset),
            );
          },
          builder: (context, candidate, rejected) {
            return ColoredBox(
              color: candidate.isEmpty
                  ? Colors.transparent
                  : MultimodalStudioPalette.GRAPE_100,
              child: track,
            );
          },
        );
      },
    );
  }

  void _beginEdit(TimelineBoardClip clip) {
    setState(() {
      _edit = TimelineClipEdit(
        clipId: rangeIdOf(clip),
        isBar: clip.clipId.isEmpty,
        startSeconds: clip.startSeconds,
        endSeconds: clip.endSeconds,
      );
    });
  }

  void _moveEdit(String clipId, double deltaSeconds) {
    final edit = _edit;
    if (edit == null || edit.clipId != clipId) {
      return;
    }
    final limit = edit.isBar ? double.infinity : viewModel.spanSeconds;
    setState(() => _edit = edit.move(deltaSeconds, limit));
  }

  void _resizeEdit(
    String clipId,
    double deltaSeconds, {
    required bool isLeading,
  }) {
    final edit = _edit;
    if (edit == null || edit.clipId != clipId) {
      return;
    }
    final limit = edit.isBar ? double.infinity : viewModel.spanSeconds;
    setState(
      () => _edit = isLeading
          ? edit.resizeLeading(deltaSeconds)
          : edit.resizeTrailing(deltaSeconds, limit),
    );
  }

  void _commitEdit() {
    final edit = _edit;
    if (edit == null) {
      return;
    }
    if (edit.isBar) {
      viewModel.didCommitBarRange(
        edit.clipId,
        edit.startSeconds,
        edit.endSeconds,
      );
    } else {
      viewModel.didCommitClipRange(
        edit.clipId,
        edit.startSeconds,
        edit.endSeconds,
      );
    }
    setState(() => _edit = null);
  }

  void _clearEdit() {
    setState(() => _edit = null);
  }

  Future<void> _acceptDroppedAsset({
    required String dragData,
    required String trackId,
    required double startSeconds,
  }) async {
    await viewModel.didDropAsset(
      dragData: dragData,
      trackId: trackId,
      startSeconds: startSeconds,
    );
    await _showCreatedClipNotice();
  }

  Future<void> _showCreatedClipNotice() async {
    final notice = viewModel.takeCreatedClipNotice();
    if (notice == null || !mounted) {
      return;
    }
    await showMultimodalCreatedClipDialog(context, notice);
  }

  void _selectClip(TimelineBoardClip clip) {
    if (viewModel.isCommentTargetSelectMode && clip.clipId.isNotEmpty) {
      viewModel.didTogglePendingClipTarget(clip.clipId);
      _didNotifyCommentTargets();
      return;
    }
    if (viewModel.isRelationMode && clip.clipId.isNotEmpty) {
      _selectClipForRelation(clip);
      return;
    }
    if (clip.attachmentId.isNotEmpty) {
      viewModel.didTapBar(clip.attachmentId);
      return;
    }
    viewModel.didSelectSampleClip(clip.clipId);
  }

  Future<void> _selectClipForRelation(TimelineBoardClip clip) async {
    await viewModel.didTapClipForRelation(clip.clipId);
    viewModel.didSeekToSeconds(clip.startSeconds);
    final draft = viewModel.takePendingRelationDraft();
    if (draft == null) {
      await _showCreatedClipNotice();
      return;
    }
    if (!mounted) {
      return;
    }
    final composed = await showScreenCommentFormDialog(
      _fluentDialogContext(context),
      title: '관계 코멘트 등록',
      initialBody: draft.body,
      allowLabel: true,
      preferSelfAuthorDefault: true,
      returnAuthorOnlyIfChanged: false,
      contextHint: draft.body,
    );
    if (!mounted) {
      return;
    }
    if (composed == null) {
      viewModel.didTapCancelRelationMode();
      return;
    }
    await viewModel.didConfirmRelationComment(
      draft: draft,
      body: composed.body,
      labelValueIds: composed.labelValueIds,
      authorAccountId: composed.authorAccountId ?? '',
    );
    await _showCreatedClipNotice();
  }

  bool _isClipSelected(TimelineBoardClip clip) {
    if (clip.clipId.isNotEmpty) {
      return clip.clipId == viewModel.selectedClipId ||
          viewModel.relationSelectedClipIds.contains(clip.clipId) ||
          (viewModel.isCommentTargetSelectMode &&
              viewModel.doesPendingCommentTargetContainClip(clip.clipId));
    }
    return clip.attachmentId.isNotEmpty &&
        clip.attachmentId == (viewModel.selectedBar?.attachmentId ?? '');
  }
}

/// 재생 위치 세로선 + 상단 역삼각형(수집 모니터링 NowMarker와 동일 형태).
class _PlayheadMarker extends StatelessWidget {
  const _PlayheadMarker();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomPaint(
          size: const Size(12, 8),
          painter: const _PlayheadCaretPainter(
            color: MultimodalStudioPalette.DANGER,
          ),
        ),
        Expanded(
          child: Center(
            child: Container(width: 2, color: MultimodalStudioPalette.DANGER),
          ),
        ),
      ],
    );
  }
}

class _PlayheadCaretPainter extends CustomPainter {
  const _PlayheadCaretPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _PlayheadCaretPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _TimelineRelationLinksPainter extends CustomPainter {
  const _TimelineRelationLinksPainter({
    required this.rows,
    required this.links,
    required this.pixelsPerSecond,
    required this.selectedCommentId,
  });

  final List<TimelineBoardRow> rows;
  final List<CommentRelationLink> links;
  final double pixelsPerSecond;
  final String selectedCommentId;

  @override
  void paint(Canvas canvas, Size size) {
    final centers = <String, Offset>{};
    var rowTop = 0.0;
    for (final row in rows) {
      for (final clip in row.clips) {
        if (clip.clipId.isEmpty) {
          continue;
        }
        final centerX =
            ((clip.startSeconds + clip.endSeconds) * 0.5) * pixelsPerSecond;
        final centerY = row.isChartExpanded
            ? rowTop + row.height * 0.5
            : rowTop +
                  row.laneTop(clip.laneIndex) +
                  timelineLaneHeight(clip.laneIndex, row.commentLaneExtras) *
                      0.5;
        centers[clip.clipId] = Offset(centerX, centerY);
      }
      rowTop += row.height;
    }

    for (final link in links) {
      final from = centers[link.fromClipId];
      final to = centers[link.toClipId];
      if (from == null || to == null) {
        continue;
      }
      final isSelected =
          selectedCommentId.isNotEmpty && link.commentId == selectedCommentId;
      final color = isSelected
          ? const Color(0xFF38BDF8)
          : const Color(0xFFF59E0B).withValues(alpha: 0.85);
      final strokePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = isSelected ? 2.6 : 1.8
        ..strokeCap = StrokeCap.round;

      final path = Path()..moveTo(from.dx, from.dy);
      final dx = to.dx - from.dx;
      final dy = to.dy - from.dy;
      final Offset tangentFrom;
      if (dy.abs() < 4) {
        final midX = (from.dx + to.dx) * 0.5;
        final archY = math.max(6.0, from.dy - 18.0);
        path.quadraticBezierTo(midX, archY, to.dx, to.dy);
        tangentFrom = Offset(midX, archY);
      } else {
        final c1 = Offset(from.dx + dx * 0.45, from.dy);
        final c2 = Offset(to.dx - dx * 0.45, to.dy);
        path.cubicTo(c1.dx, c1.dy, c2.dx, c2.dy, to.dx, to.dy);
        tangentFrom = c2;
      }
      canvas.drawPath(path, strokePaint);

      final dotPaint = Paint()..color = color;
      canvas.drawCircle(from, isSelected ? 4.5 : 3.5, dotPaint);
      canvas.drawCircle(to, isSelected ? 4.5 : 3.5, dotPaint);

      final angle = math.atan2(to.dy - tangentFrom.dy, to.dx - tangentFrom.dx);
      const arrowLen = 7.5;
      const arrowSpread = 0.5;
      final arrowTip = Offset(
        to.dx - math.cos(angle) * 4.0,
        to.dy - math.sin(angle) * 4.0,
      );
      final arrowPath = Path()
        ..moveTo(arrowTip.dx, arrowTip.dy)
        ..lineTo(
          arrowTip.dx - arrowLen * math.cos(angle - arrowSpread),
          arrowTip.dy - arrowLen * math.sin(angle - arrowSpread),
        )
        ..lineTo(
          arrowTip.dx - arrowLen * math.cos(angle + arrowSpread),
          arrowTip.dy - arrowLen * math.sin(angle + arrowSpread),
        )
        ..close();
      canvas.drawPath(arrowPath, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _TimelineRelationLinksPainter oldDelegate) {
    return oldDelegate.rows != rows ||
        oldDelegate.links != links ||
        oldDelegate.pixelsPerSecond != pixelsPerSecond ||
        oldDelegate.selectedCommentId != selectedCommentId;
  }
}

/// Material Localizations가 Fluent 번역을 가리면, Fluent가 보이는 조상 문맥으로 연다.
BuildContext _fluentDialogContext(BuildContext context) {
  if (_hasFluentLocalizations(context)) {
    return context;
  }
  BuildContext? host;
  context.visitAncestorElements((element) {
    if (!_hasFluentLocalizations(element)) {
      return true;
    }
    host = element;
    return false;
  });
  return host ?? context;
}

bool _hasFluentLocalizations(BuildContext context) {
  return Localizations.of<FluentLocalizations>(context, FluentLocalizations) !=
      null;
}
