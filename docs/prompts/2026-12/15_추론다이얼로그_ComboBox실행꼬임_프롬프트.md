# 추론 다이얼로그 ComboBox 실행 시 꼬임 수정

## 목표
도구·클립을 고른 뒤 **실행**(또는 취소)하면 다이얼로그가 한 번에 닫히고, 클립 ComboBox 팝업이 남거나 다시 열리거나 선택이 꼬이지 않게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. [`lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart`](lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart) `_InferencePickerDialog`
4. 없음

## 현재 상태
- `showDialog`와 Fluent `ComboBox`가 같은 Navigator를 씀. ComboBox 메뉴는 `PopupRoute`, 다이얼로그는 `DialogRoute`.
- `_startSelected` / 취소의 `Navigator.pop`이 맨 위 라우트만 닫음. 메뉴가 남아 있으면 팝업만 닫히고 다이얼로그는 유지되거나 클립 ComboBox가 다시 열린 것처럼 보임.

## 바꿀 것
1. `_closePickerAfterCombos`: unfocus → `popUntil(DialogRoute)` → 다음 프레임에서 afterClose + 다이얼로그 pop
2. 실행·취소가 위 헬퍼 사용
3. 클립 ComboBox에 `ValueKey('inference-clip-$_selectedToolId')`
4. `./scripts/agent_check.sh` (+ `test/tool_run_test.dart`)

## 유지할 것
- `barrierDismissible: false`, 도구/클립 ComboBox UI·실행 조건, StartRun 경로

## 이번 작업에서 만들지 않음
- ComboBox→ListTile 교체, 다른 다이얼로그 일괄 수정, ViewModel 변경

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
- 도구·클립 선택 후 실행 시 다이얼로그가 바로 닫히고 클립 ComboBox가 다시 열리지 않는다
- 취소도 팝업 잔여 없이 닫힌다
- 도구 변경 후 클립 ComboBox 선택이 이전 도구 상태와 꼬이지 않는다
