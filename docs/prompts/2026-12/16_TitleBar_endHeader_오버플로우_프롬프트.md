# TitleBar endHeader RenderFlex 오버플로우

## 목표
셸 `TitleBar` `endHeader`가 좁은 폭에서도 RenderFlex overflow 없이 보이도록 한다. 버튼·라벨이 넘치면 가로 스크롤로 맞춘다.

## 먼저 읽을 것
1. `lib/src/presentation/features/app_shell/shell_screen.dart` `TitleBar` / `endHeader`
2. fluent_ui `title_bar.dart` — `endHeader`가 Flexible 없이 Row에 들어가 고정 폭을 넘기면 overflow

## 현재 상태
- `endHeader`가 `Row(mainAxisSize: min)`으로 업로드·녹화·코멘트·세션·최신 업데이트 라벨을 나란히 둔다.
- TitleBar는 end 영역을 Expanded(flex:2)로 주지만 `endHeader` 자체는 flex가 아니라, 자식 intrinsic 폭이 남으면 overflow(예: 353px에 114px 초과).

## 바꿀 것
1. `shell_screen.dart` `endHeader`만: 부모 maxWidth를 지키는 `LayoutBuilder` + 가로 `SingleChildScrollView`(reverse: true로 우측 정렬 느낌 유지)로 감싼다.
2. 기존 자식 위젯·동작·문구는 유지한다.

## 유지할 것
- `leftHeader`, pane, 각 버튼/라벨 위젯 구현
- CatalogLookupFrame·CollectionCommandBar 레이아웃(이번 스택이 TitleBar인 경우만 고침)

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
- TitleBar endHeader가 좁은 폭에서 yellow/black overflow 없이 가로 스크롤로 수용
