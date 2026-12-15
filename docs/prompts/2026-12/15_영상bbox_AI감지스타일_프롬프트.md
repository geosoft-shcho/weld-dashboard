# 영상 bbox — AI 감지 스타일 UI

## 목표

stub_video_comment_overlay의 마름모+떠있는 칩을 제거하고, 객체 감지 UI처럼 밝은 박스·모서리 브라켓·박스 좌상단 flush 라벨 스트립으로 다시 그린다. 표시 데이터(라벨·commentId·locator)는 유지한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/widgets/stub_video_comment_overlay.dart`
4. `lib/src/presentation/features/video_multimodal/widgets/multimodal_studio_palette.dart`
5. 없음

## 현재 상태

- GRAPE stroke + 상단 마름모 + 마름모 옆 떠 있는 다크 칩
- AI 감지 UX와 다름

## 바꿀 것

1. `_StubCommentPainter`
   - `_drawDiamond` 삭제
   - `_drawDetectionBox`: 옅은 fill + 1.5~2px stroke(`KALE_300`)
   - `_drawCornerBrackets`: 각 모서리 짧은 L
   - `_drawCaption`: rect **위쪽 바깥 좌측**에 flush 라벨 스트립(배경=`KALE_300` 불투명, 텍스트 검정/거의 검정). 줄: 라벨 · `#id` · locator
   - draft도 동일 stroke 실선으로 통일
2. 데이터 필드·`StubVideoCommentBox`·ViewModel 유지

## 유지할 것

- 우클릭 드래그 등록·필터·표시 필드(라벨/id/locator)
- 타임라인 보드 마커 스타일

## 이번 작업에서 만들지 않음

- 새 디자인 시스템/색 토큰 파일
- 신뢰도(confidence) 점수(데이터 없음)
- 커밋·푸시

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
- 영상 위 bbox가 검출 박스+코너+좌상단 라벨 스트립으로 보임
- 마름모 없음, 라벨·commentId·locator 문구 유지
- draft 드래그 rect도 동일 톤
