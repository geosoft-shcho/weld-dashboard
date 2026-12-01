# 코멘트 jobId 잔존 수정

## 목표
작업 상세(예: 1453)를 떠난 뒤 다른 화면에서 글 코멘트를 열면 이전 작업 id가 더 이상 표시·전송되지 않게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/navigation/app_coordinator.dart` (`_clearDrilldownKeys`)
4. `lib/src/presentation/features/screen_comment/screen_comment_session.dart` (`_jobIdFor` / `_passIdFor`)

## 현재 상태
- `_resetWorkHistoryToList` → `_clearDrilldownKeys`가 commonKey·passId·linkId만 지우고 `_jobId`는 남긴다.
- `_jobIdFor` / `_passIdFor`의 `default`가 `coordinator.jobId` / `passId`를 반환해 수집·공사 등에서도 이전 작업이 붙는다.
- 작업 이력 목록 스택에서도 `coordinator.jobId`를 그대로 넘긴다.

## 바꿀 것
1. `_clearDrilldownKeys`에서 `_jobId = ''`도 지운다.
2. `_jobIdFor` / `_passIdFor`: 작업 이력은 detail·multimodal·pass·quality일 때만 job/pass를 쓰고, list와 그 외 팬은 빈 문자열. pass/quality 전용 팬은 기존 `pane*JobId` 유지.

## 유지할 것
- Binder가 있는 화면의 bind된 job/pass
- 작업 상세·멀티모달에서 올바른 jobId 표시

## 이번 작업에서 만들지 않음
- URL·라우터 구조 변경, Binder 추가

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
- 작업 1453 상세 → 수집/공사 등으로 이동 후 글 코멘트에 작업 1453 없음
- 작업 상세에 있을 때는 계속 `job` + 작업 id 표시
