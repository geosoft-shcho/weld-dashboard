# 보드 마커 placements 구간·마름모

## 목표

asset·clip·clip_range 코멘트의 타임라인 표시를 `comment.placements` 기준으로 맞춘다. placement마다 클립 바 마름모를 두고, 구간이면 밴드+시작 마름모로 길이를 보이게 한다. timeline 대상은 기존처럼 눈금자 깃발이다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `docs/guides/2026-12-08_코멘트 대상 · 관계 · 클립 규칙 변경 안내.md` §4·§4.1
4. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart`
5. `lib/src/presentation/features/video_multimodal/widgets/comment_board_mark_layer.dart`

## 바꿀 것

1. `CommentBoardMark`에 `endSeconds` 추가(기본=시작과 같으면 시점). 구간이면 `endSeconds > startSeconds`
2. `commentBoardMarksFromComments`: placements가 있으면 **각 placement**로 마크 생성(`clipId`, `timelineStartNs`→start, `timelineEndNs`→end, end&lt;start면 start). placements 없으면 기존 targets/playhead 폴백(시점, end=start)
3. 툴팁: 구간이면 시작~끝 시각 표기
4. `buildCommentClipDiamondWidgets`: 구간이면 클립 바 위 반투명 밴드 + 시작(클램프) 마름모. 시점이면 마름모만
5. 깃발 레이어: clip이 보드에 없으면 시작 시각 깃발(기존). 구간 깃발 밴드는 넣지 않음
6. 관련 테스트(`screen_comment_test` 보드 마크)를 placement 다중·구간에 맞게 수정·추가

## 유지할 것

- Stage bbox `stageCommentBoxesFromComments` placements 구간 필터
- `ListComments(onTimeline, includePlacements)` 로드
- timeline 대상 → 깃발, clip 있는 placement → 마름모 구분
- 탭 시 `didSelectCommentBoardMark`(시작 시각 seek)

## 이번 작업에서 만들지 않음

- 구간 매 초마다 마름모 나열
- 판단 `label_value_ids` 전용 태그 행 재도입
- run_id/GetRun UI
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

- `./scripts/agent_check.sh` (+ `test/screen_comment_test.dart` 관련) 통과
- placement 구간 코멘트는 해당 클립 바에 밴드+마름모
- placement가 여러 클립이면 클립마다 마름모
- timeline만 있는 코멘트는 눈금자 깃발
