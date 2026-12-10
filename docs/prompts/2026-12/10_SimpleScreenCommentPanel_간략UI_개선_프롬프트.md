# SimpleScreenCommentPanel 간략 UI 개선

## 목표
작업 상세·파일 상세에서 사용하는 `SimpleScreenCommentPanel`을 `ScreenCommentList`보다 간략한 목록 형태로 개선해 `AssetService/ListComments` 응답 정보(본문 2줄 요약, 코멘트 상세 바로가기, STT 상태 배지, 관련 에셋 버튼, STT 노트 2줄 미리보기)를 한눈에 파악할 수 있게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/screen_comment/simple_screen_comment_panel.dart`
4. 없음

## 현재 상태
- `simple_screen_comment_panel.dart`: 본문 전체, 메타 텍스트, 컨텍스트, `targets`와 `[멀티모달 이동]` 버튼만 표시하며, `코멘트 상세` 이동 버튼, STT 상태 배지, 관련 에셋(`videoAssetId`/`audioAssetId`/`subtitleAssetId`) 버튼, `notes` 미리보기가 없다.

## 바꿀 것
1. `_SimpleCommentRow`의 상단 본문을 `maxLines: 2, overflow: TextOverflow.ellipsis`로 간략 표기하고, 우측에 `코멘트 상세 #<id>` 버튼(`didTapOpenCommentDetail`)을 추가한다.
2. 메타 줄에 `sttLabel`이 `'없음'`이 아니면 상태별 색상의 `STT <상태>` 배지를 표시한다.
3. `videoAssetId`, `audioAssetId`, `subtitleAssetId`가 있으면 컴팩트 버튼(`영상 #...`, `음성 #...`, `자막 #...`)으로 표시하고 클릭 시 `didTapOpenAssetDetail`로 이동한다.
4. `notes` 중 `source == 'stt'` 항목이 있으면 최대 2줄 미리보기와 나머지 건수(`외 N건`)를 간략 표시한다.

## 유지할 것
- 기존 `onSelect` (`멀티모달 이동`), `targets` 요약 및 `작업 상세` 이동, `canManage`일 때 수정/삭제 동작

## 이번 작업에서 만들지 않음
- 인라인 답글 목록·등록 UI (상세/사이드 목록 역할 유지)

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- `./scripts/agent_check.sh test/screen_comment_test.dart` 통과
- 작업 상세 코멘트 탭 및 파일 상세에서 간략 UI(본문 2줄·코멘트 상세·STT 배지·관련 에셋·노트 미리보기) 정상 표시 확인
