# GetRun 후 ListComments 이중 요청·조회값 수정

## 목표
GetRun **succeeded** 뒤 ListComments가 서로 다른 두 요청으로 나가지 않게 하고, 멀티모달 권장 값 **`onTimeline: true`, `includePlacements: true`** 로 맞춘다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. [`lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart`](lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart) `_finishToolRun`, `_loadCommentBoardMarks`
4. [`lib/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart`](lib/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart)
5. [`docs/guides/2026-12-08_코멘트 대상 · 관계 · 클립 규칙 변경 안내.md`](docs/guides/2026-12-08_코멘트%20대상%20·%20관계%20·%20클립%20규칙%20변경%20안내.md)

## 현재 상태
- GetRun succeeded → `_loadCommentBoardMarks()` → `ListComments(jobId, onTimeline: true, includePlacements: true)`
- 이어서 `_commentListReloadCount += 1` → 사이드 `ScreenCommentList` → `execute(jobId:)` 기본값 → `onTimeline: false`, `includePlacements: false`

## 바꿀 것
1. `ScreenCommentListArgs`에 `onTimeline` / `includePlacements`(기본 `false`) 추가. job 목록 `execute`에 전달.
2. `ScreenCommentList`에 동일 파라미터 추가 후 Args로 넘김.
3. `CommentsSideBody`만 `onTimeline: true`, `includePlacements: true` 전달.
4. GetRun succeeded: `_loadCommentBoardMarks()` 유지, `_commentListReloadCount += 1` 제거.
5. `test/tool_run_test.dart` success 케이스의 `commentListReloadCount` 증가 기대 제거.
6. `./scripts/agent_check.sh test/tool_run_test.dart` 통과.

## 유지할 것
- `_loadCommentBoardMarks`의 onTimeline+placements
- GetTimeline `_replaceTimelineFromServer`
- 관리/상세/listAll ScreenCommentList 기본 조회
- failed/canceled에서 ListComments 강제 리로드 없음

## 이번 작업에서 만들지 않음
- label_value_ids 태그 전용 조회 통합, pageSize 변경, 보드·사이드 단일 캐시 공유 리팩터, 추론 패널 UI

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` / `test/tool_run_test.dart` 통과
- GetRun succeeded 후 ListComments는 **onTimeline+includePlacements** 한 경로(보드)로 나감
- 멀티모달 코멘트 사이드 최초/리로드 조회도 동일 권장 값
- 관리·상세 코멘트 목록 조회값은 변하지 않음
