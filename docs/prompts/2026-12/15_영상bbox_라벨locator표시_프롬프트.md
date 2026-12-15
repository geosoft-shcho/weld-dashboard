# 영상 bbox — 라벨·locator·commentId 표시

## 목표

영상 위 StubVideoCommentBox에 commentId·라벨명·locator 좌표를 실어, CustomPaint 옆에 짧은 텍스트로 표시한다. 라벨명은 기존 labelRoots 조회로 해석한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart` (`StubVideoCommentBox`, `stageCommentBoxesFromComments`)
4. `lib/src/presentation/features/video_multimodal/widgets/stub_video_comment_overlay.dart`
5. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart` (`stageCommentBoxesForClip`, `_labelName` / `labelPathFrom`)

## 현재 상태

- bbox는 `_boardComments` → `stageCommentBoxesFromComments` → `StubVideoCommentBox(left/top/width/height/playheadSeconds)`만 가짐
- `_StubCommentPainter`는 stroke rect + 상단 마름모만 그림
- 코멘트 `labelValueId`·`commentId`는 엔티티에 있으나 박스로 전달되지 않음
- 라벨 표시명은 사이드 목록과 같이 `labelRoots` + `labelPathFrom` 패턴이 이미 있음

## 바꿀 것

1. `comment_board_marks.dart`
   - `StubVideoCommentBox`에 `commentId`, `labelText` 필드 추가(기본 `''`)
   - `stageCommentBoxesFromComments`에 `String Function(String labelValueId)? labelTextOf`로 라벨 문자열을 넣고, `commentId`·locator는 기존 좌표 유지
2. `video_multimodal_view_model.dart` `stageCommentBoxesForClip`: `labelPathFrom`/`labelNameFrom`으로 `labelText` 채움
3. `stub_video_comment_overlay.dart` painter: 각 박스마다 캡션
   - 1줄: 라벨 (`labelText`)
   - 2줄: 코멘트 `#{commentId}`
   - 3줄: `x=.. y=.. w=.. h=..` (locator)
   - 배경은 짧은 반투명 칩(기존 palette 색)으로 가독성만 확보. 새 디자인 시스템/카드 UI 도입 없음

## 유지할 것

- 박스 필터(클립·playhead±1초·선택 코멘트)
- 우클릭 드래그 등록·`prepareStageBoxCommentContext` 흐름
- pose `VideoFrameMarkLayer`와 분리

## 이번 작업에서 만들지 않음

- 타임라인 보드 마름모/깃발 캡션 변경
- 라벨 API·엔티티 필드 추가
- 커밋·푸시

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
- playhead가 locator 코멘트 시각 근처일 때 영상 위 rect 옆에 라벨명·commentId·locator 좌표가 보임
- 라벨 없는 코멘트는 `라벨 없음` + id + locator
- 드래그 draft는 기존처럼 rect만
