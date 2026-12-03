# 그래프 Stage 헤더에서 collect 수치 숨김

## 목표
가로 그래프 Stage 헤더에서 현장/수집(collect)은 숫자를 붙이지 않는다. 서버 집계에 없는 Stage라 `0`으로 보이는 것을 막는다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `pipeline_trace_graph_view.dart` Stage 헤더 라벨
3. `pipeline_trace_graph.dart` `pipelineStageCounts`·collect 주석
4. `docs/prompts/2026-12/03_칩_현장수집_표기_프롬프트.md`

## 현재 상태
- 그래프 헤더: `'${stage.label} · ${viewModel.stageCounts[stage.id] ?? 0}'`
- VM `stageCounts`는 ListTraces `stage_counts`만 담아 `collect` 키가 없다 → `?? 0`으로 **현장/수집 · 0**
- `pipelineStageCounts`의 collect +1은 VM 칩/그래프 경로에서 더 이상 쓰이지 않음(테스트·도메인 유틸)

## 바꿀 것
1. `pipeline_trace_graph_view.dart`: `stage.id == 'collect'`이면 라벨만(`현장/수집`). 그 외는 기존 `라벨 · N`
2. 범위는 그래프 헤더 표기. 칩은 이미 수치 없음

## 유지할 것
- 서버 집계 Stage 헤더 숫자
- collect Stage 레이아웃·노드 path
- generated 수정 금지

## 이번 작업에서 만들지 않음
- `pipelineStageCounts` 전면 삭제(테스트가 쓰면 유지)
- tool Stage 헤더 정책 변경(요청 시에만)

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
- 그래프 헤더: 현장/수집에 `· 0` 없음
