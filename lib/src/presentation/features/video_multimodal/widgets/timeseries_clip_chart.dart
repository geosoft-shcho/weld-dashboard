import 'dart:math' as math;

import 'package:fluent_ui/fluent_ui.dart' hide Tooltip;
import 'package:flutter/material.dart' show Icons, Transform, Tooltip;

import '../../../../domain/entities/waveform_series_bundle.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/widgets/waveform_channel_charts.dart';
import '../comment_board_marks.dart';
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
}
