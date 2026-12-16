# 라벨 관리 CatalogLookupFrame 통일

## 목표
라벨 관리 목록이 코멘트 관리와 같이 `CatalogLookupFrame` + `CatalogLookupTable` + `CatalogLookupFilterActions` 공통 위젯 구조를 쓴다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/screen_comment/comments_admin_screen.dart`
4. `lib/src/presentation/features/label_admin/labels_admin_screen.dart`
5. `lib/src/presentation/core/widgets/catalog_lookup_table.dart`

## 현재 상태
- 코멘트 관리: `Padding` → `CatalogLookupFrame`(filters · tableHeader · body=`CatalogLookupTable`)
- 라벨 관리: `Padding` → 수동 `Column`/`Wrap` 툴바·필터 후 `CatalogLookupTable`만 사용

## 바꿀 것
1. `labels_admin_screen.dart` `_LabelsAdminBody.build`만 코멘트 관리와 같은 골격으로 바꾼다.
   - `CatalogLookupFrame`
   - filters: 검색 · 숨김 포함 · `CatalogLookupFilterActions`
   - tableHeader: 건수(+선택 수)와 새로고침·추가·수정·숨김 액션
   - body: 로딩/`CatalogLookupTable`(기존 열·체크·페이지 스크롤 유지)
2. 오류 `InfoBar`는 프레임 위 또는 헤더 근처에 최소로 유지

## 유지할 것
- ViewModel·ListLabels 페이지 API·다이얼로그
- `CatalogLookupTable` 열·체크박스·onNearEnd
- 코멘트 관리 화면 변경 없음

## 이번 작업에서 만들지 않음
- 새 공통 위젯 파일·추상 계층
- 라벨/코멘트 열·비즈니스 로직 변경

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
- 라벨 관리가 `CatalogLookupFrame`을 씀
- 검색·쪽 로드·선택·CRUD 진입은 이전과 동일
