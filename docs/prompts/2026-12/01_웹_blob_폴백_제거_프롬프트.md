# Web blob 비상 경로 제거

## 목표
Web `/api/files` **영상 재생·내려받기**에서 전체 fetch→blob 폴백과 `webInMemoryMediaMaxBytes` 차단을 없앤다. SW가 Bearer를 붙인 **원본 URL만** 쓴다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/core/authenticated_media.dart`
4. `lib/src/presentation/core/browser_open_url_web.dart`
5. `lib/src/presentation/features/work_detail/widgets/work_detail_chewie_stage.dart` / `multimodal_video_player.dart`
6. 없음

## 현재 상태
- SW 준비 시 원본 URL, 실패 시 `createAuthenticatedMediaBlobPlaybackUrl` 폴백.
- 내려받기도 SW면 URL 오픈, 아니면 전체 `readBytes`+blob.
- UI가 `canStream… && isWebInMemoryMediaTooLarge`로 1GB 차단.
- 이미지·PDF는 `readAuthenticatedMediaBytes` 유지(이번 제거 대상 아님).

## 바꿀 것
1. `authenticated_media.dart`: Web 재생은 항상 `resolveContentUrl`만 반환. `createAuthenticatedMediaBlobPlaybackUrl`·`webInMemoryMediaMaxBytes`·too-large 예외/문구·`ensureAuthenticatedMediaFitsInMemory` 중 **영상/내려받기 전용**으로만 쓰이던 것 제거. (이미지·PDF용 `readAuthenticatedMediaBytes`는 유지)
2. Chewie/멀티모달 Web: blob URL·`_blobUrl` revoke 분기 제거, 원본 URL만 `networkUrl`.
3. `browser_open_url_web.dart`: 내려받기는 SW 토큰 동기화 후 원본 URL `<a>`만. 전체 bytes blob 경로 삭제.
4. `asset_preview_pane.dart` / 목록·상세: 용량 too-large 선차단·안내 UI 제거. 영상은 항상 플레이어.
5. SW 미준비 시에도 blob으로 돌아가지 않는다. 등록·토큰 sync를 재생/다운로드 직전에 한 번 더 시도하고, 실패하면 기존처럼 재생/다운로드 에러로 드러낸다.
6. 프롬프트 `docs/2026-12-01/웹_blob_폴백_제거_프롬프트.md` 저장 후 그 문서만 구현.

## 유지할 것
- Service Worker Bearer 주입
- non-Web `httpHeaders` Bearer 재생
- 이미지·PDF·텍스트의 `readAuthenticatedMediaBytes` 경로
- blob 헬퍼 파일이 다른 곳에 안 쓰이면 호출만 제거하고, 미사용이면 파일도 정리

## 이번 작업에서 만들지 않음
- MSE, 서버 서명 URL
- 이미지/PDF를 SW Range로 바꾸는 작업
- 새 디자인/상태관리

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
- Web 영상/내려받기 코드 경로에 전체 blob fetch 폴백 없음
- `webInMemoryMediaMaxBytes` 및 too-large 선차단 UI 없음
- 이미지·PDF 미리보기는 기존처럼 동작
