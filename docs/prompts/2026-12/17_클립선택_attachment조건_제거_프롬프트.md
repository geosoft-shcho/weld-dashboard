# 클립 선택 attachment 조건 제거

## 목표
「클립 선택」활성·해제는 **서버 클립(`selectedClipId`)만** 본다. 임시 attachment 바 조건은 제거하되, 재탭 해제·없을 때 비활성 UX는 유지한다.

## 먼저 읽을 것
1. `video_multimodal_view_model.dart` — `hasTimelineToolSelection`, `didTapSelectTool`, `didTapBar`
2. `timeline_board_toolbar.dart` — 「클립 선택」버튼
3. 없음

## 현재 상태
- `hasTimelineToolSelection` = clipId **또는** attachmentId
- `didTapSelectTool` 해제가 attachmentId·relationSelected·clipDetail까지 비움
- 화면은 서버 클립만 쓰므로 attachment OR는 불필요

## 바꿀 것
1. `hasTimelineToolSelection` 제거. toolbar는 `canDeleteSelection`(`_selectedClipId.isNotEmpty`)만 사용.
2. `didTapSelectTool` 일반 모드: `_selectedClipId` 비어 있으면 return. 해제는 `_selectedClipId`·`_relationSelectedClipIds`·`_dropClipDetail()`만 (attachmentId는 이 경로에서 건드리지 않음).
3. `didTapBar`·`TemporaryAttachmentBar`·보드 attachment 분기는 유지(범위 밖).

## 유지할 것
- 관계 모드에서 「클립 선택」으로 관계 종료
- 선택 없을 때 버튼 `onPressed: null` 비활성
- 선택 있을 때 하이라이트·재탭 해제

## 이번 작업에서 만들지 않음
- 임시 바/Assets `didTapBar` 삭제·리팩터
- 같은 클립 재탭 해제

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
- `hasTimelineToolSelection` 없음
- 서버 클립 선택·재탭 해제·비활성 UX 유지
