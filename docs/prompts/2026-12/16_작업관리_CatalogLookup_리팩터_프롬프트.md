# 작업관리 CatalogLookupFrame·Table 리팩터

## 목표
작업 관리 화면의 필터 줄과 목록을 다른 관리 화면과 같이 `CatalogLookupFrame` / `CatalogLookupTable`로 맞춘다.

## 먼저 읽을 것
1. `lib/src/presentation/features/work_history/work_history_screen.dart`
2. `lib/src/presentation/features/work_history/widgets/work_history_command_bar.dart`
3. `lib/src/presentation/features/work_history/widgets/work_history_table.dart`
4. `lib/src/presentation/core/widgets/catalog_lookup_table.dart`
5. `lib/src/presentation/features/worker_lookup/worker_lookup_screen.dart` (Frame 사용 예)

## 현재 상태
- 필터: Fluent `CommandBar` + `CommandBarCard` (`WorkHistoryCommandBar`)
- 칩·새 작업: `WorkHistoryFilterChips`
- 표: 전용 `WorkHistoryTable`(선택 행·우클릭 메뉴·푸터 문구·빈 목록 초기화 버튼)

## 바꿀 것
1. `work_history_screen`을 `CatalogLookupFrame`으로 구성한다. pending InfoBar는 Frame 위에 유지.
2. `WorkHistoryCommandBar`를 Frame용 필터 위젯으로 바꾼다. `CommandBar`/`CommandBarCard`/`CommandBarWidgetItem` 제거. 필터 필드는 Frame `filters`에 두고, 조회·초기화는 `filterActions`(미적용 시 `조회 · 미적용` 문구 유지). 공통키는 `LookupSearchField`로.
3. `tableHeader`에 기존 `WorkHistoryFilterChips`(건수·칩·새 작업)를 둔다.
4. 본문은 `CatalogLookupTable`로 바꾼다. 열·flex·무한 스크롤·행 탭(상세)·`actionsBuilder`로 바로가기(패스/품질/멀티모달). 품목은 `cellBuilder`로 최대 2줄. 기간 오류는 body에 InfoBar.
5. `work_history_table.dart`는 더 이상 쓰지 않으면 삭제한다.

## 유지할 것
- ViewModel·쿼리·보드·다이얼로그·네비게이션 동작
- 필터 칩·장비 해제·새 작업 버튼

## 이번 작업에서 만들지 않음 / 공통 위젯에 없어 빼는 것
- CatalogLookupTable에 선택 행 강조·우클릭 메뉴·푸터 문구·빈 목록 초기화 버튼 API 추가
- CollectionCommandBar 변경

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
- 작업 관리가 Frame+Table로 보이고 조회·초기화·행 상세·바로가기·무한 스크롤이 동작한다
