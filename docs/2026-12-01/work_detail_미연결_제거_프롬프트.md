# work_detail 미연결 presentation 제거

## 목표
라우트에 연결되지 않은 work_detail presentation을 제거하고, 공유 Material 스코프만 core의 `WaveformMaterialScope`로 이관한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `shell_screen.dart` detail 분기, `work_detail/**`, `waveform_material_scope.dart`, `locator.dart` WorkDetail 관련 등록
4. 계약·화면안: 없음

## 현재 상태
- `/history/detail/:jobId`는 `shell_screen.dart`에서 `JobLookupDetailScreen`을 띄운다. `WorkDetailScreen`은 어디에서도 생성되지 않는다.
- `lib/src/presentation/features/work_detail/` 중 폴더 밖 참조는 `work_detail_material_scope.dart`만 (멀티모달·에셋 조회 등).
- 나머지 screen/VM/탭/뷰어 등은 서로만 참조하는 고아 그래프.
- Domain/data `WorkDetailRepository` / catalog use case는 멀티모달·테스트에서 계속 사용.

## 바꿀 것
1. 외부 `WorkDetailMaterialScope` → `WaveformMaterialScope`
2. `work_detail` presentation 폴더 전체 삭제
3. locator에서 `WorkDetailViewModel`만 제거
4. 깨진 주석 최소 수정
5. `./scripts/agent_check.sh` 통과

## 유지할 것
- Job 상세 라우트·`JobLookupDetailScreen`
- domain/data WorkDetail repository·use case·관련 테스트
- 멀티모달/에셋/품질 실제 화면 동작(Material 스코프만 동일 위젯으로 교체)

## 이번 작업에서 만들지 않음
- MaterialScope 파일 rename 전역 리팩터 이상의 UI 변경
- domain `work_detail_*` 엔티티/유스케이스 삭제
- 내비 메서드 이름 정리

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
- `lib/src/presentation/features/work_detail/` 없음
- `WorkDetailMaterialScope` / `WorkDetailScreen` / `WorkDetailViewModel` dart 참조 없음
- 멀티모달·에셋은 `WaveformMaterialScope` 사용
