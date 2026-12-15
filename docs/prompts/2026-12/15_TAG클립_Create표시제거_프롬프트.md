# TAG Create 분기·GetTimeline 표시 제거

## 목표

- **Create:** 제품에서 쓰이지 않는 `kind: tag` CreateClip 전용 분기 삭제
- **표시:** GetTimeline으로 받은 TAG 클립을 타임라인 보드에 올리지 않음
- **유지:** 선택 클립 `UpdateClip(labelValueId/구간)`, 상세 `sourceClipId`/`labelValueId`, enum·proto 매핑(업데이트·상세용)

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/presentation/features/video_multimodal/video_multimodal_view_model.dart`
4. `lib/src/domain/use_cases/create_clip_use_case.dart`
5. `lib/src/data/repositories/remote_job_timeline_repository.dart`
6. `docs/guides/2026-12-14_태그 코멘트 변경 안내.md` §7 레거시

## 바꿀 것

1. GetTimeline `_clipFrom`: `kind == TimelineClipKind.tag`이면 `null` 반환
2. VM: LIKE/DISLIKE/COMMENT 상수, `_isLegacyFeedbackTagTrack`, `createTimelineClip` tag 분기 삭제
3. CreateClipUseCase: TAG 전용 규칙 제거
4. `_clipWholeForScreenComment`의 tag 케이스 제거
5. 관련 테스트 수정

## 유지할 것

- clip_detail_sections TAG label/sourceClipId
- updateTimelineClip / attach·detach label
- job_timeline_edit_requests CLIP_KIND_TAG 매핑
- switch exhaustiveness용 tag 색/라벨 case

## 이번 작업에서 만들지 않음

- TimelineClipKind.tag enum 삭제
- 서버 API·proto 변경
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

- `./scripts/agent_check.sh` (+ 관련 test) 통과
- GetTimeline TAG 클립은 보드에 안 보임
- VM에 LIKE/DISLIKE/`_isLegacyFeedbackTagTrack`/`createTimelineClip` tag 분기 없음
