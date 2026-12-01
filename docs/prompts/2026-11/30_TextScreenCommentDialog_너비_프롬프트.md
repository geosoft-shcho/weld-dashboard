# 텍스트 코멘트 다이얼로그 너비 확대

## 목표

`_TextScreenCommentDialog`의 입력 영역이 더 넓게 보이도록 content `SizedBox` 너비를 **420 → 720**으로 바꾼다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart`
4. 없음

## 현재 상태

- `text_screen_comment_dialog.dart` 132–133행: `ContentDialog` content가 `SizedBox(width: 420, …)`로 고정되어 있다.

## 바꿀 것

1. 같은 파일에서 `width: 420` → `width: 720`
2. `docs/2026-11-30/TextScreenCommentDialog_너비_프롬프트.md`에 이 프롬프트 저장 후 구현

## 유지할 것

- 제목·힌트·TextField·저장/취소 동작
- `PassContextBar` 등 다른 화면·위젯

## 이번 작업에서 만들지 않음

- 높이·maxLines·레이아웃 구조 변경
- 다른 코멘트 다이얼로그 수정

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
- 관련 테스트가 있으면 해당 경로로도 통과
- 코멘트 등록 다이얼로그 content 너비가 720으로 보임
