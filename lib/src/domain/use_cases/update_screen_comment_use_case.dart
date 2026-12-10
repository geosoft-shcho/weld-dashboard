import '../entities/asset_upload.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class UpdateScreenCommentUseCase {
  const UpdateScreenCommentUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<ScreenComment> execute({
    required String commentId,
    String? body,
    List<ScreenCommentNote>? notes,
    List<ScreenCommentTarget>? targets,
    String? labelValueId,
    List<Map<String, Object?>>? context,
    List<String> updateMask = const [],
  }) {
    if (commentId.isEmpty) {
      throw const AssetUploadException('코멘트를 찾지 못했습니다.');
    }
    if (body == null &&
        notes == null &&
        targets == null &&
        labelValueId == null &&
        context == null) {
      throw const AssetUploadException('고칠 내용이 없습니다.');
    }
    return _repository.updateScreenComment(
      commentId: commentId,
      body: body,
      notes: notes,
      targets: targets,
      labelValueId: labelValueId,
      context: context,
      updateMask: updateMask,
    );
  }
}
