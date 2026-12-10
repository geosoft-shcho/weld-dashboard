# Stage 박스 우클릭/드래그 및 bbox·시간값 CreateComment 등록

## 목표
Flutter Web의 `<video>` 플랫폼 뷰 이벤트 가로채임과 Stage `clipId` 누락을 고쳐 우클릭 드래그 bbox가 시간값과 함께 `CreateComment`(`targets[0].clip_range.locator`)로 등록되고, 서버에서 읽은 bbox가 Stage 위에 표시되게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `web/index.html`
4. `lib/src/presentation/features/video_multimodal/widgets/multimodal_video_stage.dart`
5. `lib/src/presentation/features/video_multimodal/widgets/stub_video_comment_overlay.dart`
6. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart`
7. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart`
8. `lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart`
9. `docs/guides/2026-12-08_코멘트 대상 · 관계 · 클립 규칙 변경 안내.md` §4.1

## 현재 상태
- `web/index.html`: `flt-platform-view`와 `video`(controls=false)가 `pointer-events: auto`로 `flt-glass-pane` 위에 있어 우클릭/드래그가 `StubVideoCommentOverlay`로 전달되지 않음.
- `multimodal_video_stage.dart`: `_didCommitStubBox`·`_didCommentAtPlayhead`가 슬롯 `clipId` 대신 `viewModel.selectedClipId`를 넘김.
- `stub_video_comment_overlay.dart`: `event.buttons != kSecondaryMouseButton` 비교.
- `video_multimodal_view_model.dart`: `prepareStageBoxCommentContext`가 클립 구간 클램핑 없이 ns를 넣음. `_boardComments`의 `targets[0].asset.locator`를 Stage 박스로 표시하지 않고 빈 로컬 `_stubVideoCommentBoxes`만 사용.
- `text_screen_comment_dialog.dart`: `_contextHint()`에 bbox 영역 힌트 없음.

## 바꿀 것
1. `web/index.html`: `<head>`에 `flt-platform-view:has(video:not([controls])), flt-platform-view video:not([controls]) { pointer-events: none !important; }` 스타일 추가.
2. `multimodal_video_stage.dart`: `_player()`에 `required String clipId`(`video.attachmentId`) 전달, `_didCommitStubBox`·`_didCommentAtPlayhead`가 `clipId.isNotEmpty ? clipId : viewModel.selectedClipId` 사용, `stubCommentBoxes`에 해당 슬롯 `clipId`의 서버 bbox 전달.
3. `stub_video_comment_overlay.dart`: `(event.buttons & kSecondaryMouseButton) == 0` 비트마스크 판정.
4. `video_multimodal_view_model.dart`: `prepareStageBoxCommentContext`에서 `clipId`의 `[startNs, endNs]` 범위로 `timelineStartNs`/`timelineEndNs` 클램핑, `_boardComments`에서 현재 슬롯 `clipId`와 `playheadSeconds`(±1초 허용 또는 선택된 코멘트)의 `locator` 박스를 반환하는 `stageCommentBoxesForClip(String clipId)` 추가, 쓰이지 않는 `_stubVideoCommentBoxes`·`didAddStubVideoCommentBox` 제거.
5. `comment_board_marks.dart`: `stageCommentBoxesFromComments(...)` 순수 함수 추가.
6. `text_screen_comment_dialog.dart`: `_contextHint()`에 `session.takeTargets()`의 `clipRange.locator`가 있으면 `영역` 힌트 추가.
7. `test/screen_comment_test.dart`: Stage bbox `clip_range` + `locator` + 시간값 클램핑 및 서버 응답 `asset.locator` → Stage 박스 매핑 단위 테스트 추가.

## 유지할 것
- Chewie `MultimodalDesktopControls` 좌클릭 재생/정지·프로그레스 바·전체화면 동작
- Stage 짧은 우클릭 → 「코멘트 등록」 메뉴 → 시점 코멘트 등록 흐름
- 타임라인 눈금자/클립/차트 우클릭 CreateComment 흐름

## 이번 작업에서 만들지 않음
- 구간 드래그(시작≠끝) 영상 박스
- 새 추상 계층·위젯 분리

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- `./scripts/agent_check.sh test/screen_comment_test.dart` 통과
- 웹 Stage 영상 위에서 우클릭 드래그 시 박스 미리보기가 그려지고 다이얼로그가 열림
- `CreateComment` 요청의 `targets[0].clip_range`에 `clip_id`, `timeline_start_ns`(=`timeline_end_ns`), `locator:{x,y,width,height}`(0~1)가 들어감
- 등록·새로고침 후 해당 클립/시각에서 서버 `targets[0].asset.locator` 박스가 Stage 위에 보임
