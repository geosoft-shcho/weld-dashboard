# weld-dashboard

여러 공정의 멀티모달 수집 데이터를 같은 작업 시각 기준으로 사용자가 볼 수 있게 가시화하는 대시보드입니다. 시계열, 영상, 음성, 품질처럼 형태가 다른 수집값을 한 흐름으로 대조하고, 공정이 바뀌어도 같은 방식으로 확장하는 것이 목적입니다. 이 앱이 맡는 일은 수집값의 가시화입니다.

## 에이전트·기능 구현

화면·위젯·기능 구현은 [`AGENTS.md`](AGENTS.md)와 [`docs/2026-11-03/Cursor_에이전트_기능구현_방식.md`](docs/2026-11-03/Cursor_에이전트_기능구현_방식.md)를 본다. 구현 후 검증은 `./scripts/agent_check.sh`다.

## MediaTag 연결

앱 조회는 mediatag v1 `WorkService`와 `AssetService`를 Connect 프로토콜로 호출합니다.
코멘트는 `CommentService`를 호출합니다.
코멘트의 글은 `body`, 녹음·녹화·STT는 `sources`, 라벨은 `labels`(여러 개)로 주고받습니다.
앱은 시작 시 `.env`의 `MEDIA_TAG_BASE_URL`을 읽습니다. 값이 비어 있으면
`http://192.168.100.3:33210`을 사용합니다. 주소에는 `http://`가 있어야 합니다.

환경별 주소는 `.env.dev`, `.env.pro`에 두고, 실행·빌드 전에 사용할 파일을 `.env`로 복사합니다.
`.env`만 웹 에셋으로 포함되므로, 빌드에 들어가는 주소는 복사 시점의 `.env`입니다.

```bash
# 개발
cp .env.dev .env
flutter run -d chrome

# 운영
cp .env.pro .env
flutter build web
```

```dotenv
# .env.dev
MEDIA_TAG_BASE_URL=http://192.168.100.3:33210

# .env.pro
MEDIA_TAG_BASE_URL=http://118.221.119.113:33210
```

`.env`는 공개되는 웹 에셋이므로 비밀 값은 넣지 마세요.

서버는 Flutter Web 주소의 CORS 요청을 허용해야 합니다. 첨부 파일은 응답의 `content_url`로 읽습니다.

proto를 갱신한 뒤 저장소 루트에서 코드를 다시 생성합니다. `dart`, `buf`가 PATH에 있어야
하며 `flutter pub get`을 먼저 실행해야 합니다.

```bash
flutter pub get
buf generate
```

출력 경로는 `lib/src/data/datasources/generated/`입니다. 생성 코드는 직접 수정하지 않습니다.

# 배포

## WEB

1. 운영 주소를 `.env`로 복사한 뒤 웹 빌드
   ```bash
   cp .env.pro .env
   flutter build web
   ```
2. `build/web`을 원격 서버에 배포
   ```bash
   scp -r build/web/* geosoft@192.168.100.3:/apps/serviceops/weld-dashboard/web/
   ```

원격 경로: `/apps/serviceops/weld-dashboard/web/`
