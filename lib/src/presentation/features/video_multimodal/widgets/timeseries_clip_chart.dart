import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart' hide Tooltip;
import 'package:flutter/material.dart' show Icons, Transform, Tooltip;

import '../../../../domain/entities/waveform_point.dart';
import '../../../../domain/entities/waveform_series_bundle.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/widgets/waveform_channel_charts.dart';
import '../comment_board_marks.dart';
import '../timeline_playhead_clock.dart';
import 'multimodal_studio_palette.dart';

/// 타임라인 클립 자리에 넣는 시계열 차트.
class TimeseriesClipChart extends StatelessWidget {
  const TimeseriesClipChart({
    super.key,
    required this.series,
    required this.isLoading,
    required this.errorMessage,
    required this.durationMs,
    this.selectedTimeMs,
    this.selectedTimeLabel = '',
    this.onTimeTapMs,
    this.commentMarks = const [],
    this.onCommentMarkTap,
    this.onCommentAtChart,
  });

  final WaveformSeriesBundle series;
  final bool isLoading;
  final String errorMessage;
  final int durationMs;
  final int? selectedTimeMs;
  final String selectedTimeLabel;
  final WaveformTimeTapHandler? onTimeTapMs;
  final List<TimeseriesCommentChartMark> commentMarks;
  final void Function(TimeseriesCommentChartMark mark)? onCommentMarkTap;
  final WaveformChartCommentHandler? onCommentAtChart;

  @override
  Widget build(BuildContext context) {
    final selected = selectedTimeMs;
    final commentTimesByChannel =
        timeseriesCommentMarkTimesByChannel(commentMarks);
    return ColoredBox(
      color: MultimodalStudioPalette.SAND_0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (isLoading) const ProgressBar(),
          if (errorMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(6),
              child: Text(
                errorMessage,
                style: const TextStyle(
                  color: MultimodalStudioPalette.PERSIMMON_300,
                  fontSize: 11,
                ),
              ),
            ),
          if (!isLoading &&
              errorMessage.isEmpty &&
              !series.doesHaveAnySeries)
            const Padding(
              padding: EdgeInsets.all(6),
              child: Text(
                '파형 데이터 없음',
                style: TextStyle(
                  color: MultimodalStudioPalette.SAND_600,
                  fontSize: 11,
                ),
              ),
            ),
          if (selected != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(6, 4, 6, 0),
              child: Text(
                _readoutLabel(
                  series.robot,
                  selected,
                  timeLabel: selectedTimeLabel.isNotEmpty
                      ? selectedTimeLabel
                      : formatPlayheadClock(selected / 1000.0),
                ),
                style: const TextStyle(
                  color: MultimodalStudioPalette.SAND_700,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          if (commentMarks.isNotEmpty && durationMs > 0)
            SizedBox(
              height: 18,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (final mark in commentMarks)
                        Positioned(
                          left: (mark.timeMs / durationMs) * width - 6,
                          top: 0,
                          width: 12,
                          height: 18,
                          child: Tooltip(
                            message: mark.tooltipText.isEmpty
                                ? '코멘트'
                                : mark.tooltipText,
                            waitDuration: const Duration(milliseconds: 400),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: onCommentMarkTap == null
                                  ? null
                                  : () => onCommentMarkTap!(mark),
                              child: Center(
                                child: Transform.rotate(
                                  angle: math.pi / 4,
                                  child: Icon(
                                    Icons.square,
                                    size: 8,
                                    color: _channelMarkColor(mark.chartChannel),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(0, 4, 0, 4),
              child: WaveformChannelCharts(
                series: series,
                links: const [],
                showMaster: false,
                showBeginner: false,
                showRobot: true,
                selectedTimeMs: selectedTimeMs,
                selectedTimeLabel: selectedTimeLabel,
                onTimeTapMs: onTimeTapMs,
                doesStartAtZero: true,
                showAxisTitles: false,
                axisMaxXMs: durationMs,
                commentMarkTimeMsByChannel: commentTimesByChannel,
                onCommentAtChart: onCommentAtChart,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Color _channelMarkColor(String channel) {
    switch (channel) {
      case '전류':
        return AppTheme.CHART_MASTER;
      case '전압':
        return AppTheme.STATUS_WARN;
      case '속도':
        return AppTheme.STATUS_OK;
      case '회전 속도':
        return AppTheme.CHART_ROBOT;
      default:
        return MultimodalStudioPalette.COMMENT_MARK;
    }
  }

  static String _readoutLabel(
    List<WaveformPoint> points,
    int timeMs, {
    required String timeLabel,
  }) {
    final point = _nearestPoint(points, timeMs);
    return '$timeLabel'
        ' | I=${_formatValue(point?.currentA)} A'
        ' | V=${_formatValue(point?.voltageV)} V'
        ' | v=${_formatValue(point?.speedValue)} m/min'
        ' | rpm=${_formatValue(point?.rotationSpeedRpm)}';
  }

  static WaveformPoint? _nearestPoint(List<WaveformPoint> points, int timeMs) {
    if (points.isEmpty) {
      return null;
    }
    WaveformPoint? best;
    var bestDelta = 1 << 30;
    for (final point in points) {
      final delta = (point.timeMs - timeMs).abs();
      if (delta < bestDelta) {
        bestDelta = delta;
        best = point;
      }
    }
    return best;
  }

  static String _formatValue(double? value) {
    if (value == null) {
      return '-';
    }
    return value.toStringAsFixed(1);
  }
}
