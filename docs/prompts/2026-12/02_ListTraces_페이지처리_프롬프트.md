# ListTraces 페이지 처리

## 목표
적재 파이프라인 목록이 ListTraces `page_token`으로 80개 이후를 이어 받게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `pipeline_trace_view_model.dart`, `pipeline_trace_list.dart`, `pipeline_trace_tab_body.dart`
4. `trace_repository.dart`, `trace_use_case.dart`, `remote_trace_repository.dart`
5. `lookup_page.dart` (기존 페이지 타입 재사용)
6. 계약: generated `ListTracesRequest`/`Response` (워킹 트리 생성 코드 수정 금지)

## 현재 상태
- `PipelineTraceViewModel.recentPageSize = 80`으로 `listTraces` 한 번만 호출. `page_token` 없음.
- `RemoteTraceRepository`가 `next_page_token`을 버리고 `List`만 반환.
- 헤더 문구 `최근 80`.

## 바꿀 것
1. `TraceRepository.listTraces` / `TraceUseCase`가 `LookupPage<TraceSnapshot>`를 반환. `pageToken` 인자 추가.
2. `RemoteTraceRepository`가 request에 `pageToken`을 넣고 response의 `nextPageToken`·`totalCount`를 반환.
3. VM: `_nextPageToken`, `_totalCount`, `doesHaveMore`, `isLoadingMore`, `didLoadMore()`; `refresh`는 토큰 리셋 후 첫 페이지만 교체; load more는 append + enrich.
4. `PipelineTraceList`: 스크롤 하단 근접 시 load more. 로딩 중이면 재진입 금지.
5. 헤더 `최근 80` → 표시 개수(및 가능하면 total).
6. TraceRepository를 구현·목킹하는 테스트/페이크 시그니처 맞춤. load more·refresh 리셋 단위 테스트 추가 또는 기존 테스트 갱신.

## 유지할 것
- page_size 80, 상태 필터, 폴링·GetTrace RUNNING 보강, 목록/그래프 UI 톤
- generated proto 직접 수정 금지

## 이번 작업에서 만들지 않음
- page_size UI 조절, 이전 페이지(앞으로) 버튼, 전체 일괄 fetch, MSE/인증 미디어 변경
- domain `traceQueueBottlenecks` 등 병목 로직 재도입

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` (+ 관련 test 경로) 통과
- 첫 로드 ≤80, 스크롤 시 next_page_token으로 증가
- refresh/폴링/필터 후 목록이 첫 페이지 기준으로 리셋
- 헤더가 고정 `최근 80`이 아님
