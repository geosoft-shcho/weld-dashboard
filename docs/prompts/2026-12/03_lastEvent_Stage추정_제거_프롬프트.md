# last_event Stage 추정 제거

## 목표
화면·도메인 그래프가 여정 Stage를 `last_event` prefix로 추정하지 않게 한다. Stage 문자열은 data 계층 `traceStageIdFrom` → `TraceSnapshot.stage` / `stageId` 경로만 쓴다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `pipeline_trace_graph.dart` (`pipelineTraceTouchesStage`, `_nodeVisualAggregate`, `pipelineStageOf`)
4. `remote_trace_repository.dart` `traceStageIdFrom`
5. `upload_trace.dart` `stage` / `stageId`

## 현재 상태
- `traceStageIdFrom(TraceStage)`는 data에 있고, 매핑 결과는 `TraceSnapshot.stage`에 들어간다. `stageId => stage` (lastEvent 폴백 없음).
- 여정 Stage를 `last_event`로 자르는 남은 곳은 `pipeline_trace_graph.dart` 두 곳:
  - `pipelineTraceTouchesStage`: `pipelineStageOf(trace.lastEvent) == stageId`
  - `_nodeVisualAggregate` 실패 분기: `pipelineStageOf(trace.lastEvent) == pipelineStageOf(nodeId)`
- `pipelineStageOf(eventName)`은 노드/이벤트 이름 → 그래프 열용으로 유지한다. Trace 현재 Stage 추정이 아니다.

## 바꿀 것
1. `pipelineTraceTouchesStage`: 첫 조건을 `trace.stageId == stageId`로 바꾼다. 이벤트 `name` touch는 그대로.
2. `_nodeVisualAggregate` 실패 분기: `trace.stageId == pipelineStageOf(nodeId)`로 바꾼다. `trace.lastEvent == nodeId` 노드 일치 비교는 유지.
3. `pipelineStageOf` 주석을 “이벤트/노드 id의 Stage 열. Trace.stage 추정용이 아님”으로 명확히 한다.
4. `traceStageIdFrom`은 data에 유지. 공통은 매핑 결과인 `stage`/`stageId`를 그래프·칩이 쓰도록 통일.
5. 관련 단위 테스트 통과 확인.

## 유지할 것
- `lastEvent` 필드·목록 라벨·path의 `lastEvent == nodeId` 매칭
- `pipelineStageOf`의 노드/이벤트 열 매핑
- generated / proto 수정 금지

## 이번 작업에서 만들지 않음
- `traceStageIdFrom`을 domain으로 이관(proto 의존)
- 칩/그래프 UI 레이아웃 변경
- `lastEvent` 필드 제거

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` + `test/pipeline_trace_graph_test.dart` 통과
- `pipelineStageOf(trace.lastEvent)` 호출이 lib에 없음
- Trace 현재 Stage는 `stageId`만 사용
