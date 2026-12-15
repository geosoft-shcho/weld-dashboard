# UpdateComment 실패 다이얼로그

## 목표
`AssetService/UpdateComment`가 실패하면(예: `invalid_argument` / `잘못된 요청: 도구가 만든 코멘트에는 작성자를 지정하지 못함`) **실패 ContentDialog**로 서버 원인을 보여 준다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. `remote_asset_upload_repository.dart` updateScreenComment
4. `screen_comment_list_view_model.dart` updateBody / updateLabel
5. comment_detail_screen / screen_comment_list / simple_screen_comment_panel / text_screen_comment_dialog

## 현재 상태
- updateScreenComment: `AssetUploadException(error.toString())`
- updateBody/updateLabel: 고정 문구만 failureByCommentId, 다이얼로그 없음

## 바꿀 것
1. 리포지토리 ConnectException → message trim
2. updateBody/updateLabel → Future<String?> (실패 시 message)
3. 호출처 ContentDialog(저장 실패 + message + 확인)
4. text_screen_comment_dialog Update 경로도 다이얼로그
5. 공용 top-level 실패 다이얼로그 함수(기존 screen_comment 쪽)
6. `./scripts/agent_check.sh`

## 유지할 것
- Update 성공 경로, Create/Delete 일괄 변경 없음

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- UpdateComment 실패 시 다이얼로그에 서버 message가 보인다
- `./scripts/agent_check.sh` 통과
