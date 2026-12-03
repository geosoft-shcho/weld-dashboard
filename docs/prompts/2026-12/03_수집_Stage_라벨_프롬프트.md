# 현장/수집 Stage 라벨을 수집으로 통일

## 목표
칩과 가로 그래프에서 선행 Stage 표기를 `현장/수집`이 아니라 `수집` 하나로 둔다.

## 먼저 읽을 것
1. `pipeline_trace_graph.dart` pipelineStages collect 라벨
2. `pipeline_stage_chips.dart`
3. `pipeline_trace_graph_view.dart`

## 현재 상태
- Stage def: `label: '현장/수집'`
- 칩: 하드코딩 `'현장/수집'`
- 그래프 헤더는 `stage.label` 사용

## 바꿀 것
1. `pipelineStages` collect 라벨을 `수집`으로 변경하고 nodeIds는 `collect.capture` 하나만 둔다(현장+수집 두 노드 배치 제거).
2. 칩 선행 칩도 `수집`(stage.label 재사용).
3. 쓰이지 않게 된 `collect.field` 라벨·아이콘 매핑과 관련 테스트를 맞춤.

## 유지할 것
- collect 수치 없음, 서버 집계 Stage 숫자
- stage id `collect`

## 이번 작업에서 만들지 않음
- collect 노드 구조 축소(field+capture → 하나)
- 서버 proto 변경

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
- 칩·그래프 Stage 헤더가 `수집`으로 보임
