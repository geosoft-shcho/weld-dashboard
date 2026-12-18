# 코멘트 body가 없을 때 표시값

## 목표
`body`가 비어 있고 `auto` 노트만 있는 코멘트(AI 생성 등)도 코멘트 목록 헤더에 「코멘트 없음」 대신 내용을 보여 준다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/domain/entities/screen_comment.dart` — `displayBody`, `notes`, `labelPathLeaf`
4. `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart` — 헤더 `Text(body)` (`body = widget.comment.displayBody`)
5. `displayBody` 사용처: `comment_board_marks.dart`, `comments_admin_screen.dart`, `simple_screen_comment_panel.dart`, `comment_detail_screen.dart`
6. 없음(서버 계약 변경 없음)

## 현재 상태
- `displayBody`: 삭제면 「삭제된 코멘트」 → `source == 'typed'` 노트 → `body` → 「코멘트 없음」.
- 예시 응답(commentId 318)은 `body` 없음, `notes: [{source: auto, text: …}]`, `labelPath: [상황, 이상 유형, 특이사항 없음]` → 「코멘트 없음」으로 보인다.

## 바꿀 것
1. `ScreenComment.displayBody` 대체 순서를 아래로 바꾼다.
   1. 삭제면 「삭제된 코멘트」
   2. `typed` 노트(비지 않은 것) 이어붙임
   3. `body`
   4. `typed`가 아닌 노트(`auto`, `stt` 등) 중 첫 번째 비지 않은 text
   5. `labelPathLeaf`
   6. 「코멘트 없음」
2. 같은 getter를 쓰는 화면(보드 툴팁·관리 표·상세·사이드)은 그대로 같은 값을 보여 준다(별도 분기 없음).
3. `test/screen_comment_test.dart`에 대체 순서 단위 테스트를 추가한다.

## 유지할 것
- 헤더 `Text` 스타일·한 줄 말줄임
- 펼침 영역 노트 목록 표시
- `body`·`typed` 노트가 있을 때의 기존 표시

## 이번 작업에서 만들지 않음
- 서버에 body 채우기, 노트 편집 UI 변경
- 화면별 다른 표시 규칙

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh test/screen_comment_test.dart` 통과
- commentId 318 같은 AUTO 코멘트가 목록 헤더에 auto 노트 문장으로 보인다
- body·노트·라벨 모두 없으면 「코멘트 없음」
