# Web in-memory 미디어 상한 1GB

## 목표
Web에서 Bearer로 통째로 받아 blob 재생·내려받기하는 `/api/files`의 상한을 **1GB**로 올려, 약 802MB 영상(예: asset 24148)이 파일 상세 미리보기에서 용량 안내 대신 재생을 시도하게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/core/authenticated_media.dart`
4. 없음 (계약 변경 없음). 참고: `docs/2026-11-25/대용량_미디어_브라우저한계_프롬프트.md`는 당시 100MB 작업 기록으로 유지

## 현재 상태
- `authenticated_media.dart`: 워킹 트리에 이미 `webInMemoryMediaMaxBytes = 1024 * 1024 * 1024`로 수정됨(미커밋). HEAD는 `100 * 1024 * 1024`.
- `isWebInMemoryMediaTooLarge` / 미리보기·내려받기 UI는 이 상수만 참조. 테스트에 100MB 하드코딩 없음.
- 재생 방식은 그대로 전체 fetch → blob. 스트리밍·서명 URL 없음.

## 바꿀 것
1. `authenticated_media.dart`의 `webInMemoryMediaMaxBytes`를 `1024 * 1024 * 1024`(1GB)로 확정한다. (로컬 diff가 맞으면 유지)
2. 확인된 프롬프트를 `docs/2026-12-01/웹_인메모리_미디어_상한_1GB_프롬프트.md`에 저장한 뒤, 그 문서만 보고 반영·검증한다.

## 유지할 것
- `isWebInMemoryMediaTooLarge` / 안내 문구 / 미리보기·내려받기 분기 구조
- Bearer → blob 재생·내려받기 경로
- 과거 `docs/2026-11-25/*` 작업 기록 내용(히스토리 문서 수정 없음)

## 이번 작업에서 만들지 않음
- Range/MSE 스트리밍, 서명 URL, 프록시·쿠키 게이트웨이
- 상한 UX 문구 개편, 진행률 UI
- 2GB+ 파일 지원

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과 (이번엔 해당 테스트 없음)
- `webInMemoryMediaMaxBytes == 1GB`이고, 802MB asset은 `isWebInMemoryMediaTooLarge`가 false
- Chrome 파일 상세: 802MB 영상이 「파일이 너무 큽니다」 대신 플레이어 로드를 시도 (수신·재생은 네트워크/메모리에 따름)
