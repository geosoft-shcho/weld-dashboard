import '../entities/asset_upload.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class CreateScreenCommentUseCase {
  const CreateScreenCommentUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<ScreenComment> execute({
    String jobId = '',
    String passId = '',
    List<String> sourceAssetIds = const [],
    String title = '',
    String body = '',
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    String parentCommentId = '',
    List<String> labelValueIds = const [],
    String authorAccountId = '',
    bool allowPending = false,
  }) {
    final trimmedBody = body.trim();
    final trimmedTitle = title.trim();
    final hasSources = sourceAssetIds.isNotEmpty;
    final isReply = parentCommentId.isNotEmpty;
    if (isReply && targets.isNotEmpty) {
      throw const AssetUploadException('답글에는 대상을 넣을 수 없습니다.');
    }
    if (isReply && trimmedTitle.isNotEmpty) {
      throw const AssetUploadException('답글에는 제목을 넣을 수 없습니다.');
    }
    if (!allowPending &&
        !isReply &&
        !hasSources &&
        trimmedBody.isEmpty &&
        trimmedTitle.isEmpty &&
        labelValueIds.isEmpty) {
      throw const AssetUploadException('녹음이나 글이 없습니다.');
    }
    if (hasSources && context.isEmpty) {
      throw const AssetUploadException('화면 상태가 없습니다.');
    }
    if (startedAt == null && (hasSources || context.isNotEmpty)) {
      throw const AssetUploadException('시작 시각이 없습니다.');
    }
    return _repository.createScreenComment(
      jobId: jobId,
      passId: passId,
      sourceAssetIds: sourceAssetIds,
      title: trimmedTitle,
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
      parentCommentId: parentCommentId,
      labelValueIds: labelValueIds,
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
