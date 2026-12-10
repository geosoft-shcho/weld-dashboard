# 작업 상세 PassContextBar 컨텍스트 조립을 ViewModel로 이관

## 목표

작업 계열 화면(작업 상세, 패스 프로파일, 품질 이슈)이 모두 `PassContextBar(contextData: ...)` 한 가지 방식으로 컨텍스트를 받게 한다.
작업 상세 화면이 `PassJointContext`를 직접 조립하는 부분을 ViewModel getter로 옮긴다.

## 먼저 읽을 것

- `lib/src/presentation/features/job_lookup/job_lookup_detail_screen.dart` (약 L84~L113, `PassContextBar` 호출부)
- `lib/src/presentation/features/job_lookup/job_lookup_detail_view_model.dart` (`job`, `detail` getter 근처)
- `lib/src/domain/entities/pass_joint_context.dart`
- `lib/src/presentation/core/widgets/pass_context_bar.dart`

## 현재 상태

- 작업 상세: 화면 `build` 안에서 `job`, `detail`로 `PassJointContext`를 직접 생성한다.
- 패스 프로파일: `PassContextBar(contextData: data)` 형태로 ViewModel 값을 그대로 쓴다. 변경하지 않는다.
- 품질 이슈: `PassContextBar(contextData: data)` 형태이다. 변경하지 않는다.
- 장비·공사·작업자 상세: `PassContextBar.entries(...)`를 쓴다. 변경하지 않는다.

## 바꿀 것

1. `job_lookup_detail_view_model.dart`
   - `import '../../../domain/entities/pass_joint_context.dart';` 추가
   - `PassJointContext? get contextData` 추가
     - `_job`이 없으면 `null`
     - 있으면 기존 화면 코드와 같은 필드 매핑으로 `PassJointContext` 생성
       (`startedAt: _detail?.startedAt ?? job.workedAt`, `material: _detail?.material ?? ''`,
       `createdByDisplayName` / `updatedByDisplayName`은 `_detail?.… ?? ''`)
   - 매핑 값은 현재 화면 코드와 **완전히 같아야 한다**(값 의미 변경 금지).

2. `job_lookup_detail_screen.dart`
   - `PassContextBar(contextData: PassJointContext(...))` 블록을 `PassContextBar(contextData: viewModel.contextData)`로 바꾼다.
   - 이 블록에서만 쓰던 `final detail = viewModel.detail;` 지역 변수를 제거한다.
   - 더 이상 쓰지 않는 `PassJointContext` import를 제거한다.
   - `final job = viewModel.job; if (job == null) ...` 가드는 유지한다.

## 유지할 것

- `PassContextBar` 위젯 본체, `contextData` / `entries` 두 생성자의 시그니처
- 패스 프로파일, 품질 이슈, 장비·공사·작업자 상세 화면 코드
- 작성자/수정자 표시 로직 (`pass_context_bar.dart`의 `_card` 항목)
- 탭 구성, 코멘트 탭, 나머지 `_tabBody` 로직

## 복잡한 코드 제거 및 금지

- 새 추상 클래스, 팩토리, 전략 패턴, 제네릭 헬퍼를 만들지 않는다.
- `PassContextBar`에 새 생성자나 새 파라미터를 추가하지 않는다.
- 상태관리 라이브러리를 추가하지 않는다.
- 요청 범위 밖의 이름 정리, 스타일 통일, 리팩터를 하지 않는다.
- 다른 화면의 `PassContextBar` 호출부를 수정하지 않는다.
- `lib/src/presentation/core/`의 공용 위젯 시그니처를 바꾸지 않는다.
- 커밋·푸시를 하지 않는다. 사용자가 요청할 때만 한다.

## 완료 기준

1. `./scripts/agent_check.sh` 통과 (`dart analyze` 무경고, 관련 테스트 통과)
2. `job_lookup_detail_screen.dart`에 `PassJointContext(` 생성 코드가 남지 않는다.
3. `PassContextBar.entries(` 호출부(장비·공사·작업자)는 변경되지 않는다.
4. 구현 후 검수 결과를 사용자에게 보고한다.
