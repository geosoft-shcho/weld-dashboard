# AuthenticatedChewieStage 공통 추출·사용처 축소

## 목표
품질 이슈·에셋 상세만 공통 Chewie 스테이지를 쓰고, 작업 상세는 더 이상 이 위젯에 의존하지 않는다. 파일은 `presentation/core/widgets`에 둔다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기)
3. `work_detail_chewie_stage.dart`, `work_detail_media_viewers.dart`, `quality_video_host.dart`, `asset_preview_pane.dart`, `multimodal_video_player.dart`, `waveform_material_scope.dart`
4. 계약·화면안: 없음

## 현재 상태
- `lib/src/presentation/features/work_detail/widgets/work_detail_chewie_stage.dart`: `WorkDetailChewieStage` + `VideoPlaybackClock`. Web은 `resolveAuthenticatedMediaPlaybackUrl`, 빌드 시 `WorkDetailMaterialScope`로 Chewie 감쌈.
- 실제 마운트: `quality_video_host.dart`, `asset_preview_pane.dart`, `work_detail_media_viewers.dart`의 `WorkDetailVideoViewer`.
- `multimodal_video_player.dart`: 스테이지를 자식으로 쓰지 않음. `VideoPlaybackClock`만 import.
- 가이드라인: 공통 위젯은 `lib/src/presentation/core/widgets/`. `WaveformMaterialScope`는 `WorkDetailMaterialScope`와 동일 역할.

## 바꿀 것
1. `WorkDetailChewieStage` 본문을 `lib/src/presentation/core/widgets/authenticated_chewie_stage.dart`로 이동하고 `AuthenticatedChewieStage`로 개명. `VideoPlaybackClock` 동봉.
2. 내부 `WorkDetailMaterialScope` → `WaveformMaterialScope`.
3. `QualityVideoHost`, `AssetPreviewPane` import·위젯명을 새 경로/타입으로 교체.
4. `MultimodalVideoPlayer`의 `VideoPlaybackClock` import만 새 파일로 교체.
5. `WorkDetailVideoViewer`에서 Chewie 제거, 비디오 슬롯은 안내 플레이스홀더.
6. `work_detail_chewie_stage.dart` 삭제. 남은 `WorkDetailChewieStage` / 구 경로 참조 제거.

## 유지할 것
- Web SW URL / native Bearer `_createController` 동작
- seekToken·playbackToken·onClock API 의미
- 품질·에셋에서의 실제 재생
- `WorkDetailMaterialScope` 파일 및 다른 화면의 사용
- 멀티모달 자체 플레이어

## 이번 작업에서 만들지 않음
- 작업 상세 video 탭/VM/라우트 삭제
- MaterialScope 통합 rename
- MultimodalVideoPlayer와 스테이지 통합
- SW/인증 미디어 로직 변경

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
- 품질 이슈·에셋 상세 영상만 `AuthenticatedChewieStage` 사용
- 작업 상세 비디오 탭은 재생기 없이 안내만
- `work_detail_chewie_stage.dart` 및 `WorkDetailChewieStage` 참조 없음
