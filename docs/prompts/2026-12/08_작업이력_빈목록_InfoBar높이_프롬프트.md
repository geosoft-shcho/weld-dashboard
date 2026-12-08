# 작업 이력 빈 목록 InfoBar 높이

## 목표
작업 이력 테이블에서 기간 오류·결과 없음일 때 `InfoBar`가 `Expanded` 테이블 영역을 세로로 가득 채우지 않고, 내용 높이만큼만 위쪽에 붙게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/work_history/widgets/work_history_table.dart`
4. `lib/src/presentation/features/work_history/work_history_screen.dart` (`Expanded`로 테이블을 감싸는 배치만 확인)
5. 없음 (별도 계약·화면안 없음)

## 현재 상태
- `work_history_screen.dart`: `WorkHistoryTable`이 `Expanded` 자식이라 세로 max 제약이 큼.
- `work_history_table.dart` `build`:
  - `board.query.doesHaveInvalidDateRange`이면 루트로 `InfoBar`(기간 오류)만 반환.
  - `board.totalCount == 0`이면 루트로 `InfoBar`(조건에 맞는 작업 없음 + 필터 초기화)만 반환.
- 위 두 경우가 부모 max 높이를 그대로 받아 `InfoBar`가 테이블 영역 전체를 차지함.
- 행이 있을 때는 `Column` + `ListView`로 정상 표시.

## 바꿀 것
1. `work_history_table.dart`의 기간 오류·빈 목록 `InfoBar` 두 곳을, 세로로 늘어나지 않게 감싼다. 예: `Align(alignment: Alignment.topCenter, child: InfoBar(...))`처럼 느슨한 세로 제약을 주는 방식. 동일 패턴을 두 분기에 적용.
2. 문구·severity·`didTapReset` 액션·severity(`error` / `warning`)는 유지한다.

## 유지할 것
- `WorkHistoryViewModel` / 필터·조회 로직
- 행 목록·헤더·푸터·스크롤 로드 모어
- `work_history_screen.dart`의 `Expanded` 구조(테이블만 고침)
- 화면 단 `InfoBar`(미조회·필터 미적용) — 이번 범위 밖

## 이번 작업에서 만들지 않음
- 빈 상태 전용 위젯/헬퍼 파일
- 빈 목록용 플레이스홀더·일러스트·카드 UI
- 커맨드바·필터칩·화면 레이아웃 변경
- 테스트 추가(기존 관련 테스트 없으면 analyze만)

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
- 결과 0건일 때 `InfoBar`가 테이블 영역 상단에 내용 높이만큼만 보이고, 아래는 빈 여백
- 기간 오류 `InfoBar`도 동일하게 전체 높이를 채우지 않음
- 「필터 초기화」 버튼이 기존처럼 `didTapReset`을 호출함
