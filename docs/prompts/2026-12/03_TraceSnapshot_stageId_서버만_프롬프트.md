# TraceSnapshot.stageId는 서버 Trace.stage만 쓴다

## 목표
`stageId`가 서버 `Trace.stage` 매핑(`stage` 필드)만 쓰고, `lastEvent` prefix 폴백을 제거한다.

## 먼저 읽을 것
1. `upload_trace.dart` TraceSnapshot.stage / stageId
2. `stageId`·`lastEvent` 폴백을 가정하는 테스트·호출부

## 현재 상태
- `stage`가 비어 있지 않으면 `stage` 반환
- 비면 `lastEvent`의 `.` 앞 조각을 반환

## 바꿀 것
1. `stageId` getter는 `stage`만 반환(빈 문자열 가능). lastEvent 파싱 제거.
2. 폴백을 가정한 테스트가 있으면 `stage`를 채우거나 기대값을 맞춤.

## 유지할 것
- `stage` 필드·RemoteTraceRepository `traceStageIdFrom` 매핑
- lastEvent 필드 자체(목록·그래프 다른 용도)

## 이번 작업에서 만들지 않음
- lastEvent 기반 집계·그래프 path 재설계
- proto 변경

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` (+ 관련 test) 통과
- stageId가 lastEvent를 읽지 않는다
