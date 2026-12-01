# SimpleScreenCommentPanel 토글 제거

## 목표
`simple_screen_comment_panel.dart` 헤더에서 chevron 토글을 없애고 title과 「코멘트 달기」버튼만 남긴다. 목록은 항상 표시한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/screen_comment/simple_screen_comment_panel.dart`
4. 없음

## 현재 상태
- 헤더에 chevron `IconButton`과 `_isOpen`으로 목록·버튼을 접었다 펼친다.

## 바꿀 것
1. `_isOpen`, `_didTapToggle`, chevron `IconButton` 제거
2. 헤더 `Row`: `Expanded(title)` + `showsComposeButton`일 때 「코멘트 달기」
3. 목록을 `_isOpen` 조건 없이 항상 렌더 (`listHeight` / `Expanded` 로직 유지)
4. `reloadCount`용 `StatefulWidget`/`didUpdateWidget`은 유지

## 유지할 것
- 수정·삭제·작성 동작, `listHeight`, 호출처(작업 상세·에셋·관리)

## 이번 작업에서 만들지 않음
- 호출처 레이아웃 변경, STT·재생 등 다른 코멘트 UX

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
- 헤더에 chevron 없음, title·버튼·목록 항상 보임
