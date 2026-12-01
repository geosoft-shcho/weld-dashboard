# 코멘트 등록 다이얼로그 너비 미반영 수정

## 원인

Fluent `ContentDialog` 기본 제약은 `kDefaultContentDialogConstraints` — **maxWidth: 368**.

```dart
constraints: constraints, // Container에 적용
```

content 안 `SizedBox(width: 720)`은 부모 max 368에 막혀 다이얼로그 껍질이 넓어지지 않는다. 이 앱에서도 넓은 다이얼로그는 content width가 아니라 `ContentDialog(constraints: BoxConstraints(maxWidth: …))`를 쓴다. (예: `accounts_admin_screen.dart`, `job_pass_tab.dart`)

## 목표

코멘트 등록 다이얼로그가 실제로 **720** 너비로 보이게 한다.

## 바꿀 것

1. `text_screen_comment_dialog.dart`의 `ContentDialog`에  
   `constraints: const BoxConstraints(maxWidth: 720)` 추가
2. content의 `SizedBox(width: 720)`은 유지 (기존 패턴과 맞춤)
3. `docs/2026-11-30/TextScreenCommentDialog_너비_constraints_프롬프트.md` 저장 후 구현

## 유지할 것

- 제목·입력·등록/취소 동작
- 다른 ContentDialog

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
- 코멘트 등록 다이얼로그가 약 720 너비로 보임
