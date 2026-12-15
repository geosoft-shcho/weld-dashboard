# Comment.confidence 연동·검증

## 목표
List/Get 응답의 `Comment.confidence`(0~1, optional, 응답 전용)를 앱이 읽고, **고치지 않은 AI 코멘트**에만 신뢰도를 보여 준다. 연동 후 서버 가이드 기준 검증 시나리오를 쓰고 `#/comments`에서 확인한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `protos/mediatag/asset/v1/asset.proto` Comment.confidence(26)
4. `lib/src/domain/entities/screen_comment.dart`
5. `lib/src/data/repositories/remote_asset_upload_repository.dart` `_screenComment`
6. 화면: `comment_detail_screen.dart`, `comments_admin_screen.dart`, `simple_screen_comment_panel.dart`, `screen_comment_list.dart`
7. 계약: 사용자 제공 서버 연동 가이드(아래 규칙)

## 현재 상태
- 생성 코드 `asset.pb.dart`: `confidence` / `hasConfidence()` 이미 있음. **생성 파일은 수정하지 않음.**
- `ScreenComment`에 `confidence` 필드 없음.
- `_screenComment`가 `origin`·`runId`·`author`는 매핑하지만 `confidence`는 무시.
- Create/Update 요청에 confidence를 넣는 코드 없음(유지).
- 출처 뱃지(AI / AI · 사람 수정 / 사람)는 목록·상세에 이미 표시.
- 오토 태깅 StartRun UI·도구 번호는 이번 범위 밖(배포 시 도구 명칭 미정).

## 바꿀 것

### 1. 도메인
`screen_comment.dart`
- `final double? confidence` 추가(기본 `null`).
- 표시 조건 getter 하나:
  - `showsConfidence` = `origin == auto` && `updatedByAccountId == 0` && `confidence != null`
  - 가이드: 사람이 고친 태그(`updated_by` 있음)에는 표시하지 않음. MANUAL·값 없음도 숨김.
- 표시 문자열: `confidenceDisplayLabel` → `신뢰도 ${(confidence! * 100).round()}%` (`showsConfidence`일 때만 비지 않음).

### 2. 매핑
`remote_asset_upload_repository.dart` `_screenComment`
- `confidence: comment.hasConfidence() ? comment.confidence : null`
- Create/Update 경로에 confidence를 **넣지 않는다**(응답 전용).

### 3. 화면 표시 (기존 origin 자리에 맞춤)
- **코멘트 상세** `comment_detail_screen.dart`: 출처 메타 옆에 `showsConfidence`이면 `_MetaItem(label: '신뢰도', value: …)`.
- **코멘트 관리** `comments_admin_screen.dart`: 출처 열/뱃지 셀에서 AI이고 `showsConfidence`이면 신뢰도 문구를 출처 아래에 한 줄 추가(열 추가는 하지 않음).
- **심플 패널·사이드 목록** `simple_screen_comment_panel.dart`, `screen_comment_list.dart`: origin 뱃지 옆에 `showsConfidence`일 때만 짧은 텍스트.
- Create/Update 다이얼로그·요청 필드에 confidence 입력란을 **만들지 않음**.

### 4. 테스트
- `test/screen_comment_test.dart`에 `showsConfidence` / `confidenceDisplayLabel` 단위 케이스 소수 추가(AUTO+값 / AUTO+updatedBy / MANUAL / null).
- `ScreenComment(...)` 생성처는 optional이라 기존 호출은 그대로 두면 됨. 깨지면 기본값만 맞춤.

### 5. 검증 시나리오 문서
연동 후 `docs/prompts/2026-12/15_Comment_confidence_검증시나리오.md` 작성. 포함 항목:
- 응답 전용: Create/Update에 confidence 미전송(네트워크/코드 확인).
- 표시: AUTO·미수정·값 있음 → 신뢰도 보임; AUTO·사람 수정 → 숨김; MANUAL·값 없음 → 숨김.
- 오토 태깅 흐름(관찰): StartRun → GetRun → ListComments에 AUTO 라벨 코멘트(0건도 성공). 도구 번호 미정이면 전제에 「서버에 AUTO 샘플이 있을 때」로 제한.
- AI 코멘트 글(notes) 수정 불가·의견/피드백은 답글(기존 origin 가드 회귀).
- 자동: `./scripts/agent_check.sh` + `test/screen_comment_test.dart`.

### 6. 브라우저 검증
구현·시나리오 작성 후 `http://localhost:51805/#/comments`에서 커서 브라우저로 시나리오 중 표시·목록 항목을 진행하고 결과를 보고.

## 유지할 것
- 생성 코드 직접 수정 금지.
- origin / author / runId / externalId 기존 표시·매핑.
- AUTO notes 수정 가드, Create/Update 마스크 동작.
- 오토 태깅 StartRun UI·새 RPC·bbox 신뢰도 표시.

## 이번 작업에서 만들지 않음
- RunService 오토 태깅 실행 UI
- confidence를 Create/Update로 보내는 API
- bbox 오버레이에 신뢰도 점수
- 커밋·푸시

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
- `./scripts/agent_check.sh test/screen_comment_test.dart` 통과
- AUTO·미수정·confidence 있는 코멘트에만 신뢰도 % 표시
- AI · 사람 수정 / 사람 / 값 없음에서는 신뢰도 비표시
- Create·Update에 confidence 미포함
- 검증 시나리오 문서 저장
- `#/comments` 브라우저 시나리오 검증 결과 보고
