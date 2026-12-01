# docs 경로 규약 변경 및 폴더 정리

## 목표
작업 프롬프트 저장 경로를 월 단위 `docs/prompts/`로 바꾸고, 누적된 `docs/YYYY-MM-DD/`를 prompts·guides·agent·manuals 역할로 정리한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `AGENTS.md`, `.cursor/skills/work-prompt/SKILL.md`, `.cursor/rules/work-prompt.mdc`
4. `docs/2026-11-03/Cursor_에이전트_기능구현_방식.md`, `docs/2026-11-04/에이전트_구현_검수_가이드.md` (이동 전 경로)

## 현재 상태
- 프롬프트 약 361개가 `docs/<YYYY-MM-DD>/*_프롬프트.md`에 일자 폴더로 분산.
- 안내·설계·권장안·화면검증·에이전트 방식 문서가 같은 일자 폴더에 혼재.
- `docs/manuals/`는 변환 산출용으로 별도 유지 중.
- 규약 문구는 `docs/<YYYY-MM-DD>/<작업>_프롬프트.md`.

## 바꿀 것
1. 신규·기존 프롬프트 경로 규약: `docs/prompts/<YYYY-MM>/<DD>_<작업이름>_프롬프트.md`
2. 회고 경로: `docs/agent/retros/<YYYY-MM-DD>_회고_<작업>.md`
3. `AGENTS.md`, `.cursor/skills/work-prompt/SKILL.md`, 에이전트 방식·검수 문서의 경로 문구를 위 규약으로 갱신
4. 기존 `*_프롬프트.md`를 `docs/prompts/<YYYY-MM>/<DD>_…`로 이동 (10월 이하는 `docs/prompts/_archive/<YYYY-MM>/`로 이동)
5. 비프롬프트 제품 문서(안내·설계·권장안·화면검증 등)를 `docs/guides/`로 이동 (파일명 앞에 원 날짜 접두)
6. 에이전트 방식·검수·기존 방식 문서를 `docs/agent/`로 이동
7. `docs/2026-10-23`(슬라이드 도구 등)을 `docs/guides/legacy/2026-10-23/`로 이동 (`node_modules` 제외)
8. `docs/README.md`, `docs/prompts/README.md`에 구조·규약 요약 작성
9. 비어 있는 `docs/YYYY-MM-DD/` 일자 폴더 제거 (`manuals`·새 폴더 유지)
10. 과거 프롬프트 본문 안의 옛 경로 문자열은 대량 치환하지 않는다(이력).

## 유지할 것
- Ask → Plan → 확인 → 프롬프트 md → Agent 구현 순서
- 「복잡한 코드 제거 및 금지」 조항
- `docs/manuals/` 역할·내용(변환 스크립트 경로)
- domain/lib 제품 코드는 이 작업에서 변경하지 않음

## 이번 작업에서 만들지 않음
- 프롬프트 본문 일괄 내용 수정·병합
- manuals/node_modules·slides node_modules 삭제 정책 변경(gitignore 유지)
- 초소형 핫픽스 프롬프트 생략 예외 도입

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
- 신규 규약이 `AGENTS.md`·`work-prompt` 스킬에 반영됨
- `docs/prompts/`, `docs/guides/`, `docs/agent/`, `docs/manuals/` 구조
- 루트에 `docs/20??-??-??/` 일자 폴더가 없음
- `docs/README.md`·`docs/prompts/README.md` 존재
