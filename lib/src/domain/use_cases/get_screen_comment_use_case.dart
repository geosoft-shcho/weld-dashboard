import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class GetScreenCommentUseCase {
  const GetScreenCommentUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<ScreenComment?> execute({required String commentId}) {
    if (commentId.isEmpty) {
      return Future.value(null);
    }
    return _repository.getScreenComment(commentId: commentId);
  }
}
