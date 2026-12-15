# Stage bbox — placements 구간만 표시

## 목표

서버 계약상 멀티모달 표시는 placements의 타임라인 자리로 그린다. Stage bbox는 해당 clip의 placement 구간에 playhead가 있을 때만 그리고, selectedCommentId로 구간 밖 표시를 우회하던 분기를 제거한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart`
4. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart` (`stageCommentBoxesForClip`)
5. `docs/guides/2026-12-08_코멘트 대상 · 관계 · 클립 규칙 변경 안내.md` (placements 표시)

## 현재 상태

- `stageCommentBoxesFromComments`는 `_commentClipRangeNs`(placement 우선, 없으면 target/context 폴백)로 시간을 잡음
- `selectedCommentId` 일치 시 시간 필터를 건너뛰어 placement 밖에서도 bbox 유지

## 바꿀 것

1. `stageCommentBoxesFromComments`
   - 해당 `clipId`의 `placements` 항목이 없으면 bbox 후보에서 제외
   - playhead가 `[timelineStartNs, timelineEndNs]` ± `toleranceSeconds` 밖이면 제외
   - `isSelected` 시간 우회 제거 (`selectedCommentId` 인자 제거)
2. `stageCommentBoxesForClip`에서 불필요해진 selected 전달 제거

## 유지할 것

- locator로 박스 좌표 추출
- `toleranceSeconds` 기본 1.0
- CreateComment / ListComments 호출
- 보드 마커 알고리즘

## 이번 작업에서 만들지 않음

- 보드 마커 알고리즘 변경
- 서버 API 변경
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
- placement 점 구간: playhead가 ±1초 밖이면 bbox 없음 (선택돼 있어도)
- 해당 clip placement 없으면 bbox 없음
