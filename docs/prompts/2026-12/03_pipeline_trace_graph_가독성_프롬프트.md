# pipeline_trace_graph 중복 정리·가독성

## 목표
`pipeline_trace_graph.dart`의 반복 분기를 같은 파일 안 private 헬퍼로 묶어 읽기 쉽게 한다. 동작은 바꾸지 않는다.

## 먼저 읽을 것
1. `pipeline_trace_graph.dart`
2. `test/pipeline_trace_graph_test.dart`
3. 없음(별도 화면안)

## 현재 상태
- `pipelineListHasToolStage` / `pipelineListHasEmbedStage` 루프가 동일하다.
- past stage + evidence-only 분기(`_isEvidenceOnlyStage` + `pipelineTraceTouchesStage`)가 stage/node 시각 여러 곳에 반복된다.
- `lastEvent == nodeId`일 때 failed/running/done이 `_currentStageVisual`과 같다.

## 바꿀 것
1. Stage 목록 touch 검사: 공통 `pipelineListHasStage` (또는 private)로 tool/embed 래퍼를 줄인다.
2. past·evidence-only 판정을 private 헬퍼로 한 곳에 둔다.
3. `lastEvent == nodeId` 분기는 `_currentStageVisual`을 쓴다.
4. 동작·공개 API 시그니처(필요 호출부)는 유지. 새 추상 계층·파일 분리 없음.

## 유지할 것
- 그래프 visual·path·집계 의미
- 기존 공개 함수 이름(`pipelineStageVisual`, `pipelineNodeVisual`, …) 호출 호환

## 이번 작업에서 만들지 않음
- 파일 분리, 새 패키지/전략/팩토리
- UI·VM 변경, proto 변경
- 병목(`TraceQueueBottleneck`) 로직 재설계

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh test/pipeline_trace_graph_test.dart` 통과
- 기존 그래프 단위 테스트 기대값 유지
