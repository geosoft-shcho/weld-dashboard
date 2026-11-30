import '../entities/asset_upload.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class CreateScreenCommentUseCase {
  const CreateScreenCommentUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<ScreenComment> execute({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    required DateTime startedAt,
    required List<Map<String, Object?>> context,
  }) {
    final trimmedBody = body.trim();
    if (audioAssetId.isEmpty && trimmedBody.isEmpty) {
      throw const AssetUploadException('녹음이나 글이 없습니다.');
    }
    if (videoAssetId.isNotEmpty && audioAssetId.isEmpty) {
      throw const AssetUploadException('영상은 음성과 함께만 올릴 수 있습니다.');
    }
    if (context.isEmpty) {
      throw const AssetUploadException('화면 상태가 없습니다.');
    }
    return _repository.createScreenComment(
      jobId: jobId,
      passId: passId,
      audioAssetId: audioAssetId,
      videoAssetId: videoAssetId,
      body: trimmedBody,
      startedAt: startedAt,
      context: context,
    );
  }
}
