# LabelCommentComposer Fluent ComboBox·레이아웃

## 목표
공통 [`LabelCommentComposer`](lib/src/presentation/core/widgets/label_comment_composer.dart)가 코멘트 등록([text_screen_comment_dialog.dart](lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart))·수정([edit_screen_comment_dialog.dart](lib/src/presentation/features/screen_comment/edit_screen_comment_dialog.dart))과 같은 Fluent `ComboBox` 라벨 선택을 쓰고, 2단 레이아웃 간격·정렬을 읽기 쉽게 맞춘다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 클론 후 Intro)
3. [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart)
4. [text_screen_comment_dialog.dart](lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart) 라벨 Row (~410)
5. [edit_screen_comment_dialog.dart](lib/src/presentation/features/screen_comment/edit_screen_comment_dialog.dart) 라벨 ComboBox (~188)

## 현재 상태
- `LabelCommentComposer`: Material `DropdownButtonFormField` + `TextField` + `TextButton` (이미 라벨 선택 있음, Fluent가 아님)
- 등록/수정 다이얼로그: `Row(Text('라벨'), Expanded(ComboBox<String>))` + 본문 `TextField`
- 호출부([comment_detail_screen](lib/src/presentation/features/screen_comment/comment_detail_screen.dart), [screen_comment_list](lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart), [ask_side_body](lib/src/presentation/features/video_multimodal/widgets/ask_side_body.dart)): `labelOptions` / `selectedLabelValueId` / `onLabelChanged` 이미 연결됨

## 바꿀 것
파일: [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart)만.

1. **라벨 선택**: Material `DropdownButtonFormField` 제거 → Fluent `ComboBox<String>`로 교체.
   - `Row`: `Text('라벨', fontSize: 12)` + `SizedBox(width: 8)` + `Expanded(ComboBox)`
   - items: `선택 안 함`(`''`) + `labelOptions` (`path`, deprecated면 `path (숨김)` — edit 다이얼로그와 동일)
   - `value`: 기존 `hasSelected` / `dropdownValue` 로직 유지
   - `onChanged`: `enabled`일 때만 `onLabelChanged`
2. **레이아웃**:
   ```
   [ 라벨 | ComboBox .................. ]
   간격 8
   [ TextField .................... | 제출 ]
   ```
   - 라벨 줄 ↔ 입력 줄 `SizedBox(height: 8)`
   - 입력 ↔ 버튼 `SizedBox(width: 8)`
   - `TextField`는 `WaveformMaterialScope` 유지 (등록/수정과 동일 패턴)
3. public API(`controller`, `labelOptions`, `selectedLabelValueId`, `onLabelChanged`, `onSubmit`, hints, `enabled`)는 바꾸지 않는다. 호출부 수정 없음.

## 유지할 것
- 답글 등록 시 `labelValueId` 전달 흐름 (호출부)
- 제출 버튼 문구·힌트 기본값
- Material `TextField` + 제출 버튼 (본문 입력)

## 이번 작업에서 만들지 않음
- 등록/수정 다이얼로그 자체를 Composer로 교체
- 작성자 ComboBox 추가
- 새 공용 폼/디자인 시스템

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
- Composer에 Fluent 라벨 ComboBox가 보이고 Material 라벨 드롭다운이 없다
- 상세·멀티모달·Ask 인용 답글 입력에서 라벨 선택 후 제출 API가 기존과 같다
