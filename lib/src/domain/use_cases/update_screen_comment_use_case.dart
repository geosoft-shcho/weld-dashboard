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
    String? authorAccountId,
    bool isAutoOrigin = false,
    List<String> updateMask = const [],
  }) {
    if (commentId.isEmpty) {
      throw const AssetUploadException('코멘트를 찾지 못했습니다.');
    }
    if (isAutoOrigin && (body != null || notes != null)) {
      throw const AssetUploadException(
        'AI가 만든 코멘트의 글은 고칠 수 없습니다. 답글로 남겨 주세요.',
      );
    }
    if (body == null &&
        notes == null &&
        targets == null &&
        labelValueId == null &&
        context == null &&
        authorAccountId == null) {
      throw const AssetUploadException('고칠 내용이 없습니다.');
    }
    return _repository.updateScreenComment(
      commentId: commentId,
      body: body,
      notes: notes,
      targets: targets,
      labelValueId: labelValueId,
      context: context,
      authorAccountId: authorAccountId,
      updateMask: updateMask,
    );
  }
}
