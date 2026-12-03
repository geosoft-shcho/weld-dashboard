import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/trace/v1/trace.pb.dart'
    as trace_pb;
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/trace/v1/trace.pbenum.dart'
    as trace_enum;
import 'package:weld_dashboard/src/data/repositories/remote_trace_repository.dart';
import 'package:weld_dashboard/src/domain/entities/pipeline_trace_graph.dart';
import 'package:weld_dashboard/src/domain/entities/upload_trace.dart';
import 'package:weld_dashboard/src/domain/repositories/trace_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/trace_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/collection_monitoring/pipeline_trace_view_model.dart';

void main() {
  test('empty ListTraces JSON stays empty', () {
    final response = trace_pb.ListTracesResponse()..mergeFromProto3Json({});
    expect(traceSnapshotsFromListResponse(response), isEmpty);
  });

  test('server-shaped ListTraces JSON maps to TraceSnapshot list', () {
    final response = trace_pb.ListTracesResponse()
      ..mergeFromProto3Json({
        'traces': [
          {
            'traceId': '20',
            'source': 'upload',
            'fileName':
                '5-7.비디오_멀티모달_카메라녹화_저장_완료_타임라인뷰.png',
            'totalBytes': '2978635',
            'receivedBytes': '2978635',
            'assetId': '23715',
            'lastEvent': 'done.stored',
            'status': 'TRACE_STATUS_DONE',
            'stage': 'TRACE_STAGE_DONE',
            'createdAt': '2026-11-17T06:33:34.600510Z',
            'updatedAt': '2026-11-17T06:33:34.824852Z',
          },
          {
            'traceId': '7',
            'source': 'upload',
            'fileName': 'running.bin',
            'totalBytes': '100',
            'receivedBytes': '40',
            'assetId': '0',
            'lastEvent': 'receive.done',
            'status': 'TRACE_STATUS_RUNNING',
            'stage': 'TRACE_STAGE_RECEIVE',
            'progressPercent': 40,
          },
          {
            'traceId': '3',
            'source': 'upload',
            'fileName': 'failed.bin',
            'lastEvent': 'postprocess.run',
            'status': 'TRACE_STATUS_FAILED',
            'stage': 'TRACE_STAGE_POSTPROCESS',
            'errorMessage': 'boom',
          },
        ],
        'nextPageToken': '3',
      });

    final listed = traceSnapshotsFromListResponse(response);
    expect(listed, hasLength(3));

    expect(listed[0].traceId, '20');
    expect(listed[0].fileName, contains('타임라인뷰'));
    expect(listed[0].lastEvent, 'done.stored');
    expect(listed[0].status, UploadTraceStatus.done);
    expect(listed[0].stageId, 'done');

    expect(listed[1].traceId, '7');
    expect(listed[1].status, UploadTraceStatus.running);
    expect(listed[1].progressPercent, 40);
    expect(listed[1].stageId, 'receive');

    expect(listed[2].traceId, '3');
    expect(listed[2].status, UploadTraceStatus.failed);
    expect(listed[2].errorMessage, 'boom');
    expect(listed[2].stageId, 'postprocess');

    expect(pipelineStageCounts(listed)['done'], 1);
    expect(pipelineStageCounts(listed)['receive'], 1);
    expect(pipelineStageCounts(listed)['postprocess'], 1);
  });

  test('ListTracesResponse aggregates map to TraceListPage', () {
    final response = trace_pb.ListTracesResponse()
      ..mergeFromProto3Json({
        'traces': [
          {
            'traceId': '1',
            'lastEvent': 'receive.done',
            'status': 'TRACE_STATUS_RUNNING',
            'stage': 'TRACE_STAGE_RECEIVE',
          },
        ],
        'totalCount': '10',
        'runningCount': '4',
        'doneCount': '5',
        'failedCount': '1',
        'stageCounts': [
          {
            'stage': 'TRACE_STAGE_RECEIVE',
            'running': '2',
            'done': '0',
            'failed': '0',
          },
          {
            'stage': 'TRACE_STAGE_REGISTER',
            'running': '1',
            'done': '0',
            'failed': '1',
          },
          {
            'stage': 'TRACE_STAGE_POSTPROCESS',
            'running': '1',
            'done': '0',
            'failed': '0',
          },
          {
            'stage': 'TRACE_STAGE_EMBED',
            'running': '0',
            'done': '0',
            'failed': '0',
          },
          {
            'stage': 'TRACE_STAGE_DONE',
            'running': '0',
            'done': '5',
            'failed': '0',
          },
        ],
      });

    final page = traceListPageFromResponse(response);
    expect(page.items, hasLength(1));
    expect(page.items.single.stage, 'receive');
    expect(page.items.single.stageId, 'receive');
    expect(page.totalCount, 10);
    expect(page.runningCount, 4);
    expect(page.doneCount, 5);
    expect(page.failedCount, 1);
    expect(page.stageCounts.map((r) => r.stageId).toList(), [
      'receive',
      'register',
      'postprocess',
      'embed',
      'done',
    ]);
    expect(
      page.stageCounts.firstWhere((r) => r.stageId == 'register').total,
      2,
    );
    expect(
      page.stageCounts.firstWhere((r) => r.stageId == 'register').hasFailed,
      isTrue,
    );
    expect(traceStageIdFrom(trace_enum.TraceStage.TRACE_STAGE_DONE), 'done');
  });

  test('PipelineTraceViewModel keeps DONE traces in visibleTraces', () async {
    final repo = _FakeTraceRepository([
      const TraceSnapshot(
        traceId: '20',
        fileName: 'a.png',
        lastEvent: 'done.stored',
        status: UploadTraceStatus.done,
        errorMessage: '',
        stage: 'done',
      ),
      const TraceSnapshot(
        traceId: '7',
        fileName: 'b.bin',
        lastEvent: 'receive.done',
        status: UploadTraceStatus.running,
        errorMessage: '',
        stage: 'receive',
      ),
    ]);
    final viewModel = PipelineTraceViewModel(
      traceUseCase: TraceUseCase(repo),
    );

    await viewModel.refresh();

    expect(viewModel.traces, hasLength(2));
    expect(viewModel.visibleTraces, hasLength(2));
    // ListTraces 순서 유지: DONE이 앞이면 RUNNING이 뒤로 남는다.
    expect(
      viewModel.visibleTraces.map((t) => t.traceId).toList(),
      ['20', '7'],
    );
    expect(viewModel.stageCounts['done'], 1);
    expect(viewModel.stageCounts['receive'], 1);
    expect(viewModel.hasError, isFalse);
    expect(viewModel.isLoading, isFalse);
    expect(viewModel.statusFilter, isNull);
    expect(repo.lastStatus, isNull);
    expect(repo.lastPageSize, PipelineTraceViewModel.recentPageSize);

    viewModel.dispose();
  });

  test('PipelineTraceViewModel passes status filter to ListTraces', () async {
    final repo = _FakeTraceRepository([
      const TraceSnapshot(
        traceId: '7',
        fileName: 'b.bin',
        lastEvent: 'receive.done',
        status: UploadTraceStatus.running,
        errorMessage: '',
      ),
    ]);
    final viewModel = PipelineTraceViewModel(
      traceUseCase: TraceUseCase(repo),
    );

    await viewModel.refresh();
    expect(repo.lastStatus, isNull);

    await viewModel.didSelectStatusFilter(UploadTraceStatus.running);
    expect(viewModel.statusFilter, UploadTraceStatus.running);
    expect(repo.lastStatus, UploadTraceStatus.running);
    expect(repo.lastPageSize, PipelineTraceViewModel.recentPageSize);

    await viewModel.didSelectStatusFilter(UploadTraceStatus.done);
    expect(repo.lastStatus, UploadTraceStatus.done);

    await viewModel.didSelectStatusFilter(null);
    expect(repo.lastStatus, isNull);

    viewModel.dispose();
  });
}

class _FakeTraceRepository implements TraceRepository {
  _FakeTraceRepository(this._traces);

  final List<TraceSnapshot> _traces;
  UploadTraceStatus? lastStatus;
  int? lastPageSize;

  @override
  Future<TraceListPage> listTraces({
    int pageSize = 50,
    String pageToken = '',
    UploadTraceStatus? status,
    bool mine = false,
  }) async {
    lastPageSize = pageSize;
    lastStatus = status;
    final items = status == null
        ? _traces
        : [
            for (final trace in _traces)
              if (trace.status == status) trace,
          ];
    final stageTotals = <String, TraceStageCountSnapshot>{};
    for (final trace in items) {
      final stageId = trace.stageId;
      if (stageId.isEmpty) {
        continue;
      }
      final prior = stageTotals[stageId] ??
          TraceStageCountSnapshot(stageId: stageId);
      stageTotals[stageId] = TraceStageCountSnapshot(
        stageId: stageId,
        running: prior.running +
            (trace.status == UploadTraceStatus.running ? 1 : 0),
        done: prior.done +
            (trace.status == UploadTraceStatus.done ? 1 : 0),
        failed: prior.failed +
            (trace.status == UploadTraceStatus.failed ? 1 : 0),
      );
    }
    return TraceListPage(
      items: items,
      nextPageToken: '',
      totalCount: items.length,
      runningCount: items
          .where((t) => t.status == UploadTraceStatus.running)
          .length,
      doneCount:
          items.where((t) => t.status == UploadTraceStatus.done).length,
      failedCount:
          items.where((t) => t.status == UploadTraceStatus.failed).length,
      stageCounts: stageTotals.values.toList(),
    );
  }

  @override
  Future<int> countTraces({required UploadTraceStatus status}) async => 0;

  @override
  Future<TraceSnapshot> getTrace({required String traceId}) async {
    for (final trace in _traces) {
      if (trace.traceId == traceId) {
        return trace;
      }
    }
    throw const TraceException('not found');
  }
}
