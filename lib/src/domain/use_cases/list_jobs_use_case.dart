import '../entities/work_history_page.dart';
import '../entities/work_history_query.dart';
import '../repositories/work_history_repository.dart';

class ListJobsUseCase {
  ListJobsUseCase(this._repository);

  final WorkHistoryRepository _repository;

  Future<WorkHistoryPage> execute({
    required WorkHistoryQuery query,
    required int pageSize,
    required String pageToken,
  }) {
    return _repository.listJobs(
      query: query,
      pageSize: pageSize,
      pageToken: pageToken,
    );
  }
}
