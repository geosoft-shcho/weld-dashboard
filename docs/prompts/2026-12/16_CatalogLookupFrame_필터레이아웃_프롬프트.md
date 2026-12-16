# CatalogLookupFrame 필터 좌·버튼 우 레이아웃

## 목표
`CatalogLookupFrame` 필터 줄이 수집 모니터링 `CollectionCommandBar`와 같이 필터는 왼쪽(Expanded Wrap), 조회·초기화는 오른쪽에 붙어 좁아져도 깨지지 않게 한다.

## 먼저 읽을 것
1. `lib/src/presentation/core/widgets/catalog_lookup_table.dart` `CatalogLookupFrame`
2. `lib/src/presentation/features/collection_monitoring/widgets/collection_command_bar.dart` Row+Expanded+_wrapFields+액션
3. `CatalogLookupFrame` 호출부(코멘트·라벨·작업자·장비·공사·파일 필터)

## 바꿀 것
1. `CatalogLookupFrame`에 `filterActions`(선택) 추가. 레이아웃: `Row(Expanded(Wrap(filters)), gap, Padding(top:라벨정렬, filterActions))`.
2. `CatalogLookupFilterActions`를 filters 리스트에서 빼 `filterActions`로 넘기도록 호출부 수정.
3. actions 없으면 기존처럼 filters만 Wrap(전체 폭).

## 유지할 것
- tableHeader · body · CatalogLookupTable
- FilterActions 버튼 문구·동작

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
- 필터 왼쪽·조회/초기화 오른쪽, 좁은 폭에서 Wrap으로 필터만 줄바꿈
