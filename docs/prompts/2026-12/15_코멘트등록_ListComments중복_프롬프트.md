# 코멘트 등록 ListComments(onTimeline) 중복 제거

## 목표
글 코멘트 등록 시 동일한 `ListComments(onTimeline: true)`가 두 번 나가지 않게 한다.

## 원인
1. `text_screen_comment_dialog` Create 성공 → `session.didUploadCompleted()` → 멀티모달 `didFinishScreenComment` → `_loadCommentBoardMarks`
2. 다이얼로그 `didSave: true` 반환 후 board/stage/clip_bar가 다시 `didFinishScreenComment` → `_loadCommentBoardMarks`

## 바꿀 것
1. `text_screen_comment_dialog.dart` 신규 Create 경로: `didUploadCompleted` 호출 제거. `didReloadCommentList` + `closeCommentOverlay(didSave: true)` 유지.
2. `_loadCommentBoardMarks`에 in-flight coalesce를 둬, 녹화 경로처럼 겹쳐도 RPC는 한 번만.

## 유지할 것
- 호출처(board/stage/clip_bar)의 `didSave` 후 `didFinishScreenComment`
- 녹화 `onUploaded` / `onUploadCompleted` 계약(글 전용 경로만 정리)
- 사이드 목록 `commentListReloadCount` 갱신(didFinishScreenComment)

## 이번 작업에서 만들지 않음
- pageSize 변경, 사이드 목록 jobId ListComments 통합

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
- 글 코멘트 등록 시 onTimeline ListComments가 실질 1회
