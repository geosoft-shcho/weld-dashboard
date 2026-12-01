# 화면 코멘트 — 간단 댓글 목록 UI

## 목표
ScreenCommentList가 붙은 화면(멀티모달 제외)에서 내용·작성자·수정자만 보이는 간단한 댓글 목록과 **코멘트 달기** 등록 버튼으로 통일한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart`
4. `quality_issue_screen.dart` · `pass_profile_screen.dart` · `asset_lookup_detail_screen.dart` · `comments_admin_screen.dart`
5. `text_screen_comment_dialog.dart`
6. 없음 (계약 추가 없음)

## 현재 상태
- ScreenCommentList: Expander·STT·인라인 수정·재생 버튼이 있는 상세형 타일
- 품질·패스·에셋·코멘트 관리가 이 목록을 씀. 에셋만 코멘트 달기 있음
- 멀티모달 `comments_side_body.dart`도 ScreenCommentList 사용(이번 제외)

## 바꿀 것
1. `screen_comment`에 간단 패널 위젯: 헤더(제목 + 코멘트 달기) · 목록 행(내용, 작성자, 수정자)
2. 품질·패스·에셋·코멘트 관리가 이 패널을 쓰게 교체(에셋의 중복 버튼은 패널로 합침)
3. 코멘트 관리는 선택(onSelect) 유지, 등록은 기존 글 다이얼로그

## 유지할 것
- 멀티모달 CommentsSideBody · 기존 ScreenCommentList(재생·STT·수정)
- Create/List API · session reloadToken

## 이번 작업에서 만들지 않음
- 멀티모달 사이드 코멘트 UI 변경
- 새 상태관리·추상 계층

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
- 품질·패스·에셋·코멘트 관리: 간단 목록 + 코멘트 달기
- 멀티모달 사이드 코멘트 파일 변경 없음
