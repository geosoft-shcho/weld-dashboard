import 'package:flutter/material.dart';
import 'package:neon_timeline_flutter/timeline_v16.dart' hide TimelineViewKind;

import '../../../../domain/entities/collection_board.dart';
import '../../../../domain/entities/collection_event.dart';
import '../../../../domain/entities/collection_resource_depth.dart';
import '../../../../domain/entities/collection_timeline_resource.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../../../core/themes/app_theme.dart' show AppTheme;
import '../collection_monitoring_view_model.dart';
import 'collection_event_timeline_mapper.dart';
import 'neon_timeline_material_scope.dart';

class CollectionTimelineBoardView extends StatefulWidget {
  const CollectionTimelineBoardView({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final CollectionMonitoringViewModel viewModel;
  final CollectionBoard board;

  @override
  State<CollectionTimelineBoardView> createState() =>
      _CollectionTimelineBoardViewState();
}

class _CollectionTimelineBoardViewState
    extends State<CollectionTimelineBoardView> {
  static const double _timeHeaderHeight = 48;

  /// neon 가로 Scrollbar thumb 띠. sticky·보드 하단에 같이 비워 가림을 막는다.
  static const double _horizontalScrollbarGutter = 14;

  /// neon_timeline `resourceColumnWidth` 하한(≥120). 화면에는 클립으로 숨긴다.
  static const double _packageResourceColumnWidth = 120;

  late final TimelineController<CollectionEvent> _controller;
  late final ScrollController _horizontalController;
  late final ScrollController _verticalController;
  late final ScrollController _stickyVerticalController;
  bool _isSyncingVertical = false;

  @override
  void initState() {
    super.initState();
    _controller = TimelineController<CollectionEvent>();
    _horizontalController = ScrollController()..addListener(_didScroll);
    _verticalController = ScrollController()
      ..addListener(_syncStickyFromTimeline);
    _stickyVerticalController = ScrollController()
      ..addListener(_syncTimelineFromSticky);
    _syncSelection();
  }

  @override
  void didUpdateWidget(CollectionTimelineBoardView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.board.timeline.selectedEventId !=
        widget.board.timeline.selectedEventId) {
      _syncSelection();
    }
  }

  @override
  void dispose() {
    _horizontalController.removeListener(_didScroll);
    _verticalController.removeListener(_syncStickyFromTimeline);
    _stickyVerticalController.removeListener(_syncTimelineFromSticky);
    _horizontalController.dispose();
    _verticalController.dispose();
    _stickyVerticalController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _didScroll() => setState(() {});

  void _syncStickyFromTimeline() {
    _jumpVertical(
      source: _verticalController,
      target: _stickyVerticalController,
    );
  }

  void _syncTimelineFromSticky() {
    _jumpVertical(
      source: _stickyVerticalController,
      target: _verticalController,
    );
  }

  void _jumpVertical({
    required ScrollController source,
    required ScrollController target,
  }) {
    if (_isSyncingVertical || !source.hasClients || !target.hasClients) {
      return;
    }
    if (target.offset == source.offset) {
      return;
    }
    _isSyncingVertical = true;
    target.jumpTo(source.offset);
    _isSyncingVertical = false;
  }

  void _syncSelection() {
    final selectedEventId = widget.board.timeline.selectedEventId;
    if (selectedEventId.isEmpty) {
      _controller.clearSelection();
      return;
    }
    _controller.selectOnly(selectedEventId);
  }

  /// 선택 일자 축에 벽시계 시각을 올려 «지금» 선을 그린다.
  DateTime _nowOnSelectedDate(DateTime selectedDate) {
    final now = DateTime.now();
    return DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
      now.hour,
      now.minute,
      now.second,
    );
  }

  double? _nowLineLeft({
    required int startHour,
    required int endHour,
    required double pixelsPerMinute,
    required double viewportWidth,
  }) {
    final now = DateTime.now();
    final nowMinutes = now.hour * 60 + now.minute;
    final rangeStart = startHour * 60;
    final rangeEnd = endHour * 60;
    if (nowMinutes < rangeStart || nowMinutes >= rangeEnd) {
      return null;
    }
    final scroll = _horizontalController.hasClients
        ? _horizontalController.offset
        : 0.0;
    // 패키지 리소스 열은 왼쪽으로 밀어 클립했으므로 캔버스 원점은 viewport 0.
    final left = (nowMinutes - rangeStart) * pixelsPerMinute - scroll;
    if (left < -1 || left > viewportWidth) {
      return null;
    }
    return left;
  }

  @override
  Widget build(BuildContext context) {
    final timeline = widget.board.timeline;
    final query = widget.board.query;
    if (query.doesHaveInvalidTimeRange) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text('시간 범위를 확인하세요'),
      );
    }
    if (timeline.resources.isEmpty) {
      return _EmptyBoardBody(
        viewModel: widget.viewModel,
        depth: timeline.depth,
        eventCount: timeline.eventCount,
      );
    }
    final resources = [
      for (final row in timeline.resources)
        CollectionEventTimelineMapper.resourceOf(row),
    ];
    final entries = [
      for (final event in timeline.events)
        CollectionEventTimelineMapper.entryOf(
          event,
          resourceId: timeline.resourceIdOf(event),
        ),
    ];
    final maxLanes = CollectionEventTimelineMapper.maxOverlapLanes(
      events: timeline.events,
      resourceIdOf: timeline.resourceIdOf,
    );
    final rowHeight = CollectionEventTimelineMapper.rowHeightFor(maxLanes);
    final stickyColumnWidth = CollectionEventTimelineMapper.columnWidthOf(
      timeline.depth,
    );
    final startHour = CollectionEventTimelineMapper.startHourOf(query);
    final endHour = CollectionEventTimelineMapper.endHourOf(query);
    final nowOnDate = _nowOnSelectedDate(query.selectedDate);
    return NeonTimelineMaterialScope(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: stickyColumnWidth,
            child: _StickyResourceColumn(
              label: timeline.resourceHeaderLabel,
              timeHeaderHeight: _timeHeaderHeight,
              rowHeight: rowHeight,
              horizontalScrollbarGutter: _horizontalScrollbarGutter,
              verticalController: _stickyVerticalController,
              resources: resources,
              headerBuilder: _buildResourceHeader,
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final viewWidth = constraints.maxWidth.isFinite
                    ? constraints.maxWidth
                    : 0.0;
                final viewHeight = constraints.maxHeight.isFinite
                    ? constraints.maxHeight
                    : 0.0;
                final boardHeight =
                    (viewHeight - _horizontalScrollbarGutter).clamp(
                      0.0,
                      double.infinity,
                    );
                final pixelsPerMinute =
                    CollectionEventTimelineMapper.pixelsPerMinuteForViewport(
                      zoomHours: query.zoomHours,
                      canvasBudget: viewWidth,
                      startHour: startHour,
                      endHour: endHour,
                    );
                final nowLeft = viewWidth > 0
                    ? _nowLineLeft(
                        startHour: startHour,
                        endHour: endHour,
                        pixelsPerMinute: pixelsPerMinute,
                        viewportWidth: viewWidth,
                      )
                    : null;
                final board = ResourceTimelineView<CollectionEvent>(
                  resources: resources,
                  entries: entries,
                  selectedDate: query.selectedDate,
                  now: nowOnDate,
                  timelineController: _controller,
                  horizontalController: _horizontalController,
                  verticalController: _verticalController,
                  dataRevision: Object.hash(
                    query.snapshotAt,
                    query.zoomHours,
                    timeline.depth,
                    timeline.eventCount,
                    timeline.selectedEventId,
                    timeline.resources.length,
                    viewWidth.round(),
                    pixelsPerMinute,
                    rowHeight.round(),
                  ),
                  startHour: startHour,
                  endHour: endHour,
                  pixelsPerMinute: pixelsPerMinute,
                  rowHeight: rowHeight,
                  minimumEntryHeight:
                      CollectionEventTimelineMapper.minimumEntryHeight,
                  entryGap: CollectionEventTimelineMapper.entryGap,
                  resourceColumnWidth: _packageResourceColumnWidth,
                  timeHeaderHeight: _timeHeaderHeight,
                  showCapacityConflicts: false,
                  interactions: const TimelineInteractionConfig(
                    enableDragging: false,
                    enableResizing: false,
                    enableKeyboard: false,
                  ),
                  resourceHeaderLabel: '',
                  resourceHeaderBuilder: _buildEmptyResourceHeader,
                  onEntryTap: _handleEntryTap,
                  itemBuilder: _buildEntry,
                );
                // neon Scrollbar는 숨긴 리소스 열(120)까지 트랙에 넣어 00:00과 어긋난다.
                // 내부 바는 숨기고, 캔버스 폭 Stack 기준으로 호스트 스크롤바를 그린다.
                return Scrollbar(
                  controller: _horizontalController,
                  thumbVisibility: true,
                  child: ScrollbarTheme(
                    data: const ScrollbarThemeData(
                      thickness: WidgetStatePropertyAll(0),
                      thumbVisibility: WidgetStatePropertyAll(false),
                      trackVisibility: WidgetStatePropertyAll(false),
                    ),
                    child: Stack(
                      clipBehavior: Clip.hardEdge,
                      children: [
                        // 패키지 하한 120px 리소스 열은 왼쪽으로 밀어 보이지 않게 한다.
                        // 하단 gut터는 sticky와 맞춰 가로 스크롤바가 열에 가리지 않게 둔다.
                        Positioned(
                          left: -_packageResourceColumnWidth,
                          top: 0,
                          width: viewWidth + _packageResourceColumnWidth,
                          height: boardHeight,
                          child: board,
                        ),
                        if (nowLeft != null)
                          Positioned(
                            left: nowLeft - 6,
                            top: 0,
                            height: boardHeight,
                            width: 12,
                            child: const IgnorePointer(child: _NowMarker()),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyResourceHeader(
    BuildContext context,
    TimelineResource resource,
  ) {
    return const ColoredBox(
      color: AppTheme.SURFACE_RAISED,
      child: SizedBox.expand(),
    );
  }

  Widget _buildResourceHeader(BuildContext context, TimelineResource resource) {
    final row = _resourceById(resource.id.toString());
    if (row == null) {
      return const SizedBox.shrink();
    }
    final focusedId = widget.board.timeline.focusedEquipmentId;
    final isFocused = focusedId.isNotEmpty && row.selectionKey == focusedId;
    return GestureDetector(
      onTap: () => widget.viewModel.didTapTimelineNode(row.selectionKey),
      onDoubleTap: () => widget.viewModel.didTapTimelineNode(row.selectionKey),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: isFocused
              ? AppTheme.ACCENT_STEEL.withValues(alpha: 0.16)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Tooltip(
                message: resource.label,
                child: Text(
                  resource.label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                resource.subtitle ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  color: TimelineTheme.of(context).mutedTextColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  CollectionTimelineResource? _resourceById(String resourceId) {
    for (final resource in widget.board.timeline.resources) {
      if (resource.resourceId == resourceId) {
        return resource;
      }
    }
    return null;
  }

  void _handleEntryTap(
    BuildContext context,
    TimelineEntryDetails<CollectionEvent> details,
  ) {
    final event = details.entry.value;
    widget.viewModel.didSelectEvent(event.eventId, event.equipmentId);
  }

  /// 점 막대에 행 라벨(긴 공사명)을 다시 쓰지 않는다.
  String _pointBarLabel(CollectionEvent event) {
    final windowLabel = event.windowLabel.trim();
    if (windowLabel.isEmpty || windowLabel == event.equipmentName) {
      return '◆';
    }
    return '◆ $windowLabel';
  }

  Widget _buildEntry(
    BuildContext context,
    TimelineResourceEntryDetails<CollectionEvent> details,
  ) {
    final event = details.entryDetails.entry.value;
    final isSelected =
        details.entryDetails.entry.id == widget.board.timeline.selectedEventId;
    final color = details.entryDetails.entry.color ?? AppTheme.STATUS_OK;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.38),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: isSelected ? AppTheme.ACCENT_STEEL : color,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            event.isPoint
                ? _pointBarLabel(event)
                : '${event.connectionStatus.label} · ${event.windowLabel} · ${DashboardFormatters.durationLabel(event.durationSec)}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: AppTheme.INK),
          ),
        ),
      ),
    );
  }
}

class _StickyResourceColumn extends StatelessWidget {
  const _StickyResourceColumn({
    required this.label,
    required this.timeHeaderHeight,
    required this.rowHeight,
    required this.horizontalScrollbarGutter,
    required this.verticalController,
    required this.resources,
    required this.headerBuilder,
  });

  final String label;
  final double timeHeaderHeight;
  final double rowHeight;
  final double horizontalScrollbarGutter;
  final ScrollController verticalController;
  final List<TimelineResource> resources;
  final TimelineResourceHeaderBuilder headerBuilder;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppTheme.SURFACE_RAISED,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: timeHeaderHeight,
            child: DecoratedBox(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Color(0xFF3E424A)),
                  right: BorderSide(color: Color(0xFF3E424A)),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.INK,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: DecoratedBox(
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: Color(0xFF3E424A))),
              ),
              child: ListView.builder(
                controller: verticalController,
                itemExtent: rowHeight,
                itemCount: resources.length,
                itemBuilder: (context, index) {
                  return headerBuilder(context, resources[index]);
                },
              ),
            ),
          ),
          SizedBox(height: horizontalScrollbarGutter),
        ],
      ),
    );
  }
}

/// «지금» 세로선 + 상단 역삼각형(현재 시각 표시).
class _NowMarker extends StatelessWidget {
  const _NowMarker();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomPaint(
          size: const Size(12, 8),
          painter: const _NowCaretPainter(color: AppTheme.ACCENT_STEEL),
        ),
        Expanded(
          child: Center(
            child: Container(width: 2, color: AppTheme.ACCENT_STEEL),
          ),
        ),
      ],
    );
  }
}

class _NowCaretPainter extends CustomPainter {
  const _NowCaretPainter({required this.color});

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
  bool shouldRepaint(covariant _NowCaretPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _EmptyBoardBody extends StatelessWidget {
  const _EmptyBoardBody({
    required this.viewModel,
    required this.depth,
    required this.eventCount,
  });

  final CollectionMonitoringViewModel viewModel;
  final CollectionResourceDepth depth;
  final int eventCount;

  @override
  Widget build(BuildContext context) {
    final hint = viewModel.jobDayEmptyHint;
    if (hint == null) {
      return _EmptyMessage(
        title: _fallbackLabel(),
        subtitle: '조회 구간에 표시할 행이 없습니다.',
      );
    }
    if (!hint.doesLackDayOverlap) {
      return const _EmptyMessage(
        title: '이 작업에 첨부된 파일이 없습니다',
        subtitle: '조회 구간에 표시할 행이 없습니다.',
      );
    }
    final dateLabel = DashboardFormatters.date(hint.selectedDate);
    final countLabel = DashboardFormatters.count(hint.assetCount);
    return _EmptyMessage(
      title: '이 날짜에 기록된 파일이 없습니다',
      subtitle: '${hint.label} 파일 $countLabel개 · $dateLabel에는 기록 없음',
      footer: const Text(
        '파일 목록은 선택일 기준으로 서버가 걸러 줍니다.',
        style: TextStyle(fontSize: 12, color: AppTheme.STATUS_OFF),
      ),
      action: hint.canJumpToRecordDate
          ? TextButton(
              onPressed: viewModel.didTapJumpToJobRecordDate,
              child: const Text('기록이 있는 날 보기'),
            )
          : null,
    );
  }

  String _fallbackLabel() {
    switch (depth) {
      case CollectionResourceDepth.project:
        return '조건에 맞는 공사가 없습니다';
      case CollectionResourceDepth.line:
        return '조건에 맞는 라인이 없습니다';
      case CollectionResourceDepth.equipment:
        return eventCount == 0
            ? '이 날짜의 수집 이벤트가 없습니다'
            : '조건에 맞는 장비가 없습니다';
    }
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({
    required this.title,
    required this.subtitle,
    this.footer,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget? footer;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.STATUS_OFF,
                ),
              ),
              if (footer != null) ...[
                const SizedBox(height: 4),
                DefaultTextStyle.merge(
                  textAlign: TextAlign.center,
                  child: footer!,
                ),
              ],
              if (action != null) ...[
                const SizedBox(height: 12),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}
