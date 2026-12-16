# CatalogLookupFrame _filtersBar CommandBarCard 정렬

## 목표
카탈로그 조회 `_filtersBar`가 대시보드 `CollectionCommandBar`와 같은 UI 처리(카드 래핑·간격·좌필터/우액션)를 쓰도록 맞춘다.

## 먼저 읽을 것
1. `lib/src/presentation/features/collection_monitoring/widgets/collection_command_bar.dart` — `CommandBarCard` + `Row(Expanded(_wrapFields), gap, Padding(top:24, actions))`, Wrap `spacing`/`runSpacing`=`_gap`(8), `crossAxisAlignment: start`
2. `lib/src/presentation/core/widgets/catalog_lookup_table.dart` — `CatalogLookupFrame._filtersBar`
3. 없음 (별도 계약·화면안)

## 현재 상태
- `CollectionCommandBar`: 필터 영역을 `CommandBarCard`로 감쌈. 안쪽은 `Row` + `Expanded(Wrap)` + 우측 액션(`top: 24`).
- `CatalogLookupFrame._filtersBar`: 좌/우 Row 구조는 이미 비슷하나 **CommandBarCard 없음**. Wrap은 `spacing: 12`, `crossAxisAlignment: end`로 커맨드바와 다름.

## 바꿀 것
1. `_filtersBar` 결과(필터만 또는 Row+액션)를 `CommandBarCard(child: …)`로 감싼다. `filterActions`가 없을 때도 동일.
2. Wrap을 커맨드바와 맞춘다: `spacing`/`runSpacing` = `_gap`(8), `crossAxisAlignment: WrapCrossAlignment.start`.
3. 호출부·`CatalogLookupFilterActions` 문구/동작은 그대로 둔다. AssetLookupFilters 내부 중첩 Wrap은 이번 범위에서 풀지 않는다.

## 유지할 것
- `filterActions` API, tableHeader·body, 조회/초기화 동작
- 호출부 필터 위젯 구성

## 이번 작업에서 만들지 않음
- 고급 필터 토글, 필터 필드 고정폭 리팩터, AssetLookupFilters 평탄화
- TitleBar·셸 쪽 추가 수정

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다. (기존 Fluent `CommandBarCard` 재사용만 허용)
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과
- 카탈로그 필터 줄이 CommandBarCard 안에 보이고, 필터 왼쪽·조회/초기화 오른쪽 유지
