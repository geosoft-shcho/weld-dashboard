# S7-2 STT 미실행 구분 UX

## 목표
글만 코멘트(audio 없음)는 「STT 없음」, 음성은 있는데 run이 없으면 「맡기지 못함」으로 나눠 S7-2 구분을 맞춘다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/domain/entities/screen_comment.dart`
4. `lib/src/data/repositories/remote_asset_upload_repository.dart`
5. `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart`

## 현재 상태
- `!hasRun`이면 전부 `missing` → 「맡기지 못함」
- 글만과 STT 미탁송이 같은 라벨

## 바꿀 것
1. `ScreenCommentSttKind.notRun` + 라벨 `STT 없음`
2. `_screenComment`: run 없음 + `audioAssetId == 0` → `notRun`, 아니면 `missing`
3. `ScreenCommentList` `_statusColor`: `STT 없음`은 `STATUS_OFF`

## 유지할 것
- CreateComment·GetRun 비대기, tag 클립, 단순 패널 STT 미표시

## 이번 작업에서 만들지 않음
- SimpleScreenCommentPanel·관리 테이블 STT 칸
- 새 추상 계층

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
- 글만: `STT 없음` / 음성·run 없음: `맡기지 못함` / 처리 중·완료 유지
