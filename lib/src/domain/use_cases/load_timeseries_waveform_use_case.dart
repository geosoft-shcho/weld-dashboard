import '../entities/timeseries_waveform_load.dart';
import '../entities/waveform_point.dart';
import '../entities/waveform_series_bundle.dart';
import '../timeseries_csv_parser.dart';
import 'get_job_timeline_use_case.dart';

class LoadTimeseriesWaveformUseCase {
  LoadTimeseriesWaveformUseCase(this._getJobTimelineUseCase);

  final GetJobTimelineUseCase _getJobTimelineUseCase;

  static const emptySeries = WaveformSeriesBundle(
    masterProfileId: '',
    master: [],
    beginner: [],
    robot: [],
  );

  Future<TimeseriesWaveformLoad> execute({
    required String contentUrl,
    List<String> channelNames = const [],
    String sourceStartNs = '',
    String sourceEndNs = '',
  }) async {
    if (contentUrl.isEmpty) {
      return TimeseriesWaveformLoad.empty;
    }
    final body = await _getJobTimelineUseCase.readContent(url: contentUrl);
    final parsed = TimeseriesCsvParser.parse(body, channelNames: channelNames);
    final points = _sliceForSource(
      points: parsed.points,
      sourceStartNs: sourceStartNs,
      sourceEndNs: sourceEndNs,
    );
    final series = points.isEmpty
        ? emptySeries
        : WaveformSeriesBundle(
            masterProfileId: '',
            master: const [],
            beginner: const [],
            robot: points,
          );
    return TimeseriesWaveformLoad(
      series: series,
      bodyLength: body.length,
      lineCount: parsed.lineCount,
      headers: parsed.headers,
      pointCount: points.length,
      rawPointCount: parsed.rawPointCount,
      matchedTimeHeader: parsed.matchedTimeHeader,
      matchedCurrentHeader: parsed.matchedCurrentHeader,
      matchedVoltageHeader: parsed.matchedVoltageHeader,
      matchedSpeedHeader: parsed.matchedSpeedHeader,
      matchedRpmHeader: parsed.matchedRpmHeader,
    );
  }

  /// Asset CSV `t_ns`는 파일 첫 샘플=0. 클립 소스 구간만 남기고
  /// 차트 X·재생 커서(클립 상대 ms)와 같은 0 기준으로 옮긴다.
  List<WaveformPoint> _sliceForSource({
    required List<WaveformPoint> points,
    required String sourceStartNs,
    required String sourceEndNs,
  }) {
    if (points.isEmpty) {
      return points;
    }
    final startNs = int.tryParse(sourceStartNs.trim());
    final endNs = int.tryParse(sourceEndNs.trim());
    if (startNs == null || endNs == null || endNs <= startNs) {
      return points;
    }
    final startMs = (startNs / 1e6).round();
    final endMs = (endNs / 1e6).round();
    return [
      for (final point in points)
        if (point.timeMs >= startMs && point.timeMs < endMs)
          WaveformPoint(
            timeMs: point.timeMs - startMs,
            currentA: point.currentA,
            voltageV: point.voltageV,
            speedValue: point.speedValue,
            rotationSpeedRpm: point.rotationSpeedRpm,
          ),
    ];
  }
}
