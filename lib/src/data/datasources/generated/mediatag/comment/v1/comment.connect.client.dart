//
//  Generated code. Do not modify.
//  source: mediatag/comment/v1/comment.proto
//

import "package:connectrpc/connect.dart" as connect;
import "comment.pb.dart" as mediatagcommentv1comment;
import "comment.connect.spec.dart" as specs;

extension type CommentServiceClient (connect.Transport _transport) {
  /// 코멘트를 만든다. 원본이 있으면(source_asset_ids) 서버가 STT를 걸고 끝나면 받아쓴 글을 body 아래에 이어 붙인다 — 화면은 기다리지 않고 sources의 STT 줄로 상태를 본다.
  /// STT는 음성마다, 영상은 그 코멘트에 음성이 없을 때만(같은 녹화의 음성 · 영상을 둘 다 올려도 글이 두 번 붙지 않게). 소리 트랙이 없는 영상은
  /// 건너뛴다(sources에 STT 줄이 없음). 소리는 있는데 말이 없으면 STT는 SUCCEEDED이고 body는 그대로다.
  /// 글도 녹화도 없이 만들 수 있다(녹화 대기 — 녹화 시작 때 만들고 업로드 commentId로 붙인다). 답글은 parent_comment_id(대상은 InvalidArgument, 라벨은 받음).
  /// 작업 · 패스 화면에서 단 말은 job · pass 대상으로 보낸다. 서버는 context로 대상 · 답글을 정하지 않는다.
  /// InvalidArgument: 원본이 음성 · 영상이 아님 · 같은 원본 두 번, 녹화가 있는데 context가 비었거나 모양이 틀림, started_at이 필요한데 없음,
  ///   같은 대상 두 번 · 대상이 그 작업의 것이 아님, 없는 라벨 · 같은 라벨 두 번, 제목이 여러 줄이거나 200자를 넘음 · 답글에 제목.
  Future<mediatagcommentv1comment.CreateCommentResponse> createComment(
    mediatagcommentv1comment.CreateCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.createComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// update_mask(필수)의 칸만 고친다: title(답글은 InvalidArgument) · body · targets(통째 바꾸기 — 순서 바꾸기용, 빈 목록은 InvalidArgument) · label_value_ids(통째 바꾸기, 빈 목록 = 다 뗌) · context ·
  /// author_account_id(권한 comment.author). 녹화는 고치지 않는다. 답글의 targets는 InvalidArgument(라벨은 받음).
  /// 도구가 만든 코멘트(origin AUTO)의 title · body는 InvalidArgument — 고칠 수 있는 것은 라벨 · 대상(= 정정), 사람의 말은 답글로.
  Future<mediatagcommentv1comment.UpdateCommentResponse> updateComment(
    mediatagcommentv1comment.UpdateCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.updateComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 대상을 뒤에 이어 붙인다. 답글 · 같은 대상 두 번은 InvalidArgument.
  Future<mediatagcommentv1comment.AddCommentTargetsResponse> addCommentTargets(
    mediatagcommentv1comment.AddCommentTargetsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.addCommentTargets,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 대상을 번호(CommentTarget.target_id)로 뺀다. 이 코멘트의 대상이 아닌 번호가 하나라도 있으면 InvalidArgument(아무것도 안 뺌).
  Future<mediatagcommentv1comment.RemoveCommentTargetsResponse> removeCommentTargets(
    mediatagcommentv1comment.RemoveCommentTargetsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.removeCommentTargets,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 이미 올린 음성 · 영상을 코멘트 원본에 더한다(모두 아니면 아무것도). 새로 올리는 파일은 업로드 metadata의 commentId로 — 이것은 업로드의 붙이기만
  /// 실패했을 때나 있던 에셋을 쓸 때. 빈 장비 · 주제 · 상황 채우기와 STT는 업로드로 붙일 때와 같다.
  /// InvalidArgument: 비었음 · 음성 · 영상이 아님 · 없는 에셋. FailedPrecondition: 이미 그 코멘트의 원본 · 없거나 지운 코멘트.
  Future<mediatagcommentv1comment.AddCommentSourcesResponse> addCommentSources(
    mediatagcommentv1comment.AddCommentSourcesRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.addCommentSources,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 원본을 음성 · 영상 에셋 번호로 뺀다. 이 코멘트의 원본이 아닌 번호가 하나라도 있으면 InvalidArgument(아무것도 안 뺌).
  /// 그 파일을 받아쓴 글도 body에서 지운다 — 사람이 고쳤으면 남긴다. 파일은 지우지 않는다(에셋 목록에 나옴, 지우려면 AssetService.DeleteAsset).
  /// 도는 중이던 STT는 끝나도 이 코멘트에 붙지 않는다. 다 빼서 글 · 제목 · 라벨도 없으면 녹화 대기가 되어 목록에서 빠진다.
  Future<mediatagcommentv1comment.RemoveCommentSourcesResponse> removeCommentSources(
    mediatagcommentv1comment.RemoveCommentSourcesRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.removeCommentSources,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 코멘트 한 건(답글 · 녹화 대기 · 지운 코멘트도). 없으면 NotFound. placements는 비어 있다(ListComments include_placements로).
  Future<mediatagcommentv1comment.GetCommentResponse> getComment(
    mediatagcommentv1comment.GetCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.getComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 조건(모두 AND): 작업 · 패스(대상 기준) · 대상(에셋 · 클립 · 검사 행 · 코멘트) · 답글(comment_id). 조건이 없으면 전체.
  /// 답글이 아닌 원 코멘트만 준다(답글은 comment_id로, 오래된 것 먼저). 원 코멘트는 최신 먼저. 녹화 대기는 include_pending일 때만.
  Future<mediatagcommentv1comment.ListCommentsResponse> listComments(
    mediatagcommentv1comment.ListCommentsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.listComments,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 코멘트를 지운다. 답글이 있거나 다른 코멘트의 대상이면 행을 남기고 deleted_at을 채운 뒤 글 · 녹화 연결을 비운다. 녹화 에셋은 남는다(원본이 아니게 되어 에셋 목록에 나온다).
  /// AssetService DeleteAsset · DetachAsset은 코멘트가 쓰는 녹화면 FailedPrecondition이다.
  Future<mediatagcommentv1comment.DeleteCommentResponse> deleteComment(
    mediatagcommentv1comment.DeleteCommentRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.CommentService.deleteComment,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
