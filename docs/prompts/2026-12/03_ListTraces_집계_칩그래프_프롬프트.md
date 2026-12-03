# ListTraces 집계를 칩·그래프에 반영

## 목표
적재 파이프라인 칩·그래프 수치가 ListTraces 응답의 전체 집계(`stage_counts`, `running_count`/`done_count`/`failed_count`)를 쓰게 한다. 목록 `page_size`·`page_token`과 무관하다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `protos/mediatag/trace/v1/trace.proto`, generated `ListTracesResponse` / `TraceStageCount` / `Trace.stage`
4. `remote_trace_repository.dart`, `trace_repository.dart`, `trace_use_case.dart`, `lookup_page.dart`
5. `pipeline_trace_view_model.dart`, `pipeline_stage_chips.dart`, `pipeline_trace_graph_view.dart`, `pipeline_trace_tab_body.dart`
6. `pipeline_trace_graph.dart`의 `pipelineStageCounts` / `pipelineStageHasFailed`

## 현재 상태
- 칩·그래프: VM이 `visibleTraces`를 클라이언트에서 센다 (`runningCount` 루프, `pipelineStageCounts`).
- Repository: `LookupPage`만 반환하고 `stage_counts`·상태 합계를 버린다.
- TraceSnapshot: `stageId`를 `lastEvent` prefix로만 계산하고 `Trace.stage`를 안 쓴다.

## 바꿀 것
1. 도메인에 단계 집계(stage id + running/done/failed)와, `listTraces`가 목록·토큰·total과 함께 집계를 돌려주는 Trace 목록 결과 타입을 둔다. 새 추상 계층·전략 없이 API 응답 매핑용으로만.
2. `RemoteTraceRepository`가 `stage_counts`·`running_count`·`done_count`·`failed_count`를 매핑한다. `Trace.stage` → 스냅샷 stage id(`receive`/`register`/`postprocess`/`embed`/`done`).
3. VM: refresh·load more·필터 응답마다 집계를 저장한다. `runningCount`/`doneCount`/`failedCount`/`stageCounts`/`stageHasFailed`는 서버 집계 기준. Stage 칩 숫자 = 해당 단계 `running+done+failed`. 실패 테두리 = `failed > 0`.
4. 칩·그래프는 기존 getter를 쓰되 값이 서버 기준으로 바뀌게 한다. 위젯 구조 대수술 없음.
5. 칩 Stage 노출: 서버 다섯 단계(받기·등록·후처리·임베딩·완료). `collect`·`tool` 칩은 뺀다. 그래프 path용 collect/tool 노출은 유지 가능하되 헤더 숫자는 서버 map(없으면 0).
6. VM에서 안 쓰는 클라이언트 `pipelineStageCounts(visibleTraces)` 경로가 있으면 제거한다.
7. 테스트·페이크 시그니처 맞춤 + 집계 반영 단위 테스트.

## 유지할 것
- page_size 80, 스크롤 load more, refresh 시 첫 페이지 리셋
- GetTrace RUNNING(+선택) enrich, 목록/그래프 UI 톤
- generated proto 직접 수정 금지
- `created_from`/`created_to` UI는 이번에 안 함
- Stage 칩 라벨은 단일 `N개`(합산). 단계별 `진행·실패` 문구로 바꾸지 않음

## 이번 작업에서 만들지 않음
- 기간 필터 UI
- KPI 카드·CountTraces 경로 재설계
- MSE/인증 미디어 변경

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
- 칩 우측 = 응답 `running_count`/`done_count`/`failed_count`
- Stage 칩·그래프 헤더 `· N` = 해당 `stage_counts`의 running+done+failed
- 목록이 80이어도 집계는 조건 전체
