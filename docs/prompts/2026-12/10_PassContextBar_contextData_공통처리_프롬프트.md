# PassContextBar 타입 안전한 명명 생성자 공통 처리

## 목표
`PassContextBar`를 참조하는 모든 조회 상세 화면을 점검해 `Worker`, `WorkHistoryProjectFilter`, `Equipment`용 타입 안전한 명명 생성자(`PassContextBar.worker`, `PassContextBar.project`, `PassContextBar.equipment`)로 통일한다.

## 먼저 읽을 것
- `lib/src/presentation/core/widgets/pass_context_bar.dart`
- `lib/src/presentation/features/worker_lookup/worker_lookup_detail_screen.dart`
- `lib/src/presentation/features/project_lookup/project_lookup_detail_screen.dart`
- `lib/src/presentation/features/equipment_lookup/equipment_lookup_detail_screen.dart`

## 바꿀 것
1. `pass_context_bar.dart`:
   - `contextData`는 `PassJointContext?`로 타입 안전하게 유지한다.
   - `PassContextBar.worker(Worker worker)`, `PassContextBar.project(WorkHistoryProjectFilter project)`, `PassContextBar.equipment(Equipment equipment)` 명명 생성자를 추가한다.
2. `worker_lookup_detail_screen.dart`:
   - `PassContextBar.entries(...)` 호출을 `PassContextBar.worker(worker)`로 교체하고, 미사용 `author_display.dart` import를 제거한다.
3. `project_lookup_detail_screen.dart`:
   - 조회 영역의 `PassContextBar.entries(...)` 호출을 `PassContextBar.project(project)`로 교체하고, 미사용 `author_display.dart` import를 제거한다.
4. `equipment_lookup_detail_screen.dart`:
   - `PassContextBar.entries(...)` 호출을 `PassContextBar.equipment(equipment)`로 교체하고, 미사용 `author_display.dart` import를 제거한다.

## 유지할 것
- 기존 `PassProfileScreen`, `QualityIssueScreen`, `JobLookupDetailScreen`의 `PassContextBar(contextData: ...)` 동작
- `project_lookup_detail_screen.dart` 편집 폼(`_editForm`)의 `PassContextBar.entries(...)` (공사 번호·작업 2건 요약)

## 금지 사항
- `Object?` 및 런타임 `is` 분기 사용 금지
- 새 추상 계층·래퍼 클래스 추가 금지
- 프롬프트 범위 밖 리팩터·이름 정리·스타일 통일 금지

## 완료 확인
- `./scripts/agent_check.sh` 통과
