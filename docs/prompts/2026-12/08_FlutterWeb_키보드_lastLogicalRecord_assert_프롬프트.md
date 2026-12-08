# Flutter Web 키보드 lastLogicalRecord assert 완화

## 목표
Chrome debug에서 `keyboard_binding.dart:519 lastLogicalRecord == null` assertion으로 멈추는 현상을 앱 쪽에서 줄인다. 코멘트 입력·한/영(CapsLock) 전환 후에도 키보드 이벤트가 엔진 assert에 걸리지 않게 한다.

## 먼저 읽을 것
- 터미널 스택: `lib/_engine/engine/keyboard_binding.dart` `_handleEvent` assert `lastLogicalRecord == null`
- Flutter SDK `keyboard_binding.dart` CapsLock(darwin) 분기: keydown/keyup 모두 down으로 보고 `Future.delayed(Duration.zero)`로만 record를 지움
- `web/index.html`
- `lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart`

## 현재 상태
- assert는 `type == down`인데 `_pressingRecords[physicalKey]`가 이미 있을 때 실패한다.
- macOS/iOS Web에서 CapsLock(한국어 키보드 한/영과 동일 코드인 경우 포함)은 엔진이 두 이벤트를 모두 down으로 처리하고, 이전 record 제거를 비동기로만 한다. 같은 눌림의 keyup이 Timer(0)보다 먼저 오면 assert가 난다.
- 앱 비즈니스 로직 버그가 아니라 Flutter Web 엔진 debug assert다. release/profile에서는 assert가 빠져 overwrite로 넘어간다.
- 엔진 소스는 프로젝트에서 고치지 않는다.

## 바꿀 것
- `web/index.html`: Flutter `KeyboardBinding`보다 먼저 window capture 리스너를 등록해 `code === 'CapsLock'`인 keydown/keyup에 `stopImmediatePropagation()`을 호출한다. OS/IME 한/영 전환은 막고 Flutter 엔진 record만 건드리지 않게 한다.
- `text_screen_comment_dialog.dart`: Web에서 다이얼로그를 열기 전에 `FocusManager.instance.primaryFocus?.unfocus()`로 포커스를 비운다. (`HardwareKeyboard.clearState`는 testing-only라 쓰지 않는다.)

## 복잡한 코드 제거 및 금지
- 새 추상 계층·헬퍼 클래스·패키지를 만들지 않는다.
- Flutter SDK/`flutter_web_sdk` 파일을 프로젝트에 복사하거나 패치 스크립트로 고치지 않는다.
- 키보드 이벤트 전체를 가로채지 않는다. CapsLock만 막는다.
- 요청 밖 리팩터·이름 정리·스타일 통일을 하지 않는다.
- 새 상태관리·디자인 시스템을 도입하지 않는다.

## 완료 확인
- `./scripts/agent_check.sh`가 실패하지 않는다.
- 「바꿀 것」밖 파일이 바뀌지 않았다.
- 「복잡한 코드 제거 및 금지」를 어기지 않았다.
- macOS Chrome debug에서 코멘트 다이얼로그 TextField에 한글/영문 전환 후 입력해도 `lastLogicalRecord == null` assert가 나지 않는다.
