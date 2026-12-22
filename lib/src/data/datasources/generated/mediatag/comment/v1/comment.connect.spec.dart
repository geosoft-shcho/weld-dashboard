//
//  Generated code. Do not modify.
//  source: mediatag/comment/v1/comment.proto
//

import "package:connectrpc/connect.dart" as connect;
import "comment.pb.dart" as mediatagcommentv1comment;

abstract final class CommentService {
  /// Fully-qualified name of the CommentService service.
  static const name = 'mediatag.comment.v1.CommentService';

  /// 코멘트를 만든다. 녹화가 있으면(audio_asset_id) 서버가 음성에 STT를 건다(Comment.stt) — 화면은 기다리지 않고 목록의 stt로 상태를 본다.
  /// 글도 녹화도 없이 만들 수 있다(녹화 대기 — 녹화 시작 때 만들고 업로드 commentId로 붙인다). 답글은 parent_comment_id(대상은 InvalidArgument, 라벨은 받음).
  /// 작업 · 패스 화면에서 단 말은 job · pass 대상으로 보낸다. 서버는 context로 대상 · 답글을 정하지 않는다.
  /// InvalidArgument: 영상만 있음, 음성 · 영상 종류가 틀림, 녹화가 있는데 context가 비었거나 모양이 틀림, started_at이 필요한데 없음,
  ///   같은 대상 두 번 · 대상이 그 작업의 것이 아님, 없는 라벨.
  static const createComment = connect.Spec(
    '/$name/CreateComment',
    connect.StreamType.unary,
    mediatagcommentv1comment.CreateCommentRequest.new,
    mediatagcommentv1comment.CreateCommentResponse.new,
  );

  /// update_mask(필수)의 칸만 고친다: notes · targets(통째 바꾸기 — 순서 바꾸기용, 빈 목록은 InvalidArgument) · label_value_id · context ·
  /// author_account_id(권한 comment.author). 녹화는 고치지 않는다. 답글의 targets는 InvalidArgument(라벨은 받음).
  /// 도구가 만든 코멘트(origin AUTO)의 notes는 InvalidArgument — 고칠 수 있는 것은 라벨 · 대상(= 정정), 사람의 말은 답글로.
  static const updateComment = connect.Spec(
    '/$name/UpdateComment',
    connect.StreamType.unary,
    mediatagcommentv1comment.UpdateCommentRequest.new,
    mediatagcommentv1comment.UpdateCommentResponse.new,
  );

  /// 대상을 뒤에 이어 붙인다. 답글 · 같은 대상 두 번은 InvalidArgument.
  static const addCommentTargets = connect.Spec(
    '/$name/AddCommentTargets',
    connect.StreamType.unary,
    mediatagcommentv1comment.AddCommentTargetsRequest.new,
    mediatagcommentv1comment.AddCommentTargetsResponse.new,
  );

  /// 대상을 번호(CommentTarget.target_id)로 뺀다. 이 코멘트의 대상이 아닌 번호가 하나라도 있으면 InvalidArgument(아무것도 안 뺌).
  static const removeCommentTargets = connect.Spec(
    '/$name/RemoveCommentTargets',
    connect.StreamType.unary,
    mediatagcommentv1comment.RemoveCommentTargetsRequest.new,
    mediatagcommentv1comment.RemoveCommentTargetsResponse.new,
  );

  /// 코멘트 한 건(답글 · 녹화 대기 · 지운 코멘트도). 없으면 NotFound. placements는 비어 있다(ListComments include_placements로).
  static const getComment = connect.Spec(
    '/$name/GetComment',
    connect.StreamType.unary,
    mediatagcommentv1comment.GetCommentRequest.new,
    mediatagcommentv1comment.GetCommentResponse.new,
  );

  /// 조건(모두 AND): 작업 · 패스(대상 기준) · 대상(에셋 · 클립 · 검사 행 · 코멘트) · 답글(comment_id). 조건이 없으면 전체.
  /// 답글이 아닌 원 코멘트만 준다(답글은 comment_id로, 오래된 것 먼저). 원 코멘트는 최신 먼저. 녹화 대기는 include_pending일 때만.
  static const listComments = connect.Spec(
    '/$name/ListComments',
    connect.StreamType.unary,
    mediatagcommentv1comment.ListCommentsRequest.new,
    mediatagcommentv1comment.ListCommentsResponse.new,
  );

  /// 코멘트를 지운다. 답글이 있거나 다른 코멘트의 대상이면 행을 남기고 deleted_at을 채운 뒤 글 · 녹화 연결을 비운다. 녹화 에셋은 남는다.
  /// AssetService DeleteAsset · DetachAsset은 코멘트가 쓰는 녹화면 FailedPrecondition이다.
  static const deleteComment = connect.Spec(
    '/$name/DeleteComment',
    connect.StreamType.unary,
    mediatagcommentv1comment.DeleteCommentRequest.new,
    mediatagcommentv1comment.DeleteCommentResponse.new,
  );
}
