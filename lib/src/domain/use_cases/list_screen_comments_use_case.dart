import '../entities/asset_upload.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class ListScreenCommentsUseCase {
  const ListScreenCommentsUseCase(this._repository);

  final AssetUploadRepository _repository;

  /// jobId · assetId · commentId 중 하나만. 모두 비우면 전체.
  Future<List<ScreenComment>> execute({
    String jobId = '',
    String assetId = '',
    String commentId = '',
  }) {
    final hasJob = jobId.isNotEmpty;
    final hasAsset = assetId.isNotEmpty;
    final hasComment = commentId.isNotEmpty;
    final keys = [hasJob, hasAsset, hasComment].where((v) => v).length;
    if (keys > 1) {
      throw const AssetUploadException(
        'jobId · assetId · commentId는 하나만 지정하세요.',
      );
    }
    return _repository.listScreenComments(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
    );
  }
}
