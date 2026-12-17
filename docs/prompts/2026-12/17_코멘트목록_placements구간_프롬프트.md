# 코멘트 목록 placements 구간 표시

## 목표

사이드 코멘트 목록에서 `comment.placements`가 있으면 location 줄에 타임라인 **구간**(시점만이면 시각)이 보이게 한다.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/features/video_multimodal/widgets/screen_comment_list.dart`
4. 없음

## 현재 상태

- `locationParts`는 화면·클립·`playheadNs` 시각·차트·에셋·답글만 붙인다. placements는 보지 않는다.

## 바꿀 것

1. `locationParts`에 placements 조건 추가: **첫 placement**의 `timelineStartNs`/`timelineEndNs`(end&lt;start면 start)로 구간·시각 문자열을 넣는다.
2. location의 `playheadNs` 시각 줄은 제거한다(placements 구간과 중복).
3. 관련 단위 테스트가 있으면 기대값만 맞추고, 없으면 analyze만.

## 유지할 것

- 기존 화면·클립·차트·에셋·답글 표시
- `_playheadClock` 포맷

## 이번 작업에서 만들지 않음

- placement마다 location 줄을 여러 개 나열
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
- placements 있는 코멘트 타일에 구간(또는 시점)이 location에 보임
