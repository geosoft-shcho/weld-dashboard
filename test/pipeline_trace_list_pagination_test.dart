import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/upload_trace.dart';
import 'package:weld_dashboard/src/domain/repositories/trace_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/trace_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/collection_monitoring/pipeline_trace_view_model.dart';

void main() {
  test('refresh keeps first page and didLoadMore appends next token page',
      () async {
    final repo = _PagingTraceRepository();
    final viewModel = PipelineTraceViewModel(
      traceUseCase: TraceUseCase(repo),
    );

    await viewModel.refresh();
    expect(viewModel.visibleTraces.map((t) => t.traceId), ['1', '2']);
    expect(viewModel.doesHaveMore, isTrue);
    expect(viewModel.listCountLabel, '표시 2 / 전체 4');
    expect(repo.pageTokens, ['']);

    await viewModel.didLoadMore();
    expect(viewModel.visibleTraces.map((t) => t.traceId), ['1', '2', '3', '4']);
    expect(viewModel.doesHaveMore, isFalse);
    expect(viewModel.listCountLabel, '표시 4 / 전체 4');
    expect(repo.pageTokens, ['', 'page-2']);

    await viewModel.refresh();
    expect(viewModel.visibleTraces.map((t) => t.traceId), ['1', '2']);
    expect(viewModel.doesHaveMore, isTrue);
    expect(repo.pageTokens.last, '');

    viewModel.dispose();
  });

  test('chip counts use ListTraces aggregates not loaded page size', () async {
    final repo = _PagingTraceRepository();
    final viewModel = PipelineTraceViewModel(
      traceUseCase: TraceUseCase(repo),
    );

    await viewModel.refresh();
    expect(viewModel.visibleTraces, hasLength(2));
    expect(viewModel.runningCount, 3);
    expect(viewModel.doneCount, 6);
    expect(viewModel.failedCount, 1);
    expect(viewModel.stageCounts['register'], 3);
    expect(viewModel.stageHasFailed['register'], isTrue);
    expect(viewModel.stageCounts['done'], 6);

    viewModel.dispose();
  });
}

class _PagingTraceRepository implements TraceRepository {
  final List<String> pageTokens = [];

  static const _aggregates = [
    TraceStageCountSnapshot(stageId: 'receive', running: 1),
    TraceStageCountSnapshot(stageId: 'register', running: 2, failed: 1),
    TraceStageCountSnapshot(stageId: 'postprocess'),
    TraceStageCountSnapshot(stageId: 'embed'),
    TraceStageCountSnapshot(stageId: 'done', done: 6),
  ];

  @override
  Future<TraceListPage> listTraces({
    int pageSize = 50,
    String pageToken = '',
    UploadTraceStatus? status,
    bool mine = false,
  }) async {
    pageTokens.add(pageToken);
    if (pageToken.isEmpty) {
      return const TraceListPage(
        items: [
          TraceSnapshot(
            traceId: '1',
            fileName: 'a.mp4',
            lastEvent: 'done.stored',
            status: UploadTraceStatus.done,
            errorMessage: '',
            stage: 'done',
          ),
          TraceSnapshot(
            traceId: '2',
            fileName: 'b.mp4',
            lastEvent: 'done.stored',
            status: UploadTraceStatus.done,
            errorMessage: '',
            stage: 'done',
          ),
        ],
        nextPageToken: 'page-2',
        totalCount: 4,
        runningCount: 3,
        doneCount: 6,
        failedCount: 1,
        stageCounts: _aggregates,
      );
    }
    return const TraceListPage(
      items: [
        TraceSnapshot(
          traceId: '3',
          fileName: 'c.mp4',
          lastEvent: 'done.stored',
          status: UploadTraceStatus.done,
          errorMessage: '',
          stage: 'done',
        ),
        TraceSnapshot(
          traceId: '4',
          fileName: 'd.mp4',
          lastEvent: 'done.stored',
          status: UploadTraceStatus.done,
          errorMessage: '',
          stage: 'done',
        ),
      ],
      nextPageToken: '',
      totalCount: 4,
      runningCount: 3,
      doneCount: 6,
      failedCount: 1,
      stageCounts: _aggregates,
    );
  }

  @override
  Future<int> countTraces({required UploadTraceStatus status}) async => 0;

  @override
  Future<TraceSnapshot> getTrace({required String traceId}) async {
    throw const TraceException('not found');
  }
}
