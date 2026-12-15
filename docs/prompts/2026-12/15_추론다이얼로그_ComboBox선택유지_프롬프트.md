# 추론 다이얼로그 ComboBox 선택 시 닫힘 수정

## 목표
추론 모델/작업 도구 다이얼로그에서 **도구(모델)·클립 ComboBox 항목을 골라도 다이얼로그가 유지**되고, 닫기는 **취소** 또는 **실행**만으로 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. [`lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart`](lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart) `showMultimodalInferencePicker`, `_InferencePickerDialog`
4. 없음 (계약 변경 없음)

## 현재 상태
- [`multimodal_dialogs.dart`](lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart) `showMultimodalInferencePicker`: Material `showDialog` 기본값 `barrierDismissible: true`.
- `_didSelectTool` / 클립 `onChanged`: `setState`만 하고 `Navigator.pop` 없음.
- `Navigator.pop`은 취소 버튼·`_startSelected`(실행)에서만 호출.
- Fluent `ComboBox`는 선택 시 `PopupRoute`에 `Navigator.pop`을 걸어 메뉴만 닫음. 메뉴가 다이얼로그 밖 배리어 위에 있으면, 같은 포인터 이벤트가 배리어로 관통되어 다이얼로그까지 닫힐 수 있음 (도구 목록에서 재현).

## 바꿀 것
1. `showMultimodalInferencePicker`의 `showDialog`에 `barrierDismissible: false`를 넣어, ComboBox 선택 클릭이 배리어로 관통해도 다이얼로그가 닫히지 않게 한다.
2. 확인 후 작업 프롬프트를 `docs/prompts/2026-12/15_추론다이얼로그_ComboBox선택유지_프롬프트.md`에 저장한 뒤 위만 구현한다.
3. `./scripts/agent_check.sh` 및 관련 시 `test/tool_run_test.dart` 실행.

## 유지할 것
- 도구·클립 ComboBox UI, 선택 상태, STT 시 음성 클립만, 실행 조건(둘 다 선택).
- `didStartInference(clipId:)` MANUAL clip StartRun 경로.
- 취소·실행 버튼으로만 의도적 닫기.

## 이번 작업에서 만들지 않음
- ComboBox → ListTile/Flyout 교체, 다른 다이얼로그 barrier 일괄 변경, ViewModel/API 변경.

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh test/tool_run_test.dart` 통과
- 도구 ComboBox에서 항목 선택 후 다이얼로그가 열린 채로 선택값이 반영된다
- 클립 ComboBox 선택 후에도 다이얼로그가 유지된다
- 바깥(배리어) 탭으로는 닫히지 않고, 취소·실행으로만 닫힌다

## 구현 포인트
[`showMultimodalInferencePicker`](lib/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart):

```dart
return showDialog<void>(
  context: context,
  barrierDismissible: false,
  builder: (dialogContext) {
    return _InferencePickerDialog(viewModel: viewModel);
  },
);
```
