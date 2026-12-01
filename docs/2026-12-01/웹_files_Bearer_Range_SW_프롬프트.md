# Web `/api/files` Bearer + Range (Service Worker)

## 목표
Web에서 `/api/files` 영상·내려받기가 **전체 파일을 JS 메모리(blob)에 올리지 않고**, 확인된 서버 동작(`Authorization: Bearer` + `Range` → `206`)을 쓰게 한다. 800MB+ 미리보기·시크·저장이 브라우저 스트리밍으로 가능하게 한다.

## 추천안 (C 확정)
**Service Worker**가 `tks.../api/files`(및 설정된 MediaTag base의 `/files`) 요청에 Bearer를 붙이고, `<video>`·다운로드는 **원본 https URL**을 쓴다. MSE는 이번 범위에서 만들지 않는다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `lib/src/presentation/core/authenticated_media.dart`
4. `lib/src/presentation/core/browser_open_url_web.dart`
5. `lib/src/presentation/features/work_detail/widgets/work_detail_chewie_stage.dart` / `multimodal_video_player.dart` `_createController`
6. `lib/src/data/datasources/local/auth_session_local_data_source.dart` (`flutter.auth.session.token`)
7. 없음 (서버 계약 변경 없음 — Range 206은 이미 확인됨)

## 현재 상태
- Web 영상: `createAuthenticatedMediaBlobPlaybackUrl` → `readBytes` 전체 GET → blob URL.
- Web 내려받기: `downloadBrowserUrl`도 동일하게 전체 fetch + blob + `<a download>`.
- `webInMemoryMediaMaxBytes`(1GB)로 미리보기·내려받기 차단.
- non-Web은 이미 `VideoPlayerController.networkUrl(..., Authorization Bearer)`.
- Service Worker 코드 없음. SW는 `localStorage`에 직접 못 들어가므로 토큰은 `postMessage`로 넘겨야 함.

## 바꿀 것

### 1. Service Worker
- `web/authenticated_files_sw.js` 추가.
- `fetch` 가로채기: MediaTag files URL(`*/api/files/*` 또는 설정된 files 경로)만.
- 원 요청의 `Range` 등 헤더는 유지하고 `Authorization: Bearer <token>`만 붙인 뒤 `event.respondWith`.
- `message`로 `{type:'auth-token', token}` / clear 수신·보관.

### 2. 등록·토큰 동기화 (web only)
- `web/index.html` 또는 얇은 web 헬퍼에서 SW 등록 (`scope`는 앱 루트).
- 로그인·복원·로그아웃 시 토큰을 SW에 `postMessage` (세션 저장/삭제 지점: AuthSession local/data source 또는 AuthSessionViewModel 한곳).
- stub: non-Web no-op.

### 3. Web 영상 — 원본 URL 재생
- Web에서 SW가 준비되면 blob 대신 **해석된 https content URL**로 `VideoPlayerController.networkUrl`.
- 대상:
  - `work_detail_chewie_stage.dart`
  - `multimodal_video_player.dart`
  - 파일 상세 미리보기는 위 Chewie 경로를 타므로 `asset_preview_pane.dart`의 **영상 too-large 분기 제거/완화** (SW 경로일 때 플레이어 표시).
- SW 실패 시에만 기존 blob 경로로 폴백 (폴백 시 기존 1GB 상한 유지).

### 4. Web 내려받기 — 메모리 blob 제거
- `browser_open_url_web.dart` `downloadBrowserUrl`: SW 사용 가능 시 원본 URL을 `<a>`/`window.open`으로 열어 브라우저 다운로드·스트림에 맡김 (전체 `readBytes` 금지).
- `asset_lookup_screen.dart` / `asset_lookup_detail_screen.dart`의 `isWebInMemoryMediaTooLarge` 선차단을 SW 경로에서는 하지 않음.
- 파일명: 서버 `Content-Disposition`이 있으면 그걸 쓰고, 없으면 현재 `fileName` 인자 best-effort (cross-origin `download` 속성 한계는 문서화).

### 5. 프롬프트 문서
- 확인 후 `docs/2026-12-01/웹_files_Bearer_Range_SW_프롬프트.md` 저장하고 그 문서만 구현.

## 유지할 것
- non-Web Bearer `httpHeaders` 재생.
- RPC Connect Bearer 인터셉터.
- 이미지/PDF/텍스트 미리보기의 기존 authenticated 로더(이번엔 영상·files 내려받기 중심). 필요 시 같은 SW가 files GET을 커버하면 자연히 이득.
- 서버 서명 URL·쿠키 게이트웨이 재도입 없음.

## 이번 작업에서 만들지 않음
- MSE/MediaSource 플레이어
- 서버 API·CORS·Content-Disposition 변경 요청 구현
- 오디오 `just_audio` 전용 경로 개편 (files URL이면 SW가 간접 커버할 수 있으나 별도 플레이어 리팩터 금지)
- 1GB 상수 자체를 모든 폴백 경로에서 삭제하는 대규모 UX 개편 (SW 성공 경로만 상한 우회)

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다. SW 등록/토큰 전달과 재생 URL 선택은 얇은 web/stub만.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과
- Chrome Network: 영상 재생 시 `/api/files`에 `Authorization` + `Range`, 응답 `206` (전체 파일 단일 200 blob fetch 없음)
- 파일 상세·작업 상세·멀티모달 Web 영상 재생
- 100MB+ / 가능한 대용량 내려받기 시 JS 전체 `readBytes` 없이 브라우저가 수신
- 로그아웃 후 files 요청이 401로 막히는지(토큰 clear) 확인
