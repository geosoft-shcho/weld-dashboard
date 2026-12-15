# GetRun 후 코멘트 사이드 리로드 복구

## 목표
GetRun **succeeded** 후 멀티모달 코멘트 사이드([`comments_side_body.dart`](lib/src/presentation/features/video_multimodal/widgets/comments_side_body.dart))도 권장 조회값(`onTimeline: true`, `includePlacements: true`)으로 ListComments를 다시 읽게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. [`lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart`](lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart) `_finishToolRun`
4. [`lib/src/presentation/features/video_multimodal/widgets/comments_side_body.dart`](lib/src/presentation/features/video_multimodal/widgets/comments_side_body.dart)

## 현재 상태
- 사이드는 `reloadCount: viewModel.commentListReloadCount`를 보고, 값이 바뀌면 `loadComments()`.
- GetRun succeeded에서 `_commentListReloadCount += 1`가 제거되어 사이드 리로드가 안 됨.
- 사이드 Args는 이미 `onTimeline: true`, `includePlacements: true`.

## 바꿀 것
1. `_finishToolRun` succeeded에서 GetTimeline 가드 뒤 `_commentListReloadCount += 1` 후 `_loadCommentBoardMarks()`.
2. `test/tool_run_test.dart` success 케이스에 `commentListReloadCount` 증가 기대 복구.
3. `./scripts/agent_check.sh test/tool_run_test.dart` 통과.

## 유지할 것
- CommentsSideBody의 onTimeline/includePlacements true
- 관리/상세 목록 기본 조회값
- failed/canceled에서 강제 ListComments 없음

## 이번 작업에서 만들지 않음
- 보드·사이드 단일 RPC 캐시 공유, pageSize·label_value_ids 변경

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh test/tool_run_test.dart` 통과
- GetRun succeeded 후 `commentListReloadCount`가 오른다
- 코멘트 사이드가 열려 있으면 ListComments가 onTimeline+placements로 다시 나간다
