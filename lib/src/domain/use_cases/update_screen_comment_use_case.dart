import '../entities/asset_upload.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class UpdateScreenCommentUseCase {
  const UpdateScreenCommentUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<ScreenComment> execute({
    required String commentId,
    String? title,
    String? body,
    List<ScreenCommentTarget>? targets,
    List<String>? labelValueIds,
    List<Map<String, Object?>>? context,
    String? authorAccountId,
    bool isAutoOrigin = false,
    List<String> updateMask = const [],
  }) {
    if (commentId.isEmpty) {
      throw const AssetUploadException('코멘트를 찾지 못했습니다.');
    }
    if (isAutoOrigin && (body != null || title != null)) {
      throw const AssetUploadException(
        'AI가 만든 코멘트의 글은 고칠 수 없습니다. 답글로 남겨 주세요.',
      );
    }
    if (updateMask.isEmpty) {
      throw const AssetUploadException('고칠 내용이 없습니다.');
    }
    if (targets != null && targets.isEmpty) {
      throw const AssetUploadException('대상은 비울 수 없습니다.');
    }
    return _repository.updateScreenComment(
      commentId: commentId,
      title: title,
      body: body,
      targets: targets,
      labelValueIds: labelValueIds,
      context: context,
      authorAccountId: authorAccountId,
      updateMask: updateMask,
    );
  }
}
