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
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    List<ScreenCommentNote> notes = const [],
    String parentCommentId = '',
    String labelValueId = '',
    String authorAccountId = '',
    bool allowPending = false,
  }) {
    final trimmedBody = body.trim();
    final resolvedNotes = notes.isNotEmpty
        ? notes
        : (trimmedBody.isEmpty
              ? const <ScreenCommentNote>[]
              : [ScreenCommentNote(text: trimmedBody)]);
    final hasAudio = audioAssetId.isNotEmpty;
    final hasTypedNotes = resolvedNotes.any(
      (note) => note.text.trim().isNotEmpty,
    );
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
    final hasTimedNotes = resolvedNotes.any((note) => note.tMs != null);
    if (startedAt == null &&
        (hasAudio || context.isNotEmpty || hasTimedNotes)) {
      throw const AssetUploadException('시작 시각이 없습니다.');
    }
    return _repository.createScreenComment(
      jobId: jobId,
      passId: passId,
      audioAssetId: audioAssetId,
      videoAssetId: videoAssetId,
      body: trimmedBody,
      startedAt: startedAt,
      context: context,
      targets: isReply
          ? const []
          : _uniqueTargets(
              _createTargets(
                jobId: jobId,
                passId: passId,
                targets: targets,
                context: context,
              ),
            ),
      notes: resolvedNotes,
      parentCommentId: parentCommentId,
      labelValueId: labelValueId,
      authorAccountId: authorAccountId,
    );
  }
}

List<ScreenCommentTarget> _createTargets({
  required String jobId,
  required String passId,
  required List<ScreenCommentTarget> targets,
  required List<Map<String, Object?>> context,
}) {
  final next = [...targets];
  final hasPass = next.any(
    (target) => target.kind == ScreenCommentTargetKind.passId,
  );
  final hasJob = next.any(
    (target) => target.kind == ScreenCommentTargetKind.job,
  );
  if (passId.isNotEmpty && !hasPass) {
    next.add(
      ScreenCommentTarget(
        kind: ScreenCommentTargetKind.passId,
        jobId: jobId,
        passId: passId,
      ),
    );
  } else if (jobId.isNotEmpty && !hasJob && !hasPass) {
    next.add(
      ScreenCommentTarget(
        kind: ScreenCommentTargetKind.job,
        jobId: jobId,
        jobWhole: true,
      ),
    );
  }
  if (jobId.isEmpty && passId.isEmpty) {
    final assetId = _assetIdFromContext(context);
    final hasAsset = next.any(
      (target) =>
          target.kind == ScreenCommentTargetKind.asset &&
          target.assetId == assetId,
    );
    if (assetId.isNotEmpty && !hasAsset) {
      next.add(
        ScreenCommentTarget(
          kind: ScreenCommentTargetKind.asset,
          assetId: assetId,
        ),
      );
    }
  }
  return next;
}

List<ScreenCommentTarget> _uniqueTargets(List<ScreenCommentTarget> targets) {
  final unique = <ScreenCommentTarget>[];
  for (final target in targets) {
    if (unique.any((existing) => existing.sameAs(target))) {
      throw const AssetUploadException('같은 대상을 두 번 넣을 수 없습니다.');
    }
    unique.add(target);
  }
  return unique;
}

String _assetIdFromContext(List<Map<String, Object?>> context) {
  for (final row in context) {
    final media = row['media'];
    if (media is! Map) {
      continue;
    }
    final id = media['asset_id'] ?? media['assetId'];
    if (id == null) {
      continue;
    }
    final text = '$id'.trim();
    if (text.isNotEmpty && text != '0') {
      return text;
    }
  }
  return '';
}
