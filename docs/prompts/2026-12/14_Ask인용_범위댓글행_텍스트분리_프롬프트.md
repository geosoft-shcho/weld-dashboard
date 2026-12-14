# Ask 인용 카드: 범위·댓글 행 + 텍스트 분리

## 목표
인용 카드에서 한 Row에 범위 버튼·댓글 버튼을 두고, 인용 텍스트는 클릭 없이 표시만 한다. 범위 버튼만 구간 이동을 한다.

## 바꿀 것
파일: ask_side_body.dart `_AskCitationCard` / `_AskCitationButton`

1. 인용 제목·텍스트: 비인터랙티브 `Text`
2. Row: 범위 버튼(`didTapCitation`) + 댓글 버튼(`showComposeReplyDialog`)
3. `_AskCitationButton`은 범위(시간)만 표시하는 버튼으로 축소

## 완료 확인
- `./scripts/agent_check.sh` 통과
- 범위 클릭만 이동, 텍스트는 클릭 없음
