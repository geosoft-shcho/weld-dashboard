# 차트 우클릭 코멘트 메뉴 Fluent 컨텍스트

## 목표
시계열 차트 우클릭 시 「코멘트 등록」 컨텍스트 메뉴가 WaveformMaterialScope 안에서도 뜨게 한다. 메뉴 선택 후 기존 prepare·등록 다이얼로그 흐름은 그대로 둔다.

## 먼저 읽을 것
- `lib/src/presentation/features/screen_comment/comment_register_context_menu.dart`
- `lib/src/presentation/core/widgets/waveform_material_scope.dart`
- `lib/src/presentation/core/widgets/waveform_channel_charts.dart` — `onSecondaryTapUp` → 메뉴
- `lib/src/presentation/features/asset_lookup/asset_attach_dialog.dart` — `_contextWithFluentLocalizations`
- `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart` — `_fluentDialogContext`

## 현재 상태
- 차트는 `WaveformMaterialScope`로 Material Localizations만 두고 FluentLocalizations를 가린다.
- `showCommentRegisterContextMenu`가 그 context로 Fluent `showDialog`를 호출해 메뉴가 실패·미표시된다.
- 메뉴 이후 `_didCommentAtTimeseriesChart`는 clip_bar Fluent context를 쓰므로 정상이다.

## 바꿀 것
- `comment_register_context_menu.dart`에서 `showDialog` 전에 FluentLocalizations가 보이는 조상(또는 rootNavigator) context를 고른다. 파일 안 private 함수만 쓴다.
- `useRootNavigator: true`로 연다.
- MediaQuery 위치 계산도 그 Fluent context 기준으로 한다.
- ViewModel·차트 콜백·마커 표시는 건드리지 않는다.

## 복잡한 코드 제거 및 금지
- 새 추상 계층·전략·팩토리·제네릭 헬퍼를 만들지 않는다.
- 공용 로컬라이제이션 패키지 파일을 만들지 않는다(메뉴 파일 안 private만).
- Material `showMenu`로 바꾸지 않는다.
- 새 상태관리·디자인 시스템·카드 UI를 도입하지 않는다.
- 요청 밖 리팩터·이름 정리·스타일 통일을 하지 않는다.
- ViewModel API·CreateComment context 스키마를 바꾸지 않는다.

## 완료 확인
- `./scripts/agent_check.sh`가 실패하지 않는다.
- 「바꿀 것」밖 파일이 바뀌지 않았다.
- 「복잡한 코드 제거 및 금지」를 어기지 않았다.
- 펼친 시계열 채널 차트 우클릭 → 「코멘트 등록」 메뉴 → 선택 시 등록 다이얼로그.
- 메뉴 바깥 클릭 시 prepare/다이얼로그 없음.
