# Ask 인용 카드: 댓글 버튼을 행 trailing으로

## 목표
[`ask_side_body.dart`](lib/src/presentation/features/video_multimodal/widgets/ask_side_body.dart) `_AskCitationCard`에서 인용 버튼 아래 홀로 떨어진 「댓글 쓰기」를 없애고, **인용 행과 한 줄**로 묶어 레이아웃을 자연스럽게 한다.

## 현재 상태
```
[_AskCitationButton 전체 폭]
[댓글 쓰기]  ← Align 왼쪽, 별도 행
[상태/경고 힌트]
```
댓글 액션만 두 번째 줄에 있어 고아 버튼처럼 보인다.

## 권장 레이아웃
```
Row(
  Expanded(_AskCitationButton),   // 근거 선택·시크
  컴팩트 댓글 아이콘 버튼,         // trailing, 같은 높이 정렬
)
상태/경고는 그 아래 전폭 (기존과 동일)
```

- 인용 탭과 댓글 탭의 hit target를 분리한다 (한 TextButton에 넣지 않음).
- 댓글은 `Icon` + 짧은 라벨(`댓글`)의 `fluent.Button` 또는 아이콘만 있는 최소 버튼. 문구 「댓글 쓰기」는 「댓글」로 줄여 trailing 폭을 줄인다.
- `CrossAxisAlignment.stretch`로 인용·댓글 높이를 맞춘다.
- 등록 중일 때만 trailing 비활성·라벨 `…`/`등록 중` 유지.

## 바꿀 것
파일: [ask_side_body.dart](lib/src/presentation/features/video_multimodal/widgets/ask_side_body.dart)만.

1. `_AskCitationCardState.build`의 `Column` 상단을 `Row(Expanded(_AskCitationButton), 댓글 Button)`으로 교체.
2. 아래 `statusHint` / `warningHint` Padding는 그대로 전폭 유지.
3. `_AskCitationButton` API는 유지 (trailing은 카드에서만 조합).

## 유지할 것
- `showComposeReplyDialog` / `didSubmitCitationComment` 흐름
- 선택(accent) 스타일·시간 범위 표시
- `_fluentDialogContext` 사용

## 이번 작업에서 만들지 않음
- 공용 폼 다이얼로그 변경
- 다른 Ask 위젯·코멘트 사이드 레이아웃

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
- 각 근거 행에서 인용 영역과 댓글 버튼이 같은 줄에 보인다
- 인용 탭과 댓글 탭이 서로 다른 동작으로 유지된다
- 상태/경고 힌트는 행 아래에 보인다
