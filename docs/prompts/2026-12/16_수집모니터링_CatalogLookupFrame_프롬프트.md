# 수집 모니터링 CatalogLookupFrame 공통화

## 목표
대시보드 필터 줄을 다른 관리 화면과 같이 `CatalogLookupFrame`만으로 맞춘다. `CatalogLookupTable` 없이 가능하며, 이번 범위에서도 쓰지 않는다. Frame의 `body`에 기존 KPI + 탭(파이프라인/타임라인)을 넣는다.

## 먼저 읽을 것
1. `lib/src/presentation/features/collection_monitoring/widgets/collection_command_bar.dart`
2. `lib/src/presentation/features/collection_monitoring/collection_monitoring_screen.dart`
3. `lib/src/presentation/core/widgets/catalog_lookup_table.dart` `CatalogLookupFrame`
4. `lib/src/presentation/features/work_history/widgets/work_history_filters.dart` / `work_history_screen.dart`

## 바꿀 것
1. `collection_command_bar.dart` → `collection_filters.dart`로 `git mv` 후, `CollectionFilters` + `CollectionFilterActions`로 나눈다. 자체 `CommandBarCard` 제거.
2. `collection_monitoring_screen` 성공 본문을 `CatalogLookupFrame`으로 구성. InfoBar는 Frame 위. body는 KPI + 탭.
3. 고급 필터: Filters 안 Column(1행 시간 + 토글 시 2행 고급). 고급 토글은 filterActions에 두고 screen State로 `_doesShowAdvanced` 공유.

## 유지할 것
- ViewModel 쿼리·조회·리셋·리로드·파이프라인 refresh
- KPI·탭·타임라인·파이프라인
- 필드 폭·라벨·고급 필터 항목

## 이번 작업에서 만들지 않음
- CatalogLookupTable 도입
- Frame API 확장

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
- 필터가 CatalogLookupFrame 안에 있고 고급·조회·KPI·탭이 동작한다
