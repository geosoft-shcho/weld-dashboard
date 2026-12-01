# PassContextBar 필드 추가 (작업날짜 포함)

## 목표
패스 프로파일·품질·작업 상세 공통 컨텍스트에 작업날짜·재질·외경·두께를 더 보여 준다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `lib/src/presentation/core/widgets/pass_context_bar.dart`
3. `lib/src/domain/entities/pass_joint_context.dart`
4. `lib/src/data/repositories/remote_pass_waveform_repository.dart`

## 현재 상태
- PassContextBar는 공통키·공사·호기·품목·이음부·작업자·구분·장비만 표시한다.
- GetJob `job`의 startedAt·material·치수는 컨텍스트에 없다.

## 바꿀 것
1. PassJointContext에 startedAt·material·outerDiameterMm·thicknessMm
2. PassContextBar에 작업날짜·재질·외경·두께 표시
3. GetJob / JobDetail / WorkHistory 매핑 갱신
4. 패스·품질 `_contextKey` 반영

## 유지할 것
- PassContextBar.entries 호출부
- 기존 8항목 순서

## 이번 작업에서 만들지 않음
- 내부 ID(jobId·jobKey 등) 표시
- 새 위젯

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
- 패스/품질/작업 상세 컨텍스트에 작업날짜·재질·외경·두께 표시
