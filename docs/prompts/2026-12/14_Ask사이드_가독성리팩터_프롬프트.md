# ask_side_body.dart 가독성 리팩터

## 목표
[ask_side_body.dart](lib/src/presentation/features/video_multimodal/widgets/ask_side_body.dart)만 손본다. 동작·API·레이아웃 결과는 같고, `build` 중첩과 긴 블록을 나눠 읽기 쉽게 한다.

## 현재 상태
- `AskSideBody` body가 삼중 삼항(`loading` / `empty` / `list`)으로 한 덩어리
- foot 입력 줄이 `build` 안에 길게 인라인
- `_AskCitationCardState.build`에 제목·범위/댓글 Row·상태·경고가 한꺼번에 있음
- 파일 하단 헬퍼(`_citationTitle`, `_fluentDialogContext` 등)는 이미 분리됨

## 바꿀 것 (같은 파일, 동작 동일)

1. **`_AskSideBodyState`**
   - `_buildBody(...)` : loading / empty / list 분기
   - `_buildComposer()` : foot 입력 Row
   - `build`는 `SidePanelFrame(head, body: _buildBody, foot: _buildComposer)`만

2. **`_AskCitationCardState`**
   - `_buildTitle()` / `_buildActionRow()` / `_buildHints()`로 분리
   - 댓글 fluent.Button은 `_AskCitationCommentButton` private 위젯으로 빼 라벨·아이콘 묶음 명확화
   - `_registerComment` 로직·상태 필드는 유지

3. **정리만**
   - 사용하지 않는 import가 생기면 제거
   - 이름·스타일 전역 통일, 다른 파일 이동, 공용 헬퍼 승격은 하지 않음

## 유지할 것
- `didSendAsk` / `didTapCitation` / `didSubmitCitationComment` / `showComposeReplyDialog`
- 인용 텍스트(비클릭) + 범위·댓글 한 줄 레이아웃
- `_fluentDialogContext` 동작

## 이번 작업에서 만들지 않음
- 새 파일·폴더 분리
- UI 동작·카피 변경
- `screen_comment_list` 등과 Fluent 문맥 헬퍼 공용화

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
- Ask 사이드: 질문 전송, 인용 범위 이동, 댓글 다이얼로그가 이전과 같다
- 파일 수가 늘지 않았다 (`ask_side_body.dart`만 변경)
