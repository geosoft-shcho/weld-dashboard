import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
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
}

class _PagingTraceRepository implements TraceRepository {
  final List<String> pageTokens = [];

  @override
  Future<LookupPage<TraceSnapshot>> listTraces({
    int pageSize = 50,
    String pageToken = '',
    UploadTraceStatus? status,
    bool mine = false,
  }) async {
    pageTokens.add(pageToken);
    if (pageToken.isEmpty) {
      return const LookupPage<TraceSnapshot>(
        items: [
          TraceSnapshot(
            traceId: '1',
            fileName: 'a.mp4',
            lastEvent: 'done.stored',
            status: UploadTraceStatus.done,
            errorMessage: '',
          ),
          TraceSnapshot(
            traceId: '2',
            fileName: 'b.mp4',
            lastEvent: 'done.stored',
            status: UploadTraceStatus.done,
            errorMessage: '',
          ),
        ],
        nextPageToken: 'page-2',
        totalCount: 4,
      );
    }
    return const LookupPage<TraceSnapshot>(
      items: [
        TraceSnapshot(
          traceId: '3',
          fileName: 'c.mp4',
          lastEvent: 'done.stored',
          status: UploadTraceStatus.done,
          errorMessage: '',
        ),
        TraceSnapshot(
          traceId: '4',
          fileName: 'd.mp4',
          lastEvent: 'done.stored',
          status: UploadTraceStatus.done,
          errorMessage: '',
        ),
      ],
      nextPageToken: '',
      totalCount: 4,
    );
  }

  @override
  Future<int> countTraces({required UploadTraceStatus status}) async => 0;

  @override
  Future<TraceSnapshot> getTrace({required String traceId}) async {
    throw const TraceException('not found');
  }
}
