# LabelCommentComposer FluentLocalizations 렌더 오류 수정

## 목표
멀티모달 사이드 패널 등 `WaveformMaterialScope` 아래에서 `LabelCommentComposer`의 Fluent `ComboBox`가 `No FluentLocalizations found`로 깨지지 않게 한다.

## 원인
- [multimodal_side_panel.dart](lib/src/presentation/features/video_multimodal/widgets/multimodal_side_panel.dart)가 패널 전체를 [WaveformMaterialScope](lib/src/presentation/core/widgets/waveform_material_scope.dart)로 감싼다.
- 그 scope의 `Localizations`는 Material/Cupertino/Widgets만 넣고 **FluentLocalizations를 빼서** 조상 Fluent 번역을 가린다.
- [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart)의 `ComboBox`가 그 트리 안에 있어 실패한다.

## 바꿀 것
파일: [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart)만.

라벨 `Row` + `ComboBox`를 아래처럼 감싼다.

```dart
Localizations(
  locale: const Locale('en'),
  delegates: const [
    FluentLocalizations.delegate,
    DefaultWidgetsLocalizations.delegate,
  ],
  child: Row( /* 라벨 + ComboBox */ ),
)
```

- `locale: en`은 `WaveformMaterialScope`와 맞춤 (Fluent `en` 지원).
- 본문 `TextField`는 기존처럼 `WaveformMaterialScope` 유지.
- API·레이아웃 구조(라벨 줄 / 입력 줄)는 유지.

## 유지할 것
- Fluent ComboBox UI·선택 안 함·deprecated `(숨김)` 표기
- 호출부 변경 없음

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
- Ask/코멘트 사이드에서 `LabelCommentComposer` 렌더 시 `No FluentLocalizations found`가 나지 않는다
