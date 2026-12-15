# GetRun 성공 후 ListComments 리로드

## 목표
`RunService/GetRun`이 **succeeded**이면 기존처럼 `MediaComposeService/GetTimeline`을 다시 읽고, 같은 시점에 **`AssetService/ListComments`도 다시 읽어** 보드 마커·사이드 코멘트 목록이 도구 실행 결과(오토태깅 등)를 반영하게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. [`lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart`](lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart) `_finishToolRun`, `_replaceTimelineFromServer`, `_loadCommentBoardMarks`, `refreshAfterRecordingUpload` / `didFinishScreenComment`
4. [`test/tool_run_test.dart`](test/tool_run_test.dart) `GetRun success reloads the timeline`

## 현재 상태
- `_followToolRun` → GetRun → 종료 시 `_finishToolRun`.
- **succeeded** 분기: `await _replaceTimelineFromServer(clearHint: true)`만 호출 → GetTimeline 재조회. 패널 숨김.
- ListComments 경로(`_loadCommentBoardMarks`, `_commentListReloadCount` 증가)는 **호출되지 않음**.
- 비교: `refreshAfterRecordingUpload` / `didFinishScreenComment`는 `_commentListReloadCount += 1` 후 `_loadCommentBoardMarks()`로 ListComments를 다시 읽음.

## 바꿀 것
1. `_finishToolRun`의 `ToolRunStatus.succeeded`에서 GetTimeline 성공/시도 뒤, epoch·closed 가드 다음:
   - `_commentListReloadCount += 1` (사이드 `comments_side_body` 리로드 트리거)
   - `await _loadCommentBoardMarks()` (보드용 ListComments `onTimeline` + placements)
   - 다시 epoch·closed 가드 후 패널 숨김·`notifyListeners` (기존과 동일)
2. 패턴은 `refreshAfterRecordingUpload`와 맞춘다. GetTimeline 실패해도 ListComments는 시도한다(타임라인 힌트만 남기고 코멘트는 갱신).
3. `test/tool_run_test.dart`의 success 케이스에 ListComments/리로드 카운트 기대를 추가한다. counting use case 또는 `commentListReloadCount` 증가로 확인.
4. 확인 후 프롬프트를 `docs/prompts/2026-12/15_GetRun성공_ListComments리로드_프롬프트.md`에 저장한 뒤 구현.
5. `./scripts/agent_check.sh test/tool_run_test.dart` 통과.

## 유지할 것
- GetRun 폴링·실패/취소 분기, `_replaceTimelineFromServer` 자체.
- ListComments 필터(`onTimeline: true`, `includePlacements: true`)는 기존 `_loadCommentBoardMarks` 그대로.
- StartRun 대상·다이얼로그 UX 변경 없음.

## 이번 작업에서 만들지 않음
- ListRuns/패널 UI 개편, Assets 사이드 리로드, 로깅 print 추가, 다른 성공 경로 일괄 리팩터.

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
- `./scripts/agent_check.sh test/tool_run_test.dart` 통과
- GetRun succeeded 후 GetTimeline이 다시 호출된다 (기존)
- GetRun succeeded 후 ListComments(보드)와 사이드 코멘트 리로드 카운트가 증가한다
- failed/canceled에서는 ListComments를 강제 리로드하지 않는다
