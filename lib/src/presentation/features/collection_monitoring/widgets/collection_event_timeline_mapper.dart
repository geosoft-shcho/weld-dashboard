import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:neon_timeline_flutter/timeline_v16.dart' hide TimelineViewKind;

import '../../../../domain/entities/collection_board_query.dart';
import '../../../../domain/entities/collection_event.dart';
import '../../../../domain/entities/collection_resource_depth.dart';
import '../../../../domain/entities/collection_timeline_resource.dart';
import '../../../../domain/entities/connection_status.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../../../core/themes/app_theme.dart' show AppTheme;

class CollectionEventPlannerAdapter
    extends NeonPlannerEntryAdapter<CollectionEvent> {
  const CollectionEventPlannerAdapter();

  @override
  Object idOf(CollectionEvent entry) => entry.eventId;

  @override
  DateTime startOf(CollectionEvent entry) => entry.eventAt;

  @override
  DateTime endOf(CollectionEvent entry) {
    if (entry.isPoint) {
      return entry.eventAt.add(const Duration(minutes: 1));
    }
    final endedAt = entry.endedAt;
    if (!endedAt.isAfter(entry.eventAt)) {
      return entry.eventAt.add(const Duration(seconds: 1));
    }
    return endedAt;
  }

  @override
  NeonPlannerEntryPresentation presentationOf(CollectionEvent entry) {
    final baseTitle = entry.isPoint
        ? _pointTitle(entry)
        : '${entry.connectionStatus.label} · ${entry.windowLabel}';
    final title = entry.isEstimated ? '추정 · $baseTitle' : baseTitle;
    return NeonPlannerEntryPresentation(
      title: title,
      subtitle: entry.equipmentName,
      metadata:
          '수신 ${DashboardFormatters.count(entry.receivedCount)} · 유실 ${DashboardFormatters.percent(entry.lossRatePercent)}',
      semanticLabel: _semanticLabel(entry),
      icon: entry.isPoint ? Icons.diamond : Icons.sensors,
      kind: NeonPlannerEntryKind.standard,
      accentColor: CollectionEventTimelineMapper.colorOf(entry),
    );
  }

  static String _pointTitle(CollectionEvent entry) {
    final windowLabel = entry.windowLabel.trim();
    if (windowLabel.isEmpty || windowLabel == entry.equipmentName) {
      return '◆';
    }
    return '◆ $windowLabel';
  }

  static String _semanticLabel(CollectionEvent entry) {
    final windowLabel = entry.windowLabel.trim();
    final doesRepeatName =
        windowLabel.isEmpty || windowLabel == entry.equipmentName;
    if (entry.isPoint) {
      return doesRepeatName
          ? '${entry.equipmentName} 점'
          : '${entry.equipmentName} 점 $windowLabel';
    }
    if (doesRepeatName) {
      return '${entry.equipmentName} ${entry.connectionStatus.label}';
    }
    return '${entry.equipmentName} ${entry.connectionStatus.label} $windowLabel';
  }
}

class CollectionEventTimelineMapper {
  static const CollectionEventPlannerAdapter PLANNER_ADAPTER =
      CollectionEventPlannerAdapter();

  static const double HOUR_PX = 48;

  /// neon `ResourceTimelineView` 기본값과 동일. 행높이 계산에 쓴다.
  static const double minimumEntryHeight = 28;
  static const double entryGap = 4;
  static const double minimumRowHeight = 64;

  /// 리소스별 구간 겹침 레인 수 최댓값. 맞닿는 `[start, end)`는 겹침이 아니다.
  static int maxOverlapLanes({
    required List<CollectionEvent> events,
    required String Function(CollectionEvent event) resourceIdOf,
  }) {
    if (events.isEmpty) {
      return 1;
    }
    final byResource = <String, List<CollectionEvent>>{};
    for (final event in events) {
      byResource.putIfAbsent(resourceIdOf(event), () => []).add(event);
    }
    var maxLanes = 1;
    for (final group in byResource.values) {
      final lanes = _laneCountFor(group);
      if (lanes > maxLanes) {
        maxLanes = lanes;
      }
    }
    return maxLanes;
  }

  /// neon assert(`rowHeight >= 64`, `minEntry + gap <= rowHeight`)에 맞춤.
  static double rowHeightFor(int maxLanes) {
    final lanes = maxLanes < 1 ? 1 : maxLanes;
    return math.max(
      minimumRowHeight,
      lanes * (minimumEntryHeight + entryGap),
    );
  }

  static int _laneCountFor(List<CollectionEvent> events) {
    final ordered = [...events]
      ..sort((left, right) {
        final byStart = left.eventAt.compareTo(right.eventAt);
        if (byStart != 0) {
          return byStart;
        }
        return left.eventId.compareTo(right.eventId);
      });
    final laneEnds = <DateTime>[];
    for (final event in ordered) {
      final start = event.eventAt;
      final end = event.isPoint
          ? start.add(const Duration(minutes: 1))
          : (event.endedAt.isAfter(start)
                ? event.endedAt
                : start.add(const Duration(seconds: 1)));
      var lane = -1;
      for (var index = 0; index < laneEnds.length; index++) {
        if (!laneEnds[index].isAfter(start)) {
          lane = index;
          break;
        }
      }
      if (lane < 0) {
        laneEnds.add(end);
      } else {
        laneEnds[lane] = end;
      }
    }
    return laneEnds.isEmpty ? 1 : laneEnds.length;
  }

  /// API summary.asset_count / asset 유무로만 정한 수집·기록 없음 색.
  /// estimated 막대는 액센트만 다르게 둔다(점선 패턴 미지원).
  static Color colorOf(CollectionEvent event) {
    if (event.isEstimated) {
      return AppTheme.ACCENT_STEEL.withValues(alpha: 0.72);
    }
    switch (event.connectionStatus) {
      case ConnectionStatus.connected:
        return AppTheme.STATUS_OK;
      case ConnectionStatus.disconnected:
      case ConnectionStatus.error:
        // 기록 없음: 어두운 캔버스에서 회색보다 잘 보이게.
        return AppTheme.STATUS_WARN;
    }
  }

  static TimelineStatus statusOf(CollectionEvent event) {
    if (event.connectionStatus == ConnectionStatus.connected) {
      return TimelineStatus.active;
    }
    return TimelineStatus.disabled;
  }

  static TimelineEntry<CollectionEvent> entryOf(
    CollectionEvent event, {
    required String resourceId,
  }) {
    // 점(길이 0)도 레이아웃용으로 1분 폭을 쓰되, 표시는 ◆로 구분한다.
    final duration = event.isPoint
        ? const Duration(minutes: 1)
        : Duration(seconds: event.durationSec < 1 ? 1 : event.durationSec);
    return TimelineEntry<CollectionEvent>(
      id: event.eventId,
      value: event,
      start: event.eventAt,
      duration: duration,
      status: statusOf(event),
      color: colorOf(event),
      semanticLabel: CollectionEventPlannerAdapter._semanticLabel(event),
      draggable: false,
      resourceIds: {resourceId},
    );
  }

  static TimelineResource resourceOf(CollectionTimelineResource resource) {
    return TimelineResource(
      id: resource.resourceId,
      label: resource.label,
      subtitle: resource.subtitle,
    );
  }

  static double columnWidthOf(CollectionResourceDepth depth) {
    return depth == CollectionResourceDepth.equipment ? 176 : 220;
  }

  static double pixelsPerMinute(double zoomHours) {
    final hours = zoomHours <= 0 ? 24.0 : zoomHours;
    return (HOUR_PX * (24 / hours)) / 60;
  }

  /// Fits the time canvas to [canvasBudget] when wider than zoom density.
  ///
  /// `max(zoomPpm, fitPpm)`: stretch to remove empty viewport space; keep
  /// zoom-in scroll when zoom density already exceeds the budget.
  static double pixelsPerMinuteForViewport({
    required double zoomHours,
    required double canvasBudget,
    required int startHour,
    required int endHour,
  }) {
    final zoomPpm = pixelsPerMinute(zoomHours);
    if (!canvasBudget.isFinite || canvasBudget <= 0) {
      return zoomPpm;
    }
    final rangeMinutes = _rangeMinutes(startHour: startHour, endHour: endHour);
    final fitPpm = canvasBudget / rangeMinutes;
    return zoomPpm >= fitPpm ? zoomPpm : fitPpm;
  }

  static int rangeMinutesOf({required int startHour, required int endHour}) {
    return _rangeMinutes(startHour: startHour, endHour: endHour);
  }

  static int _rangeMinutes({required int startHour, required int endHour}) {
    final span = (endHour - startHour) * 60;
    return span < 1 ? 1 : span;
  }

  static int startHourOf(CollectionBoardQuery query) {
    return (query.startMinutes ~/ 60).clamp(0, 23);
  }

  static int endHourOf(CollectionBoardQuery query) {
    final start = startHourOf(query);
    final end = ((query.endMinutes + 59) ~/ 60).clamp(start + 1, 24);
    return end;
  }
}
