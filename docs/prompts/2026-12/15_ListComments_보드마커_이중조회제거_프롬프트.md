# ListComments 보드 마커 이중 조회 제거

## 목표
코멘트 등록·타임라인 갱신 시 `_loadCommentBoardMarks`가 `ListComments`를 두 번(onTimeline + labelValueIds) 부르지 않게 한다. 보드 깃발·◆는 `onTimeline` 한 번만으로 채운다.

## 먼저 읽을 것
1. `docs/prompts/2026-12/15_합성태그행제거_계약정렬_프롬프트.md`
2. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart` `_loadCommentBoardMarks`

## 현재 상태
- `_loadCommentBoardMarks`가 (1) `onTimeline: true` (2) `labelValueIds=판단 루트` 를 연속 호출한 뒤 merge한다.
- (2)는 합성「태그」행용으로 넣었고, 합성 행 제거 후에도 남아 코멘트 등록마다 중복 RPC가 나간다.
- 시점 없는 판단 코멘트는 마커를 못 만드므로 (2)만의 이득이 보드 마커에는 없다.

## 바꿀 것
1. `_loadCommentBoardMarks`: `ListComments(onTimeline, includePlacements)`만 호출. `labelValueIds` 조회·`_mergeScreenCommentsById`·보드 로드용 `_ensureLabels` 제거.
2. 쓰이지 않게 된 `_mergeScreenCommentsById` 제거.

## 유지할 것
- CreateComment 등록 흐름, `didFinishScreenComment` → 보드 갱신
- `judgmentLabelRootValueIds` 도메인 헬퍼(다른 용도·테스트)
- GetTimeline 레거시 TAG 클립

## 이번 작업에서 만들지 않음
- 사이드 코멘트 목록 ListComments 변경
- pageSize/페이지네이션 개편

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과
- `_loadCommentBoardMarks` 경로에서 ListComments가 onTimeline 한 번만 나간다
