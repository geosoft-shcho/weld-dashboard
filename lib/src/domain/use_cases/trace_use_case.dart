import '../entities/lookup_page.dart';
import '../entities/upload_trace.dart';
import '../repositories/trace_repository.dart';

class TraceUseCase {
  const TraceUseCase(this._repository);

  final TraceRepository _repository;

  Future<LookupPage<TraceSnapshot>> listTraces({
    int pageSize = 50,
    String pageToken = '',
    UploadTraceStatus? status,
    bool mine = false,
  }) {
    return _repository.listTraces(
      pageSize: pageSize,
      pageToken: pageToken,
      status: status,
      mine: mine,
    );
  }

  Future<int> countTraces({required UploadTraceStatus status}) {
    return _repository.countTraces(status: status);
  }

  Future<TraceSnapshot> getTrace({required String traceId}) {
    return _repository.getTrace(traceId: traceId);
  }
}
