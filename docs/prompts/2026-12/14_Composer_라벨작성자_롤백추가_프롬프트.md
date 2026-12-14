# LabelCommentComposer 롤백 + 라벨·작성자 선택

## 목표
Fluent ComboBox·Localizations 작업을 되돌리고, 공통 [`LabelCommentComposer`](lib/src/presentation/core/widgets/label_comment_composer.dart)에 **라벨 + 작성자** Material 드롭다운을 둔다. 답글/인용 등록 시 선택한 작성자를 `authorAccountId`로 넘긴다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (워킹 트리 밖 Intro)
3. [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart) (현재 Fluent)
4. HEAD 커밋 버전 `f9a6e13`의 동일 파일 (롤백 기준)
5. [text_screen_comment_dialog.dart](lib/src/presentation/features/screen_comment/text_screen_comment_dialog.dart) `_loadAuthorsIfAllowed`
6. [create_screen_comment_use_case.dart](lib/src/domain/use_cases/create_screen_comment_use_case.dart) `authorAccountId`

## 현재 상태
- Composer: Fluent `ComboBox` + `FluentLocalizations` 래핑 (사이드 패널 `WaveformMaterialScope`와 충돌 이슈 있었음)
- 롤백 전(HEAD): Material `DropdownButtonFormField` 라벨 + TextField + 버튼, 전부 `WaveformMaterialScope` 안
- `createReply` / `didSubmitCitationComment`는 `labelValueId`만 받고 `authorAccountId` 미전달
- UseCase/리포지토리는 `authorAccountId` 이미 지원

## 바꿀 것

### 1. Composer 롤백 + 작성자 드롭다운
파일: [label_comment_composer.dart](lib/src/presentation/core/widgets/label_comment_composer.dart)

- Fluent import·`ComboBox`·`Localizations` 래핑 제거 → HEAD와 같이 Material `DropdownButtonFormField`로 복귀
- API 추가:
  - `authorOptions` (`List<AssignableAuthor>`, 기본 `const []`)
  - `selectedAuthorAccountId` (기본 `''`)
  - `onAuthorChanged` (`ValueChanged<String>?`)
- 레이아웃 (`WaveformMaterialScope` Column):
  1. 라벨 드롭다운 (기존)
  2. `authorOptions`가 비어 있지 않을 때만 작성자 드롭다운 (힌트 `작성자 선택`, 항목은 displayName / accountId)
  3. TextField + 제출 버튼
- 작성자 목록이 비면 작성자 UI 숨김 (등록 다이얼로그와 동일)

### 2. 등록 API에 authorAccountId
- [screen_comment_list_view_model.dart](lib/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart) `createReply`: `authorAccountId` 파라미터 추가 → `CreateScreenCommentUseCase.execute`에 전달
- [video_multimodal_view_model.dart](lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart) `didSubmitCitationComment`: `authorAccountId` 추가 → **사용자 답글** `execute`에 전달 (부모 근거 코멘트는 기존대로)

### 3. 호출부 연동
작성자 로드: `AuthSessionViewModel.user?.hasCommentAuthor == true`일 때만 `ListAssignableAuthorsUseCase`, 기본 선택은 본인 `accountId` (텍스트 등록 다이얼로그와 동일). 실패 시 목록 비움.

| 호출부 | 작업 |
|--------|------|
| [comment_detail_screen.dart](lib/src/presentation/features/screen_comment/comment_detail_screen.dart) | `_loadAll`에서 authors 로드, Composer에 연결, `createReply`에 author 전달, 성공 시 선택 초기화 |
| [screen_comment_list.dart](lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart) | 리스트 바디에서 authors 1회 로드 → tile/Composer에 전달, `createReply`에 author 전달 |
| [ask_side_body.dart](lib/src/presentation/features/video_multimodal/widgets/ask_side_body.dart) | citation 카드에서 authors 로드·Composer 연결, `didSubmitCitationComment`에 author 전달 |

## 유지할 것
- 라벨 옵션·선택·제출 기존 계약
- 등록/수정 다이얼로그 자체는 Composer로 교체하지 않음

## 이번 작업에서 만들지 않음
- Fluent ComboBox 재도입
- `WaveformMaterialScope` / 사이드 패널 Localizations 구조 변경
- 작성자 권한 정책 변경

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
- Composer에 Fluent ComboBox/`FluentLocalizations` 래핑이 없다
- 작성자 권한이 있으면 라벨·작성자 Material 드롭다운이 함께 보인다
- 답글/인용 등록 시 선택한 `authorAccountId`가 create API로 전달된다
