# 대시보드 RenderFlex overflow 수정

## 목표

대시보드(수집 모니터링)에서 좁은 폭일 때 탭 Row·타임라인 크롬바가 가로로 넘치지 않게 한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `lib/src/presentation/features/collection_monitoring/collection_monitoring_screen.dart`
3. `lib/src/presentation/features/collection_monitoring/widgets/collection_timeline_host.dart`
4. 없음

## 현재 상태

- `_MonitoringTabView`의 탭 `Row`(약 202행)가 자식 고유 너비만 써, 가용 폭 237px에서 오른쪽 27px overflow.
- 이어서 하단 23px·오른쪽 308px overflow가 이어짐. 타임라인 `_ChromeBar`는 `Expanded(crumbs)` 뒤에 `_Legend`·`_ZoomControl`이 고정 폭이라 좁은 폭에서 가로 overflow 가능.

## 바꿀 것

1. `collection_monitoring_screen.dart` 탭 `Row`: 탭은 텍스트 컨텐츠 폭(Flexible/전폭 금지). 좁은 폭 overflow는 가로 `SingleChildScrollView`로 막음.
2. `collection_timeline_host.dart` `_ChromeBar`: 범례·줌을 `Flexible` + 가로 `SingleChildScrollView`로 두어 좁은 폭에서 넘치지 않게 함. crumbs는 기존 `Expanded` 유지.

## 유지할 것

- 탭 전환·타임라인 조회 동작
- 범례·줌 의미와 옵션

## 이번 작업에서 만들지 않음

- 내비 폭·셸 레이아웃 개편
- 새 탭 위젯/디자인 시스템
- 파이프라인 그래프 전면 리팩터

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
- 좁은 폭에서도 탭 Row·타임라인 크롬바 가로 RenderFlex overflow가 나지 않음
