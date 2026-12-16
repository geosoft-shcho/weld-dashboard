# 에셋 내려받기 Bearer

## 목표
에셋 관리 상세·목록·미리보기의 「내려받기」가 `https://tks.faivv.ai/api/files/...`에 `Authorization: Bearer`를 붙여 401(`unauthenticated`) 없이 저장되게 한다.

## 먼저 읽을 것
1. `lib/src/presentation/core/browser_open_url_web.dart` — `downloadBrowserUrl`
2. `lib/src/presentation/core/authenticated_media.dart` — `readAuthenticatedMediaBytes`
3. `web/authenticated_files_sw.js` — `/api/files` fetch 가로채기
4. 호출부: `asset_lookup_detail_screen.dart`, `asset_lookup_screen.dart`, `asset_preview_pane.dart`

## 현재 상태
- `downloadBrowserUrl`이 SW 토큰 동기화 후 **원본 cross-origin URL**을 `<a href>`로 연다.
- 페이지 SW는 **교차 출처 navigation/다운로드**를 가로채지 못한다. Bearer 없이 GET → `{"code":"unauthenticated","message":"로그인이 필요함"}`.
- `<video>` 등 서브리소스 fetch는 SW가 가로채므로 재생과 내려받기 동작이 어긋난다.
- `readAuthenticatedMediaBytes` / `MediaTagDataSource.readBytes`는 이미 Bearer를 붙인다.

## 바꿀 것
1. `browser_open_url_web.dart`의 `downloadBrowserUrl`: http(s)면 `readAuthenticatedMediaBytes`(또는 동일 Bearer `readBytes`)로 받은 뒤 Blob → object URL → `<a download>`로 저장. 끝나면 object URL revoke.
2. cross-origin 원본 URL을 `<a href>`/`window.open`으로 여는 경로 제거(무인증 401만 반복됨).
3. stub 시그니처·호출부 UI는 유지.
4. 새 헬퍼 파일·추상 계층 없이 이 파일 안에서 Blob/object URL만 처리.

## 유지할 것
- 내려받기 버튼·파일명 인자·실패 시 InfoBar 문구 흐름
- 영상 재생용 SW 경로(`authenticated_files_sw`)
- 이미지/PDF의 기존 authenticated 로더

## 이번 작업에서 만들지 않음
- 대용량 Range/스트리밍 내려받기·File System Access API
- SW 스크립트·영상 재생 경로 재설계
- 서버 CORS·서명 URL·쿠키 게이트웨이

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
- Network: 내려받기 GET에 `Authorization: Bearer`
- 소용량 `/api/files`(예: 26786.mp4)는 로그인 상태에서 저장됨
- 무인증 `window.open`/원본 URL `<a>` 폴백 없음
