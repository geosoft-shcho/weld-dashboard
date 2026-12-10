# PassContextBar 순수 공통 UI 분리 및 상세 화면 도메인 스키마 매핑 정리

## 목표
`PassContextBar`를 도메인에 의존하지 않는 순수 공통 UI 위젯으로 분리하고, 공사·장비·작업자·작업 상세 화면이 각각 `GetProject`/`GetEquipment`/`GetWorker`/`GetJob` 도메인 객체 스키마를 직접 매핑해 `PassContextBar`에 전달하도록 개선한다.

## 먼저 읽을 것
- `lib/src/presentation/core/widgets/pass_context_bar.dart`
- `lib/src/presentation/features/project_lookup/project_lookup_detail_screen.dart`
- `lib/src/presentation/features/equipment_lookup/equipment_lookup_detail_screen.dart`
- `lib/src/presentation/features/worker_lookup/worker_lookup_detail_screen.dart`
- `lib/src/presentation/features/job_lookup/job_lookup_detail_screen.dart`
- `lib/src/presentation/features/job_lookup/job_lookup_detail_view_model.dart`
- `lib/src/presentation/features/pass_profile/pass_profile_screen.dart`
- `lib/src/presentation/features/quality_issue/quality_issue_screen.dart`

## 바꿀 것
1. `pass_context_bar.dart` → `context_summary_bar.dart` (`ContextSummaryBar`):
   - 도메인 엔티티 import, `contextData`, `.worker`/`.project`/`.equipment`/`.entries` 생성자를 제거하고, `ContextSummaryBar({super.key, required this.entries, this.emptyTitle, this.emptyMessage})` 순수 공통 UI 위젯으로 명칭 변경·단순화한다.
2. `lib/src/presentation/core/widgets/job_context_entries.dart`:
   - 작업 상세(`JobDetail`)와 패스 프로파일·품질 이슈(`PassJointContext`)가 공통으로 사용하는 `jobDetailContextEntries(JobDetail)` / `jobContextEntries(PassJointContext)` 헬퍼를 둔다.
3. `project_lookup_detail_screen.dart`, `equipment_lookup_detail_screen.dart`, `worker_lookup_detail_screen.dart`:
   - 각 도메인 객체(`project`, `equipment`, `worker`) 스키마에서 직접 항목 리스트를 구성해 `PassContextBar(entries: ...)`에 전달한다.
4. `job_lookup_detail_screen.dart`, `job_lookup_detail_view_model.dart`:
   - `JobLookupDetailViewModel.contextData`를 제거하고, `JobLookupDetailScreen`에서 `viewModel.detail` (`JobDetail` — `GetJob` 응답)을 `jobDetailContextEntries(detail)`로 변환해 `PassContextBar(entries: ...)`에 전달한다.
5. `pass_profile_screen.dart`, `quality_issue_screen.dart`:
   - `PassContextBar(entries: data == null ? null : jobContextEntries(data))`로 변경한다.

## 유지할 것
- `PassContextBar` 카드 시각 스타일(배경·테두리·패딩·280px `Wrap`·빈 값 `'—'`·`SectionEmptyPlaceholder`)
- 각 상세 화면의 표시 항목과 동작

## 금지 사항
- 새 추상 계층·인터페이스 추가 금지
- 프롬프트 범위 밖 리팩터·이름 정리·스타일 통일 금지
- 복잡한 코드 추가 금지

## 완료 확인
- `./scripts/agent_check.sh` 통과
