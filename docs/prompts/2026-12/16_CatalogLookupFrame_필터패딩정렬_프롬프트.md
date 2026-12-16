# CatalogLookupFrame 필터 패딩·정렬

## 목표
`CommandBarCard` 안 여백을 늘리고, 검색 InfoLabel과 `숨김 포함` 체크박스가 입력 컨트롤 기준으로 같은 높이에 보이게 한다.

## 먼저 읽을 것
1. `lib/src/presentation/core/widgets/catalog_lookup_table.dart` `_filtersBar`
2. `lib/src/presentation/features/label_admin/labels_admin_screen.dart` 필터(검색 InfoLabel + 체크박스)
3. `lib/src/presentation/features/worker_lookup/worker_lookup_screen.dart` 등 — 체크박스 `Padding(bottom: 4)` 패턴
4. Fluent `CommandBarCard` 기본 padding: `horizontal: 6, vertical: 4`

## 현재 상태
- `CommandBarCard`를 기본 padding만 쓰고 있어 카드 안 여백이 좁다.
- Wrap이 `crossAxisAlignment: start`라 라벨 없는 `Checkbox`가 InfoLabel의 **라벨** 줄에 붙고, 입력칸(아래)과 어긋난다(DOM: 입력 top≈93, 체크 top≈69).
- labels 관리 체크박스만 `Padding(bottom: 4)`가 없다. 다른 lookup은 있음.

## 바꿀 것
1. `_filtersBar`의 `CommandBarCard`에 `padding: EdgeInsets.all(12)` 지정.
2. 필터 Wrap을 `WrapCrossAlignment.end`로 바꿔 InfoLabel 컨트롤과 체크박스를 아래 기준으로 맞춘다. (액션의 `top: 24`는 유지)
3. `labels_admin_screen.dart` `숨김 포함` 체크박스를 다른 lookup과 같이 `Padding(padding: EdgeInsets.only(bottom: 4), child: Checkbox(...))`로 감싼다.

## 유지할 것
- 좌 필터 / 우 `filterActions` Row 구조
- 조회·초기화 동작, 다른 화면 필터 필드 구성(체크박스 있는 lookup의 기존 bottom:4는 유지)

## 이번 작업에서 만들지 않음
- CollectionCommandBar·TitleBar 수정
- AssetLookupFilters 평탄화·고정폭 리팩터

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
- CommandBarCard 안 패딩이 보이고, 검색 입력과 `숨김 포함` 체크박스가 컨트롤 높이로 맞음
