import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart';

import '../../../../domain/entities/tool_run.dart';
import '../../../../domain/entities/upload_trace.dart';
import '../../../core/themes/app_theme.dart';
import '../pipeline_trace_view_model.dart';
import 'pipeline_stage_chips.dart';
import 'pipeline_trace_graph_view.dart';
import 'pipeline_trace_list.dart';

enum _PipelinePane { graph, list }

/// 적재 파이프라인 탭: 칩 + 가로 그래프 + 목록 패널(토글·핸들 스왑).
class PipelineTraceTabBody extends StatefulWidget {
  const PipelineTraceTabBody({super.key, required this.viewModel});

  final PipelineTraceViewModel viewModel;

  @override
  State<PipelineTraceTabBody> createState() => _PipelineTraceTabBodyState();
}

class _PipelineTraceTabBodyState extends State<PipelineTraceTabBody> {
  /// 목록 본문 펼침 목표 높이. 공간이 부족하면 그래프 min을 남기고 줄어든다.
  static const double _listBodyHeightTarget = 260;
  static const double _graphMinHeight = 160;
  static const double _headerHeight = 32;

  /// `_TraceListSection` 테두리(상·하 1px). 안쪽 헤더 높이와 맞춰 overflow를 막는다.
  static const double _sectionBorderWidth = 1;
  static const double _sectionGap = 6;
  static const Color _panelBorder = Color(0xFF3E424A);

  bool _listPanelVisible = true;
  bool _listOnTop = false;
  _PipelinePane? _draggingPane;

  PipelineTraceViewModel get viewModel => widget.viewModel;

  void _toggleListPanel() {
    setState(() {
      _listPanelVisible = !_listPanelVisible;
    });
  }

  void _didDropPane(_PipelinePane target, _PipelinePane dragged) {
    if (target == dragged) {
      return;
    }
    setState(() {
      _listOnTop = !_listOnTop;
    });
  }

  void _didStartPaneDrag(_PipelinePane pane) {
    setState(() {
      _draggingPane = pane;
    });
  }

  void _didEndPaneDrag() {
    if (_draggingPane == null) {
      return;
    }
    setState(() {
      _draggingPane = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.SURFACE_RAISED,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PipelineStageChips(viewModel: viewModel),
          if (viewModel.hasError)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: InfoBar(
                title: const Text('파이프라인 조회 실패'),
                content: Text(viewModel.errorMessage),
                severity: InfoBarSeverity.error,
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: viewModel.isLoading && viewModel.traces.isEmpty
                ? const Center(child: ProgressRing())
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final sectionChrome =
                          _headerHeight + _sectionBorderWidth * 2;
                      final listBodyHeight = !_listPanelVisible
                          ? 0.0
                          : math.min(
                              _listBodyHeightTarget,
                              math.max(
                                0.0,
                                constraints.maxHeight -
                                    _sectionGap -
                                    sectionChrome -
                                    _graphMinHeight,
                              ),
                            );
                      final graph = Expanded(
                        child: _PaneDropTarget(
                          pane: _PipelinePane.graph,
                          onAccept: _didDropPane,
                          child: Opacity(
                            opacity: _draggingPane == _PipelinePane.graph
                                ? 0.35
                                : 1,
                            child: _GraphPanel(
                              viewModel: viewModel,
                              onDragStarted: () =>
                                  _didStartPaneDrag(_PipelinePane.graph),
                              onDragEnded: _didEndPaneDrag,
                            ),
                          ),
                        ),
                      );
                      final gap = const SizedBox(height: _sectionGap);
                      final list = SizedBox(
                        height: sectionChrome + listBodyHeight,
                        child: _PaneDropTarget(
                          pane: _PipelinePane.list,
                          onAccept: _didDropPane,
                          child: Opacity(
                            opacity: _draggingPane == _PipelinePane.list
                                ? 0.35
                                : 1,
                            child: _TraceListSection(
                              viewModel: viewModel,
                              expanded: _listPanelVisible,
                              onToggle: _toggleListPanel,
                              onDragStarted: () =>
                                  _didStartPaneDrag(_PipelinePane.list),
                              onDragEnded: _didEndPaneDrag,
                            ),
                          ),
                        ),
                      );
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: _listOnTop
                            ? [list, gap, graph]
                            : [graph, gap, list],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _PaneDropTarget extends StatelessWidget {
  const _PaneDropTarget({
    required this.pane,
    required this.onAccept,
    required this.child,
  });

  final _PipelinePane pane;
  final void Function(_PipelinePane target, _PipelinePane dragged) onAccept;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DragTarget<_PipelinePane>(
      onWillAcceptWithDetails: (details) => details.data != pane,
      onAcceptWithDetails: (details) => onAccept(pane, details.data),
      builder: (context, candidate, rejected) {
        final isActive = candidate.isNotEmpty;
        return DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            border: isActive
                ? Border.all(color: AppTheme.ACCENT_STEEL, width: 1.5)
                : null,
          ),
          child: child,
        );
      },
    );
  }
}

class _PaneDragHandle extends StatelessWidget {
  const _PaneDragHandle({
    required this.pane,
    required this.label,
    required this.feedbackSize,
    required this.onDragStarted,
    required this.onDragEnded,
  });

  final _PipelinePane pane;
  final String label;
  final Size feedbackSize;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnded;

  @override
  Widget build(BuildContext context) {
    final handle = Icon(
      FluentIcons.gripper_dots_vertical,
      size: 14,
      color: AppTheme.STATUS_OFF,
    );
    return Draggable<_PipelinePane>(
      data: pane,
      feedback: _PanelDragGhost(
        label: label,
        size: feedbackSize,
      ),
      childWhenDragging: handle,
      onDragStarted: onDragStarted,
      onDragEnd: (_) => onDragEnded(),
      onDraggableCanceled: (velocity, offset) => onDragEnded(),
      child: MouseRegion(
        cursor: SystemMouseCursors.grab,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
          child: handle,
        ),
      ),
    );
  }
}

/// 드래그 중 따라다니는 패널 크기 고스트(실위젯 복제 없음).
class _PanelDragGhost extends StatelessWidget {
  const _PanelDragGhost({required this.label, required this.size});

  final String label;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final width = size.width.isFinite && size.width > 0 ? size.width : 280.0;
    final height = size.height.isFinite && size.height > 0 ? size.height : 120.0;
    return Opacity(
      opacity: 0.92,
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppTheme.SURFACE_RAISED,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: AppTheme.ACCENT_STEEL,
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: _PipelineTraceTabBodyState._headerHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      const Icon(
                        FluentIcons.gripper_dots_vertical,
                        size: 14,
                        color: AppTheme.ACCENT_STEEL,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppTheme.INK,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ColoredBox(
                  color: AppTheme.SURFACE_RAISED.withValues(alpha: 0.55),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GraphPanel extends StatelessWidget {
  const _GraphPanel({
    required this.viewModel,
    required this.onDragStarted,
    required this.onDragEnded,
  });

  final PipelineTraceViewModel viewModel;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final feedbackSize = Size(
          constraints.maxWidth,
          constraints.maxHeight,
        );
        return Container(
          decoration: BoxDecoration(
            border: Border.all(color: _PipelineTraceTabBodyState._panelBorder),
            borderRadius: BorderRadius.circular(4),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: _PipelineTraceTabBodyState._headerHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      _PaneDragHandle(
                        pane: _PipelinePane.graph,
                        label: '파이프라인',
                        feedbackSize: feedbackSize,
                        onDragStarted: onDragStarted,
                        onDragEnded: onDragEnded,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        '파이프라인',
                        style: TextStyle(
                          color: AppTheme.INK,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                  child: PipelineTraceGraphView(viewModel: viewModel),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// 수집 이력 헤더+목록을 한 테두리로 묶고, 헤더 탭으로 목록만 접는다.
class _TraceListSection extends StatelessWidget {
  const _TraceListSection({
    required this.viewModel,
    required this.expanded,
    required this.onToggle,
    required this.onDragStarted,
    required this.onDragEnded,
  });

  final PipelineTraceViewModel viewModel;
  final bool expanded;
  final VoidCallback onToggle;
  final VoidCallback onDragStarted;
  final VoidCallback onDragEnded;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final feedbackSize = Size(
          constraints.maxWidth,
          constraints.maxHeight,
        );
        return Container(
          decoration: BoxDecoration(
            color: AppTheme.SURFACE_RAISED,
            border: Border.all(color: _PipelineTraceTabBodyState._panelBorder),
            borderRadius: BorderRadius.circular(4),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: _PipelineTraceTabBodyState._headerHeight,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Row(
                    children: [
                      _PaneDragHandle(
                        pane: _PipelinePane.list,
                        label: '수집 이력',
                        feedbackSize: feedbackSize,
                        onDragStarted: onDragStarted,
                        onDragEnded: onDragEnded,
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: onToggle,
                          behavior: HitTestBehavior.opaque,
                          child: Row(
                            children: [
                              Icon(
                                expanded
                                    ? FluentIcons.chevron_down
                                    : FluentIcons.chevron_up,
                                size: 12,
                                color: AppTheme.STATUS_OFF,
                              ),
                              const SizedBox(width: 8),
                              const Expanded(
                                child: Text(
                                  '수집 이력',
                                  style: TextStyle(
                                    color: AppTheme.INK,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                expanded ? '접기' : '펼치기',
                                style: const TextStyle(
                                  color: AppTheme.STATUS_OFF,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 4),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (expanded)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _TraceListHeader(viewModel: viewModel),
                        const SizedBox(height: 6),
                        Expanded(
                          child: PipelineTraceList(viewModel: viewModel),
                        ),
                        if (viewModel.doesShowQueueBottleneck)
                          Flexible(
                            child: SingleChildScrollView(
                              child: _QueueBottleneckPanel(
                                viewModel: viewModel,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Trace.run 집계 큐 병목. GetQueue를 치지 않는다.
class _QueueBottleneckPanel extends StatelessWidget {
  const _QueueBottleneckPanel({required this.viewModel});

  final PipelineTraceViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final bottlenecks = viewModel.queueBottlenecks;
    final sameQueue = viewModel.sameQueueTraces;
    final selectedRunId = viewModel.selectedRunId;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            '큐 병목 (Trace.run)',
            style: TextStyle(
              color: AppTheme.INK,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          for (final item in bottlenecks)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                '${toolRunQueueDisplayName(item.queue)} · '
                '진행 ${item.running} · 대기 ${item.waiting}',
                style: const TextStyle(color: AppTheme.INK, fontSize: 12),
              ),
            ),
          if (sameQueue.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              '같은 큐 · ${toolRunQueueDisplayName(sameQueue.first.run!.queue)}',
              style: const TextStyle(color: AppTheme.STATUS_OFF, fontSize: 11),
            ),
            SizedBox(
              height: 96,
              child: ListView.builder(
                itemCount: sameQueue.length,
                itemBuilder: (context, index) {
                  final trace = sameQueue[index];
                  final run = trace.run!;
                  final isMine =
                      selectedRunId.isNotEmpty && run.runId == selectedRunId;
                  final name = trace.fileName.isEmpty
                      ? '#${trace.traceId}'
                      : trace.fileName;
                  return Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      [
                        isMine ? '●' : '○',
                        name,
                        'run ${run.runId}',
                        run.status.name,
                        if (run.queueWaitLabel.isNotEmpty) run.queueWaitLabel,
                      ].join(' · '),
                      style: TextStyle(
                        color: isMine ? AppTheme.ACCENT_STEEL : AppTheme.INK,
                        fontSize: 12,
                        fontWeight: isMine ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TraceListHeader extends StatelessWidget {
  const _TraceListHeader({required this.viewModel});

  final PipelineTraceViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final filterKey = _statusFilterKey(viewModel.statusFilter);
    return Row(
      children: [
        const SizedBox(width: 8),
        Text(
          '최근 ${PipelineTraceViewModel.recentPageSize}',
          style: const TextStyle(color: AppTheme.STATUS_OFF, fontSize: 11),
        ),
        const Spacer(),
        ComboBox<String>(
          value: filterKey,
          items: const [
            ComboBoxItem(value: 'all', child: Text('전체')),
            ComboBoxItem(value: 'running', child: Text('진행')),
            ComboBoxItem(value: 'done', child: Text('완료')),
            ComboBoxItem(value: 'failed', child: Text('실패')),
          ],
          onChanged: (value) {
            if (value == null) {
              return;
            }
            viewModel.didSelectStatusFilter(_statusFilterOf(value));
          },
        ),
      ],
    );
  }
}

String _statusFilterKey(UploadTraceStatus? status) {
  switch (status) {
    case UploadTraceStatus.running:
      return 'running';
    case UploadTraceStatus.done:
      return 'done';
    case UploadTraceStatus.failed:
      return 'failed';
    case null:
      return 'all';
  }
}

UploadTraceStatus? _statusFilterOf(String key) {
  switch (key) {
    case 'running':
      return UploadTraceStatus.running;
    case 'done':
      return UploadTraceStatus.done;
    case 'failed':
      return UploadTraceStatus.failed;
    default:
      return null;
  }
}
