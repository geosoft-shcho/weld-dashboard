import '../entities/lookup_page.dart';
import '../entities/screen_comment.dart';
import '../repositories/asset_upload_repository.dart';

class ListScreenCommentsUseCase {
  const ListScreenCommentsUseCase(this._repository);

  final AssetUploadRepository _repository;

  Future<LookupPage<ScreenComment>> executePage({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    bool relationsOnly = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
    int pageSize = 20,
    String pageToken = '',
  }) {
    return _repository.listScreenCommentsPage(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
      passId: passId,
      clipId: clipId,
      onTimeline: onTimeline,
      includePlacements: includePlacements,
      includePending: includePending,
      relationsOnly: relationsOnly,
      assetStartNs: assetStartNs,
      assetEndNs: assetEndNs,
      labelValueIds: labelValueIds,
      origin: origin,
      bodyQuery: bodyQuery,
      authorQuery: authorQuery,
      pageSize: pageSize,
      pageToken: pageToken,
    );
  }

  /// 조건은 AND. 모두 비우면 전체.
  Future<List<ScreenComment>> execute({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    bool relationsOnly = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
  }) {
    return _repository.listScreenComments(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
      passId: passId,
      clipId: clipId,
      onTimeline: onTimeline,
      includePlacements: includePlacements,
      includePending: includePending,
      relationsOnly: relationsOnly,
      assetStartNs: assetStartNs,
      assetEndNs: assetEndNs,
      labelValueIds: labelValueIds,
      origin: origin,
      bodyQuery: bodyQuery,
      authorQuery: authorQuery,
    );
  }
}
