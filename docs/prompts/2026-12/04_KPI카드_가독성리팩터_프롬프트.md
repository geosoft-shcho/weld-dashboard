# KPI 카드 가독성 리팩터

## 목표

`collection_kpi_cards.dart`를 같은 파일 안에서만 나눠, `build`·커버리지 손실·카드 위젯을 읽기 쉽게 한다. 표시 값·스크롤 유도·선택 동작은 유지한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/collection_monitoring/widgets/collection_kpi_cards.dart`

## 현재 상태

- `CollectionKpiCards.build`에 네 카드 조립과 반응형 레이아웃이 한곳에 있음
- `_DataTypeCoverageLossText` build에 행 계산·Scrollbar·페이드가 섞여 있음
- `cards.isEmpty` 분기는 항상 4장이라 사실상 죽은 코드

## 바꿀 것

1. 같은 파일만 수정. 새 파일·새 추상 계층 없음
2. `build`는 카드 목록 + `_layoutCards` 호출만
3. 카드 조립을 private 메서드로 분리: `_collectionCard` / `_workCard` / `_coverageCard` / `_embeddingCard`
4. 반응형 Row/Wrap을 `_layoutCards(List<Widget> cards, BoxConstraints)`로 분리
5. 커버리지 손실: `_lossRows` / `_lossPercentLabel` / `_lossRow` 위젯으로 행 구성 분리. ScrollController·페이드 로직은 유지
6. 죽은 `if (cards.isEmpty)` 제거
7. 파일 안 순서: `CollectionKpiCards` → 라벨 헬퍼 → 커버리지 손실 → `_KpiCard` → 임베딩 → shell

## 유지할 것

- KPI 문구·수치·카드 높이 168·선택/탭
- 유형별 손실 행·Scrollbar·하단 페이드(Tooltip 없는 상태)
- `_coverageOverallLabel` / `_ratioLabel` / `_ratioSubtitle` 결과 문자열

## 이번 작업에서 만들지 않음

- UX·카피·색·카드 높이 변경
- 파일 분리, 새 디자인 시스템, 카드-in-카드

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
- 네 KPI 카드·커버리지 손실 스크롤 유도가 리팩터 전과 동일하게 동작한다
