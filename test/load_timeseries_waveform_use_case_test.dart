import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/repositories/job_timeline_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_job_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_timeseries_waveform_use_case.dart';

void main() {
  test('empty contentUrl returns empty without reading', () async {
    final repository = _CsvRepository('');
    final useCase = LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(repository),
    );

    final load = await useCase.execute(contentUrl: '');

    expect(repository.readUrls, isEmpty);
    expect(load.series.robot, isEmpty);
  });

  test('t_ns points keep file-relative ms when source range is empty', () async {
    const body = '''
t_ns,frame,current_A,wire_speed_m_min,voltage_V,rpm
0,1,10.5,1.2,22.0,30
33333333,2,11.0,1.3,22.5,31
100000000,3,12.0,1.4,23.0,32
''';
    final repository = _CsvRepository(body);
    final useCase = LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(repository),
    );

    final load = await useCase.execute(
      contentUrl: 'https://host/api/files/timeseries.csv',
    );

    expect(load.matchedTimeHeader, 't_ns');
    expect(load.series.robot.map((point) => point.timeMs), [0, 33, 100]);
    expect(load.series.robot[1].currentA, 11.0);
  });

  test('source ns slices points and shifts timeMs to clip-relative', () async {
    const body = '''
t_ns,frame,current_A,wire_speed_m_min,voltage_V,rpm
0,1,10.0,1.0,20.0,10
50000000,2,20.0,2.0,21.0,20
100000000,3,30.0,3.0,22.0,30
150000000,4,40.0,4.0,23.0,40
200000000,5,50.0,5.0,24.0,50
''';
    final repository = _CsvRepository(body);
    final useCase = LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(repository),
    );

    // 50ms..150ms → keep 50,100 → relative 0,50
    final load = await useCase.execute(
      contentUrl: 'https://host/api/files/timeseries.csv',
      sourceStartNs: '50000000',
      sourceEndNs: '150000000',
    );

    expect(load.series.robot.map((point) => point.timeMs), [0, 50]);
    expect(load.series.robot.map((point) => point.currentA), [20.0, 30.0]);
    expect(load.pointCount, 2);
    expect(load.rawPointCount, 5);
  });
}

class _CsvRepository implements JobTimelineRepository {
  _CsvRepository(this.body);

  final String body;
  final List<String> readUrls = [];

  @override
  Future<Uint8List> readBytes({
    required String url,
    int? startByte,
    int? endByte,
  }) async {
    readUrls.add(url);
    return Uint8List.fromList(utf8.encode(body));
  }

  @override
  Future<String> readContent({required String url}) async {
    readUrls.add(url);
    return body;
  }

  @override
  Future<JobTimeline> getTimeline({required String jobId}) async =>
      JobTimeline.empty;

  @override
  Future<ClipDetail> getClip({required String clipId}) async =>
      ClipDetail.empty;

  @override
  Future<void> createTrack({
    required String jobId,
    required String name,
    int? order,
    bool? isVisible,
  }) async {}

  @override
  Future<void> updateTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) async {}

  @override
  Future<void> deleteTrack({required String trackId}) async {}

  @override
  Future<void> createClip({
    required String trackId,
    required TimelineClipKind kind,
    required String startNs,
    required String endNs,
    String assetId = '',
    String labelValueId = '',
    String description = '',
    String fromClipId = '',
    String toClipId = '',
    String sourceStartNs = '',
    String sourceEndNs = '',
    String sourceClipId = '',
  }) async {}

  @override
  Future<void> updateClip({
    required String clipId,
    String? trackId,
    String? startNs,
    String? endNs,
    String? assetId,
    String? labelValueId,
    String? description,
    bool? isReviewed,
    String? sourceClipId,
  }) async {}

  @override
  Future<void> deleteClip({required String clipId}) async {}

  @override
  Future<void> updateTimeline({
    required String jobId,
    String? name,
    String? description,
  }) async {}

  @override
  Future<void> deleteTimeline({required String jobId}) async {}
}
