# CollectionAssetCountsPanel·ListAssetCounts 호출 제거

## 목표
화면에 안 붙는 `CollectionAssetCountsPanel`을 지우고, 보드 로드 시 `ListAssetCounts`를 더 이상 호출하지 않는다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `collection_monitoring_view_model.dart`
3. `collection_asset_counts_panel.dart`
4. `list_asset_counts_use_case.dart`, locator DI
5. `CollectionCatalogRepository.listAssetCounts` 사용처

## 현재 상태
- VM이 `loadBoard`에서 `ListAssetCountsUseCase`를 호출해 `_assetCounts`에 넣는다.
- `CollectionAssetCountsPanel`은 존재하나 화면에 미연결이다.

## 바꿀 것
1. `collection_asset_counts_panel.dart` 삭제.
2. VM에서 ListAssetCounts 의존·상태·`didSelectAssetCountBasis`·로드 호출 제거.
3. DI에서 `ListAssetCountsUseCase` 등록·주입 제거.
4. UseCase·repository `listAssetCounts`·관련 엔티티가 이 경로만 쓰면 함께 제거(죽은 코드).

## 유지할 것
- `GetCollectionSummary` KPI·타임라인·보드 로드
- generated / proto 수정 금지

## 이번 작업에서 만들지 않음
- 대체 날짜별 집계 UI
- KPI 카드 재설계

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
- `ListAssetCounts` / `listAssetCounts` 앱 호출 경로 없음
- `CollectionAssetCountsPanel` 파일 없음
