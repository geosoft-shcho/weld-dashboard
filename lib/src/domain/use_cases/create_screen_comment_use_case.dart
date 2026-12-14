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
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    List<ScreenCommentNote> notes = const [],
    String parentCommentId = '',
    String labelValueId = '',
    String authorAccountId = '',
    bool allowPending = false,
  }) {
    final trimmedBody = body.trim();
    final hasAudio = audioAssetId.isNotEmpty;
    final hasTypedNotes = notes.any((note) => note.text.trim().isNotEmpty);
    final isReply = parentCommentId.isNotEmpty;
    if (isReply && targets.isNotEmpty) {
      throw const AssetUploadException('답글에는 대상을 넣을 수 없습니다.');
    }
    if (!allowPending &&
        !hasAudio &&
        trimmedBody.isEmpty &&
        !hasTypedNotes &&
        !isReply) {
      throw const AssetUploadException('녹음이나 글이 없습니다.');
    }
    if (videoAssetId.isNotEmpty && audioAssetId.isEmpty) {
      throw const AssetUploadException('영상은 음성과 함께만 올릴 수 있습니다.');
    }
    if (hasAudio && context.isEmpty) {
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
      targets: targets,
      notes: notes,
      parentCommentId: parentCommentId,
      labelValueId: labelValueId,
      authorAccountId: authorAccountId,
    );
  }
}
