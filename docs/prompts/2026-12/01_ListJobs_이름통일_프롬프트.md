# ListJobs 이름 통일

## 목표

`WorkService.ListJobs`와 호출 경로 이름을 맞춘다. `listPage` → `listJobs`, `ListWorkHistoryPageUseCase` → `ListJobsUseCase`. 동작·매핑·쿼리는 바꾸지 않는다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/domain/repositories/work_history_repository.dart`
4. `lib/src/domain/use_cases/list_work_history_page_use_case.dart`
5. 없음 (proto 계약 변경 없음)

## 현재 상태

- Repository: `listPage` → 내부에서 `workService.listJobs`
- UseCase: `ListWorkHistoryPageUseCase.execute` → `_repository.listPage`
- 호출부: shell / work_history / asset·worker·equipment lookup / camera_recording / locator / 테스트 fake의 `listPage`

## 바꿀 것

1. `WorkHistoryRepository.listPage` → `listJobs` (impl·remote·테스트 fake 포함)
2. `ListWorkHistoryPageUseCase` → `ListJobsUseCase`
   - 파일: `list_work_history_page_use_case.dart` → `list_jobs_use_case.dart` (구 파일 삭제)
   - `execute` 시그니처·본문은 유지, 내부 호출만 `listJobs`
3. DI·VM·테스트 필드/인자/import: `listWorkHistoryPageUseCase` → `listJobsUseCase`, 타입 `ListJobsUseCase`
4. `docs/2026-12-01/ListJobs_이름통일_프롬프트.md` 저장 후 구현
5. `./scripts/agent_check.sh` 및 관련 테스트
   `test/lookup_detail_view_model_test.dart`
   `test/asset_postprocess_filter_retry_test.dart`

## 유지할 것

- `execute` 메서드명
- `WorkHistoryPage` / `WorkHistoryQuery` / `WorkHistoryItem` / `WorkHistoryRepository` 타입명
- ListJobs 요청 매핑·페이지 크기·정렬 동작

## 이번 작업에서 만들지 않음

- JobRepository로의 저장소 개명
- WorkHistory 엔티티 개명
- ListCollectionNodes와의 통합
- UseCase에서 gRPC 직접 호출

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
- `./scripts/agent_check.sh test/lookup_detail_view_model_test.dart test/asset_postprocess_filter_retry_test.dart` 통과
- 코드베이스에 `ListWorkHistoryPageUseCase` / `listPage(`(WorkHistoryRepository) 잔존 없음
