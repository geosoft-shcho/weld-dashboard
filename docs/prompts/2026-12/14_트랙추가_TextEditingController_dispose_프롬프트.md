# 트랙 추가 TextEditingController dispose 수정

## 목표
트랙 추가(·이름 수정) 시 `TextEditingController was used after being disposed` / 연쇄 GlobalKey·build scope 오류가 나지 않게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/widgets/timeline_board_track_labels.dart` `_showTrackNameDialog` (~399)
4. 계약·화면안: 없음

## 현재 상태
```dart
final controller = TextEditingController(text: initialName);
final name = await showDialog<String>(... TextField(controller: controller) ...);
controller.dispose(); // showDialog 반환 직후
return name;
```

- `Navigator.pop` 직후에도 다이얼로그 라우트 퇴장 애니메이션이 남고, 트랙 추가 성공 시 VM `notifyListeners`로 부모(합성 태그 행 포함)가 다시 그려진다.
- 아직 트리에 남은 `TextField`가 disposed controller에 listener를 붙이려다 assertion → Duplicate GlobalKey 등 연쇄 오류.

## 바꿀 것
1. `timeline_board_track_labels.dart`
   - `_showTrackNameDialog`의 builder를 **StatefulWidget**으로 바꾼다(파일 하단 private 위젯).
   - `TextEditingController`는 `initState`에서 만들고 `State.dispose`에서만 해제한다.
   - `showDialog` 반환 직후 `controller.dispose()` 호출을 제거한다.
   - 기존 API(`title` / `confirmLabel` / `initialName` / `fieldKey`)와 `WaveformMaterialScope` + `AlertDialog` 구조는 유지한다.

## 유지할 것
- `_showCreateTrackDialog` / `_showRenameTrackDialog` 호출 흐름
- `didSubmitNewTimelineTrack` / `didSubmitTimelineTrackName`
- LayoutBuilder 폭 클램프, 합성 태그 행 로직(이번 버그와 무관하면 손대지 않음)

## 이번 작업에서 만들지 않음
- 트랙 CRUD UX 개편, Fluent 다이얼로그 전환
- multimodal_dialogs 전면 통일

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과
- 트랙 추가 → 이름 입력 → 추가 후에도 dispose assertion / Duplicate GlobalKey 없음
- 트랙 이름 수정도 동일
