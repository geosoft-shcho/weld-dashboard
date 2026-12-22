# Stage bbox 대상별 시각 표시

## 목표
한 코멘트에 시각이 다른 bbox 대상이 여러 개 있으면, Stage는 각 bbox를 **그 대상의 시각**에만 보여 준다. 작업 1459 코멘트 378이라면 19237 클립에서 1.149s 부근에는 박스 1개(0.13, 0.27), 9.895s 부근에는 박스 2개(0.32, 0.23)·(0.69, 0.31)가 보인다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart` (`stageCommentBoxesFromComments`, `_placementRangeForClip`, `_boxLocators`)
4. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart` (`stageCommentBoxesForClip`, `_timelineClip`)
5. `lib/src/presentation/features/video_multimodal/timeline_clip_helpers.dart` (`clipPlaybackInputFrom`)
6. `lib/src/domain/clip_file_position.dart` (`playheadSecondsFromFilePosition`)
7. `protos/mediatag/comment/v1/comment.proto` (`CommentTarget`, `CommentPlacement`, `ClipRange`는 요청 전용이고 서버가 asset(파일 축)으로 저장)
8. `test/screen_comment_test.dart` (`stageCommentBoxesFromComments` 테스트)

## 현재 상태
- `comment_board_marks.dart` `stageCommentBoxesFromComments`: 코멘트마다 `_placementRangeForClip`으로 그 클립의 **첫 placement** 구간 하나만 구한다. playhead가 그 구간 ±1초 안이면 `_boxLocators`가 모은 locator를 **모두** 그리고, 박스의 `playheadSeconds`도 첫 placement 시각이다.
- `CommentPlacement`에는 대상 번호가 없다. placement와 대상을 직접 짝지을 수 없다.
- 서버 응답의 bbox 대상은 `asset` 종류이고 `startNs`·`endNs`는 파일 축 시각이다. 타임라인 시각은 클립의 `startNs`·`sourceStartNs`·속도로 바꿔야 한다(`playheadSecondsFromFilePosition`).
- 코멘트 378(ListComments job 1459, includePlacements) 실제 값:
  - 대상: asset 25885 1.149s 박스A, asset 25885 9.895s 박스B, asset 25887 9.895s 박스 없음, asset 25885 9.895s 박스C, job 1459
  - placements: 19237 1.149s, 19237 9.895s, 19239 9.895s, 19237 9.895s
- 브라우저 확인: 19237 Stage에서 00:01~00:03에 A·B·C 세 박스가 보이고, 00:10 부근에는 박스가 없다.
- `video_multimodal_view_model.dart` `stageCommentBoxesForClip(clipId)`: `clipId`와 `playheadSeconds`만 넘긴다.

## 바꿀 것
1. `comment_board_marks.dart` `stageCommentBoxesFromComments`
   - `clipId` 인자를 `TimelineClip clip`으로 바꾼다.
   - 코멘트에 이 클립의 placement가 하나도 없으면 지금처럼 건너뛴다.
   - locator가 있는 대상마다 타임라인 시각을 구한다.
     - `asset` 대상: `assetId`가 `clip.assetId`와 다르면 건너뛴다. `startNs`·`endNs`(파일 축)를 `playheadSecondsFromFilePosition(clip: clipPlaybackInputFrom(clip), fileSeconds: 파일 시작 + 대상 시각)`으로 타임라인 초로 바꾼다.
     - `clipRange` 대상: `clipId`가 `clip.clipId`와 다르면 건너뛴다. `startNs`·`endNs`를 그대로 타임라인 초로 쓴다.
     - 시각(`startNs`)이 없거나 변환이 안 되면 그 대상은 그리지 않는다.
   - playhead가 **그 대상의** 구간 ±`toleranceSeconds` 안일 때만 박스를 넣고, 박스 `playheadSeconds`는 그 대상의 시작 초로 둔다.
   - 쓰이지 않게 된 `_placementRangeForClip`을 지우고, `_boxLocators`는 대상별 계산에 맞게 정리한다(새 헬퍼 계층을 만들지 않는다).
2. `video_multimodal_view_model.dart` `stageCommentBoxesForClip`: `_timelineClip(clipId)`로 클립을 찾아 넘긴다. 클립이 없으면 서버 박스는 비우고 pending 박스만 돌려준다.
3. `test/screen_comment_test.dart`
   - 기존 두 `stageCommentBoxesFromComments` 테스트를 새 인자(`TimelineClip`)에 맞춘다. 박스 대상에 시각을 넣는다.
   - 코멘트 378 배치를 그대로 옮긴 테스트를 더한다: 19237 클립에서 1.149s는 박스A만, 9.895s는 박스B·C만, 5s는 없음. 19239 클립(asset 25887)은 locator가 없어 없음.

## 유지할 것
- placements가 없는 코멘트는 Stage에 그리지 않는 계약
- 허용 오차 기본값 1초, 라벨 문구(`labelTextOf`), `commentId`
- pending 박스(`pendingStageCommentBoxesForClip`) 동작
- 타임라인 깃발·마름모(`commentBoardMarksFromComments`) 동작
- 생성 proto, `.env`, 요청 없는 커밋

## 이번 작업에서 만들지 않음
- 서버에 placement별 대상 번호를 요청하거나 proto를 바꾸는 작업
- 마름모 클릭 시 대상별 시각으로 이동하는 동작 변경
- 코멘트 목록 재생 버튼(asset 대상 재생) 변경
- 새 상태관리, 카드 UI, 시각 변환용 별도 추상 계층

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh test/screen_comment_test.dart` 통과
- 브라우저 `#/history/detail/1459/multimodal`에서 19237 클립 1.149s 부근 Stage에 박스 1개, 9.895s 부근에 박스 2개가 보인다
- 00:05 부근에는 코멘트 378 박스가 없다
