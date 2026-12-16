# origin 전용 색 상수 통일

## 목표
코멘트 출처(사람 / AI / AI · 사람 수정) 표시 색을 **origin 전용 상수**로 두고, 뱃지·타임라인 깃발·다이아몬드가 같은 색을 쓴다. `AppTheme.ACCENT_STEEL`·`AppTheme.CHART_ROBOT`(이름·값)는 origin에 쓰지 않는다. 색값은 멀티모달 타임라인 클립/에셋 팔레트(GRAPE·PLUM·KALE·PERSIMMON·CANTELOUPE·TAG_BLUE·COMMENT_MARK 등)와 겹치지 않게 고른다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/core/themes/app_theme.dart`
4. `lib/src/presentation/features/screen_comment/comment_origin_badge.dart`
5. `lib/src/presentation/features/video_multimodal/widgets/comment_board_mark_layer.dart`
6. `lib/src/presentation/features/video_multimodal/widgets/multimodal_studio_palette.dart`

## 현재 상태
- `CommentOriginBadge`: 사람→`ACCENT_STEEL`, AI→`CHART_ROBOT`, AI·사람 수정→`STATUS_WARN`
- `_commentMarkColor`: 동일 매핑(타임라인 마커)
- 사이드 목록·코멘트 상세·심플 패널·코멘트 관리는 `CommentOriginBadge`만 사용

## 색 결정 (확정)
타임라인 에셋·재생헤드·기존 마커와 다른 계열:

| 상수 | 라벨 | 헥스 | 이유 |
|------|------|------|------|
| `ORIGIN_MANUAL` | 사람 | `#FDE047` | 레몬 노랑. CANTELOUPE·STATUS_WARN·COMMENT_MARK 호박·금노랑과 구분 |
| `ORIGIN_AUTO` | AI | `#E879F9` | fuchsia. CHART_ROBOT 라벤더·PLUM 마젠타와 구분 |
| `ORIGIN_AUTO_EDITED` | AI · 사람 수정 | `#D4533A` | 코랄 오렌지(저조도). 초록·파랑·틸·CANTELOUPE와 구분 |

빈 라벨·unknown: 뱃지는 기존처럼 shrink / `STATUS_OFF` 테두리 패턴 유지. 타임라인 마커 unspecified는 기존 `COMMENT_MARK` 유지.

## 바꿀 것
1. `app_theme.dart`: 위 세 상수 추가. `commentOriginColor(String label)` static으로 `originDisplayLabel` → Color 매핑(빈·미지 → null 또는 호출부가 폴백).
2. `comment_origin_badge.dart`: switch를 `AppTheme.commentOriginColor` / 상수만 쓰게 교체. `ACCENT_STEEL`·`CHART_ROBOT`·`STATUS_WARN` origin 분기 제거.
3. `comment_board_mark_layer.dart`: `_commentMarkColor`가 `AppTheme.commentOriginColor`를 쓰고, null이면 `COMMENT_MARK`. 로컬 라벨 switch 중복 제거.
4. origin 색을 직접 쓰던 다른 분기 있으면 동일 API로 맞춤(현재는 뱃지·마커만).

## 유지할 것
- `originDisplayLabel` 문자열 규칙
- 깃발/다이아몬드 배치·탭, 사이드 `selectedCommentId`
- `ACCENT_STEEL`·`CHART_ROBOT`의 **다른 용도**(선택·차트·STT 등)는 그대로
- MultimodalStudioPalette 에셋 색

## 이번 작업에서 만들지 않음
- origin별 아이콘 변경
- 새 디자인 시스템·공용 색 패키지 계층
- 타임라인 클립 바 색 변경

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
- origin 표기 UI(뱃지·타임라인 마커)가 `ORIGIN_*`만 사용
- 코드에서 origin 분기에 `ACCENT_STEEL`·`CHART_ROBOT` 없음
- 사람=레몬 노랑, AI=푸크시아, AI·수정=코랄 오렌지로 뱃지와 마커 일치
