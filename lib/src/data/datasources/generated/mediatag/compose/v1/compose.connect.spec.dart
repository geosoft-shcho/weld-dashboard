//
//  Generated code. Do not modify.
//  source: mediatag/compose/v1/compose.proto
//

import "package:connectrpc/connect.dart" as connect;
import "compose.pb.dart" as mediatagcomposev1compose;

abstract final class MediaComposeService {
  /// Fully-qualified name of the MediaComposeService service.
  static const name = 'mediatag.compose.v1.MediaComposeService';

  /// 타임라인 + 전 트랙 + 클립(+ 클립이 가리키는 Asset)을 한 번에. 아직 편집 안 한 작업이면
  /// 빈 draft 타임라인을 준다(행은 만들지 않음). pass_id를 주면 그 패스 구간과 겹치는 클립만 준다.
  static const getTimeline = connect.Spec(
    '/$name/GetTimeline',
    connect.StreamType.unary,
    mediatagcomposev1compose.GetTimelineRequest.new,
    mediatagcomposev1compose.GetTimelineResponse.new,
  );

  static const listTimelines = connect.Spec(
    '/$name/ListTimelines',
    connect.StreamType.unary,
    mediatagcomposev1compose.ListTimelinesRequest.new,
    mediatagcomposev1compose.ListTimelinesResponse.new,
  );

  /// name, description
  static const updateTimeline = connect.Spec(
    '/$name/UpdateTimeline',
    connect.StreamType.unary,
    mediatagcomposev1compose.UpdateTimelineRequest.new,
    mediatagcomposev1compose.UpdateTimelineResponse.new,
  );

  /// 편집 초기화: 타임라인과 트랙·클립의 행을 실제로 지운다(되돌릴 수 없음. 작업·첨부는 그대로).
  static const deleteTimeline = connect.Spec(
    '/$name/DeleteTimeline',
    connect.StreamType.unary,
    mediatagcomposev1compose.DeleteTimelineRequest.new,
    mediatagcomposev1compose.DeleteTimelineResponse.new,
  );

  static const createTrack = connect.Spec(
    '/$name/CreateTrack',
    connect.StreamType.unary,
    mediatagcomposev1compose.CreateTrackRequest.new,
    mediatagcomposev1compose.CreateTrackResponse.new,
  );

  /// name, order, visible
  static const updateTrack = connect.Spec(
    '/$name/UpdateTrack',
    connect.StreamType.unary,
    mediatagcomposev1compose.UpdateTrackRequest.new,
    mediatagcomposev1compose.UpdateTrackResponse.new,
  );

  /// 행을 실제로 지운다(되돌릴 수 없음). 트랙의 클립도 함께 지워진다.
  static const deleteTrack = connect.Spec(
    '/$name/DeleteTrack',
    connect.StreamType.unary,
    mediatagcomposev1compose.DeleteTrackRequest.new,
    mediatagcomposev1compose.DeleteTrackResponse.new,
  );

  /// 같은 트랙의 클립과 구간이 겹쳐도 된다. source 구간이 Asset 길이를 넘으면 InvalidArgument. source.asset_id가 이 작업에
  /// 첨부되지 않았으면 같은 트랜잭션에서 작업 공용으로 첨부한다.
  static const createClip = connect.Spec(
    '/$name/CreateClip',
    connect.StreamType.unary,
    mediatagcomposev1compose.CreateClipRequest.new,
    mediatagcomposev1compose.CreateClipResponse.new,
  );

  /// 클립 하나. include_assets를 주면 그 클립이 가리키는 Asset도. 없으면 NOT_FOUND.
  static const getClip = connect.Spec(
    '/$name/GetClip',
    connect.StreamType.unary,
    mediatagcomposev1compose.GetClipRequest.new,
    mediatagcomposev1compose.GetClipResponse.new,
  );

  /// 오류 조건·자동 첨부는 CreateClip과 같다. 검수는 여기서 못 한다(ReviewClips) — 고쳐도 검수 상태는 그대로다.
  static const updateClip = connect.Spec(
    '/$name/UpdateClip',
    connect.StreamType.unary,
    mediatagcomposev1compose.UpdateClipRequest.new,
    mediatagcomposev1compose.UpdateClipResponse.new,
  );

  /// 행을 실제로 지운다(되돌릴 수 없음).
  static const deleteClip = connect.Spec(
    '/$name/DeleteClip',
    connect.StreamType.unary,
    mediatagcomposev1compose.DeleteClipRequest.new,
    mediatagcomposev1compose.DeleteClipResponse.new,
  );

  /// 도구가 만든 클립(provenance 있음)들의 검수를 켜거나 끈다. 한 트랜잭션 — 하나라도 걸리면 아무것도 안 바뀐다:
  /// 없는 번호 NOT_FOUND, provenance 없는 클립(사람이 놓은 것 · 파일만 놓은 자동 배치) INVALID_ARGUMENT(메시지에 번호).
  /// 켜면 reviewed_by = 부른 계정 · reviewed_at = 지금, 끄면 둘 다 비운다. 이미 같은 상태인 클립은 건드리지 않는다(처음 검수한 사람 유지).
  /// 클립의 updated_at · updated_by는 바뀌지 않는다 — 검수는 임베딩할 내용이 아니라 다시 임베딩하지 않는다.
  /// 고치면서 검수하려면 UpdateClip 뒤에 이것을 부른다. 검수 이력(켜고 끈 사람 · 시각)은 DB 변경 이력에 남는다.
  static const reviewClips = connect.Spec(
    '/$name/ReviewClips',
    connect.StreamType.unary,
    mediatagcomposev1compose.ReviewClipsRequest.new,
    mediatagcomposev1compose.ReviewClipsResponse.new,
  );
}
/// 라벨(통제 어휘). 모든 공사가 같이 쓴다. 쓰인 라벨은 deprecated로 숨기고, 안 쓰인 것만 지울 수 있다.
abstract final class LabelService {
  /// Fully-qualified name of the LabelService service.
  static const name = 'mediatag.compose.v1.LabelService';

  /// 라벨 전부. 라벨은 한 그루의 트리다: 상위가 없는 것(parent_value_id = 0)이 맨 위 분류(루트)이고 그 아래로 값이 달린다
  /// (에셋 트리와 같은 모양). 평평한 목록으로 주니 parent_value_id로 엮거나,
  /// 요청 parent_value_id로 한 단계씩 펼친다(0 = 맨 위부터, child_count가 0보다 크면 더 펼칠 수 있음).
  static const listLabels = connect.Spec(
    '/$name/ListLabels',
    connect.StreamType.unary,
    mediatagcomposev1compose.ListLabelsRequest.new,
    mediatagcomposev1compose.ListLabelsResponse.new,
  );

  /// 라벨을 만든다. name 필수. parent_value_id를 주면 그 아래에, 안 주면 맨 위 분류(루트)로 만든다.
  /// 같은 부모 아래 같은 이름(대소문자 · 띄어쓰기 무시, 숨긴 것 포함)이 있으면 AlreadyExists.
  static const createLabelValue = connect.Spec(
    '/$name/CreateLabelValue',
    connect.StreamType.unary,
    mediatagcomposev1compose.CreateLabelValueRequest.new,
    mediatagcomposev1compose.CreateLabelValueResponse.new,
  );

  /// name·deprecated·description·code·unit만 바꿀 수 있다. 이름을 바꿔도 Clip은 value_id로
  /// 가리키므로 따로 갱신할 게 없다. code는 비어 있을 때만 채울 수 있고(정한 뒤에는 못 바꾼다 — 내보낸 데이터의 열·값 이름이다),
  /// unit은 그 라벨을 쓰는 클립이 있으면 FailedPrecondition(이미 넣은 값의 뜻이 바뀐다).
  /// name은 만들 때와 같은 겹침 규칙(AlreadyExists).
  static const updateLabelValue = connect.Spec(
    '/$name/UpdateLabelValue',
    connect.StreamType.unary,
    mediatagcomposev1compose.UpdateLabelValueRequest.new,
    mediatagcomposev1compose.UpdateLabelValueResponse.new,
  );

  /// 라벨을 지운다(되돌릴 수 없음, delete 권한). 코멘트(지운 것 포함) · 클립이 쓰거나 하위 라벨이 있으면 FailedPrecondition —
  /// 그때는 deprecated로 숨긴다. 없으면 NotFound.
  static const deleteLabelValue = connect.Spec(
    '/$name/DeleteLabelValue',
    connect.StreamType.unary,
    mediatagcomposev1compose.DeleteLabelValueRequest.new,
    mediatagcomposev1compose.DeleteLabelValueResponse.new,
  );
}
