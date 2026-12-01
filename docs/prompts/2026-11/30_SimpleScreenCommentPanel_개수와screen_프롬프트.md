# SimpleScreenCommentPanel 개수 표시 · 글 다이얼로그 screen 수정

## 목표
제목 옆에 코멘트 개수를 보이고, 「코멘트 달기」로 연 글 다이얼로그에 현재 화면(예: 작업 상세면 `job`)이 맞게 나오도록 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/screen_comment/simple_screen_comment_panel.dart`
4. `lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart`
5. `lib/src/presentation/features/screen_comment/screen_comment_session.dart`

## 현재 상태
- 헤더는 title과 「코멘트 달기」만 있다. 개수 없음.
- 셸 「코멘트」는 `didSyncFromCoordinator` 후 다이얼로그를 연다.
- 패널 「코멘트 달기」는 sync 없이 다이얼로그를 연다. Binder가 없는 작업 상세 등에서는 `_screen`이 기본값 `collection`으로 남을 수 있다.

## 바꿀 것
1. title 옆에 로드된 코멘트 개수 표시 (`comments.length`).
2. `showTextScreenCommentDialog` 진입 시 `AppCoordinator`가 있으면 `didSyncFromCoordinator`를 호출한 뒤 연다. Binder가 있으면 기존처럼 sync는 no-op.

## 유지할 것
- Binder가 있는 화면의 screen/job/pass/context
- CreateComment·목록·수정·삭제 동작

## 이번 작업에서 만들지 않음
- 작업 상세에 Binder 추가, context 줄 쌓기, 레이아웃 대개편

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
- title 옆에 개수 보임
- 작업 상세에서 코멘트 달기 → 다이얼로그에 `job`(및 작업 id) 표시
