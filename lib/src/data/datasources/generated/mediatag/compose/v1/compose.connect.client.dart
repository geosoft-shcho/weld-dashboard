//
//  Generated code. Do not modify.
//  source: mediatag/compose/v1/compose.proto
//

import "package:connectrpc/connect.dart" as connect;
import "compose.pb.dart" as mediatagcomposev1compose;
import "compose.connect.spec.dart" as specs;

extension type MediaComposeServiceClient (connect.Transport _transport) {
  /// 타임라인 + 전 트랙 + 클립(+ 클립이 가리키는 Asset)을 한 번에. 아직 편집 안 한 작업이면
  /// 빈 draft 타임라인을 준다(행은 만들지 않음). pass_id를 주면 그 패스 구간과 겹치는 클립만 준다.
  Future<mediatagcomposev1compose.GetTimelineResponse> getTimeline(
    mediatagcomposev1compose.GetTimelineRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.getTimeline,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<mediatagcomposev1compose.ListTimelinesResponse> listTimelines(
    mediatagcomposev1compose.ListTimelinesRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.listTimelines,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// name, description
  Future<mediatagcomposev1compose.UpdateTimelineResponse> updateTimeline(
    mediatagcomposev1compose.UpdateTimelineRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.updateTimeline,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 편집 초기화: 타임라인과 트랙·클립의 행을 실제로 지운다(되돌릴 수 없음. 작업·첨부는 그대로).
  Future<mediatagcomposev1compose.DeleteTimelineResponse> deleteTimeline(
    mediatagcomposev1compose.DeleteTimelineRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.deleteTimeline,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<mediatagcomposev1compose.CreateTrackResponse> createTrack(
    mediatagcomposev1compose.CreateTrackRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.createTrack,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// name, order, visible
  Future<mediatagcomposev1compose.UpdateTrackResponse> updateTrack(
    mediatagcomposev1compose.UpdateTrackRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.updateTrack,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 행을 실제로 지운다(되돌릴 수 없음). 트랙의 클립도 함께 지워진다.
  Future<mediatagcomposev1compose.DeleteTrackResponse> deleteTrack(
    mediatagcomposev1compose.DeleteTrackRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.deleteTrack,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 같은 트랙의 클립과 구간이 겹쳐도 된다. source 구간이 Asset 길이를 넘으면 InvalidArgument. source.asset_id가 이 작업에
  /// 첨부되지 않았으면 같은 트랜잭션에서 작업 공용으로 첨부한다.
  Future<mediatagcomposev1compose.CreateClipResponse> createClip(
    mediatagcomposev1compose.CreateClipRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.createClip,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 클립 하나. include_assets를 주면 그 클립이 가리키는 Asset도. 없으면 NOT_FOUND.
  Future<mediatagcomposev1compose.GetClipResponse> getClip(
    mediatagcomposev1compose.GetClipRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.getClip,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 오류 조건·자동 첨부는 CreateClip과 같다. 검수는 여기서 못 한다(ReviewClips) — 고쳐도 검수 상태는 그대로다.
  Future<mediatagcomposev1compose.UpdateClipResponse> updateClip(
    mediatagcomposev1compose.UpdateClipRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.updateClip,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 행을 실제로 지운다(되돌릴 수 없음).
  Future<mediatagcomposev1compose.DeleteClipResponse> deleteClip(
    mediatagcomposev1compose.DeleteClipRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.deleteClip,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 도구가 만든 클립(provenance 있음)들의 검수를 켜거나 끈다. 한 트랜잭션 — 하나라도 걸리면 아무것도 안 바뀐다:
  /// 없는 번호 NOT_FOUND, provenance 없는 클립(사람이 놓은 것 · 파일만 놓은 자동 배치) INVALID_ARGUMENT(메시지에 번호).
  /// 켜면 reviewed_by = 부른 계정 · reviewed_at = 지금, 끄면 둘 다 비운다. 이미 같은 상태인 클립은 건드리지 않는다(처음 검수한 사람 유지).
  /// 클립의 updated_at · updated_by는 바뀌지 않는다 — 검수는 임베딩할 내용이 아니라 다시 임베딩하지 않는다.
  /// 고치면서 검수하려면 UpdateClip 뒤에 이것을 부른다. 검수 이력(켜고 끈 사람 · 시각)은 DB 변경 이력에 남는다.
  Future<mediatagcomposev1compose.ReviewClipsResponse> reviewClips(
    mediatagcomposev1compose.ReviewClipsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.MediaComposeService.reviewClips,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
/// 라벨(통제 어휘). 모든 공사가 같이 쓴다. 쓰인 라벨은 deprecated로 숨기고, 안 쓰인 것만 지울 수 있다.
extension type LabelServiceClient (connect.Transport _transport) {
  /// 라벨 전부. 라벨은 한 그루의 트리다: 상위가 없는 것(parent_value_id = 0)이 맨 위 분류(루트)이고 그 아래로 값이 달린다
  /// (에셋 트리와 같은 모양). 평평한 목록으로 주니 parent_value_id로 엮거나,
  /// 요청 parent_value_id로 한 단계씩 펼친다(0 = 맨 위부터, child_count가 0보다 크면 더 펼칠 수 있음).
  Future<mediatagcomposev1compose.ListLabelsResponse> listLabels(
    mediatagcomposev1compose.ListLabelsRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.LabelService.listLabels,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 라벨을 만든다. name 필수. parent_value_id를 주면 그 아래에, 안 주면 맨 위 분류(루트)로 만든다.
  /// 같은 부모 아래 같은 이름(대소문자 · 띄어쓰기 무시, 숨긴 것 포함)이 있으면 AlreadyExists.
  Future<mediatagcomposev1compose.CreateLabelValueResponse> createLabelValue(
    mediatagcomposev1compose.CreateLabelValueRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.LabelService.createLabelValue,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// name·deprecated·description·code·unit만 바꿀 수 있다. 이름을 바꿔도 Clip은 value_id로
  /// 가리키므로 따로 갱신할 게 없다. code는 비어 있을 때만 채울 수 있고(정한 뒤에는 못 바꾼다 — 내보낸 데이터의 열·값 이름이다),
  /// unit은 그 라벨을 쓰는 클립이 있으면 FailedPrecondition(이미 넣은 값의 뜻이 바뀐다).
  /// name은 만들 때와 같은 겹침 규칙(AlreadyExists).
  Future<mediatagcomposev1compose.UpdateLabelValueResponse> updateLabelValue(
    mediatagcomposev1compose.UpdateLabelValueRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.LabelService.updateLabelValue,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  /// 라벨을 지운다(되돌릴 수 없음, delete 권한). 코멘트(지운 것 포함) · 클립이 쓰거나 하위 라벨이 있으면 FailedPrecondition —
  /// 그때는 deprecated로 숨긴다. 없으면 NotFound.
  Future<mediatagcomposev1compose.DeleteLabelValueResponse> deleteLabelValue(
    mediatagcomposev1compose.DeleteLabelValueRequest input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.LabelService.deleteLabelValue,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
