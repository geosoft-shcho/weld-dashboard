# 타임라인 코멘트 origin 색 구분

## 목표
멀티모달 타임라인의 깃발·다이아몬드가 ListComments `origin`(및 AUTO일 때 `updated_by`)에 따라 **색만** 다르게 보이게 한다. 표시 규칙은 기존 `originDisplayLabel`·`CommentOriginBadge`와 같다: 사람 / AI / AI · 사람 수정. unspecified는 기존 `COMMENT_MARK` 색을 유지한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/comment_board_marks.dart` — `CommentBoardMark` · `commentBoardMarksFromComments`
4. `lib/src/presentation/features/video_multimodal/widgets/comment_board_mark_layer.dart` — 깃발·다이아몬드 색
5. `lib/src/domain/entities/screen_comment.dart` — `originDisplayLabel`
6. `lib/src/presentation/features/screen_comment/comment_origin_badge.dart` — 사람/AI/AI·사람 수정 색
7. `docs/guides/2026-12-14_태그 코멘트 변경 안내.md` §5

## 현재 상태
- ListComments → repository가 이미 `ScreenComment.origin`·`updatedByAccountId`를 채운다. `_loadCommentBoardMarks`는 `onTimeline` 한 번으로 `_boardComments`를 받는다.
- `commentBoardMarksFromComments`는 시점·clipId·툴팁만 넣고 **origin을 전달하지 않는다**.
- 깃발·다이아몬드는 전부 `MultimodalStudioPalette.COMMENT_MARK` / `COMMENT_MARK_SELECTED`.
- 사이드 목록·코멘트 관리는 이미 `CommentOriginBadge`로 origin을 표시한다(이번 범위 밖).

## 바꿀 것
1. `CommentBoardMark`에 `originDisplayLabel`(String, 기본 `''`)을 추가하고, `commentBoardMarksFromComments`에서 `comment.originDisplayLabel`을 넣는다.
2. `comment_board_mark_layer.dart`에서 깃발·다이아몬드 기본 색을 origin 라벨로 고른다. 색은 뱃지와 동일:
   - `사람` → `AppTheme.ACCENT_STEEL`
   - `AI` → `AppTheme.CHART_ROBOT`
   - `AI · 사람 수정` → `AppTheme.STATUS_WARN`
   - 그 외(빈 라벨·UNSPECIFIED) → 기존 `COMMENT_MARK`
3. 선택 강조는 기존처럼 `COMMENT_MARK_SELECTED`만 쓴다(origin과 무관).
4. `test/screen_comment_test.dart`의 보드 마크 매핑 테스트에 originDisplayLabel 전달을 최소로 추가/수정한다.

## 유지할 것
- 깃발/다이아몬드 분기(`boardClipIds` 유무), 탭·seek·사이드 연동
- `_loadCommentBoardMarks`의 ListComments 호출 방식(필터용 `origin` 파라미터 추가하지 않음 — 목록 전체 로드 유지)
- CreateComment / targets / placements 계약
- 사이드 목록·코멘트 관리 UI, 아이콘 형태 변경
- generated proto 직접 수정

## 이번 작업에서 만들지 않음
- origin별 다른 아이콘·형태
- 사이드/관리 화면 뱃지·필터 개편
- 새 팔레트 토큰·공용 색 헬퍼 추상 계층(뱃지 switch와 동일 매핑을 레이어에 최소로 둠)
- ListComments `origin` 필터로 타임라인 마커를 거르는 동작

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
- MANUAL 코멘트 마커 = 사람(STEEL) 색, AUTO 미수정 = AI(ROBOT) 색, AUTO+updated_by = WARN 색
- unspecified/라벨 없음 = 기존 COMMENT_MARK 노란색
- 깃발 vs 다이아몬드 배치·탭 동작은 이전과 동일
- 사이드 목록 UI는 이번 diff에 포함되지 않음
