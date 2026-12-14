# 사이드 코멘트 targets 클립 표시

## 목표
사이드 코멘트 목록 location 줄에서 기존 `playClipId` 표시를 유지하고, `targets`에 `clipId`가 있으면 그 ID도 함께 보이게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart` (`locationParts`, ~205)
4. `lib/src/presentation/features/video_multimodal/widgets/comments_side_body.dart` (리스트 호스트만 — 표시 로직 없음)
5. 계약·화면안: 없음

## 현재 상태
- `screen_comment_list.dart`: `locationParts`에 `playClipId`가 있을 때만 `클립 {id}`를 넣는다.
- 같은 타일에서 재생 가능 여부는 `targets.any((t) => t.clipId.isNotEmpty)`로 본다.
- 관계 코멘트처럼 `targets`에만 `clipId`가 있거나, `playClipId` 외 추가 클립이 있으면 location에 전부 보이지 않을 수 있다.
- `comments_side_body.dart`는 `ScreenCommentList`를 감싸기만 한다.

## 바꿀 것
1. `screen_comment_list.dart` `locationParts`:
   - 기존 `if (playClipId.isNotEmpty) '클립 ${playClipId}'` 유지
   - `targets`의 비어 있지 않은 `clipId`를 추가로 `클립 {id}`로 넣는다
   - `playClipId`와 같은 `clipId`는 중복 표시하지 않는다

## 유지할 것
- 재생 버튼 `hasTargetClip` / `onPlay` 흐름
- `comments_side_body` 구조와 인자
- Ask/답글·상세 화면·repository mapper

## 이번 작업에서 만들지 않음
- `playClipId` 산출 로직 변경
- 새 위젯·헬퍼 파일
- simple panel / comment detail 동기화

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과
- `playClipId`만 있으면 기존과 같이 `클립 {playClipId}` 표시
- `targets`에 클립 2개면 두 ID가 location에 보인다 (`playClipId`와 겹치면 한 번만)
