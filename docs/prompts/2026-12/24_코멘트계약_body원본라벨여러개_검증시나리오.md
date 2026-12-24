# 코멘트 계약(body·sources·labels 여러 개) 반영 검증 시나리오

대상 프롬프트: `docs/prompts/2026-12/24_코멘트계약_body원본라벨여러개_반영_프롬프트.md`
대상 화면: 코멘트 관리(`#/comments`), 코멘트 상세(`#/comments/<id>`), 비디오 멀티모달 코멘트 패널, 라벨 관리
API 서버: `.env`의 `MEDIA_TAG_BASE_URL` (검증 시 `https://tks.faivv.ai/api`)

## 공통 준비

1. `flutter build web --release -o /tmp/weld-verify-1224` 후 `python3 -m http.server <port> -d /tmp/weld-verify-1224`로 띄우고 로그인한다.
2. 요청 본문을 보려면 콘솔에 아래 코드를 붙인다(새로고침하면 사라짐).

```js
window.__origFetch ??= window.fetch;
window.__reqs = [];
window.fetch = async function (input, init) {
  const url = typeof input === 'string' ? input : input.url;
  if (!url.includes('/api/')) return window.__origFetch(input, init);
  const rec = { m: url.split('/').pop(), body: init && init.body ? String(init.body) : '' };
  window.__reqs.push(rec);
  const res = await window.__origFetch(input, init);
  rec.status = res.status;
  return res;
};
// 확인: window.__reqs.filter(r => r.m.includes('Comment')).map(r => r.m + ' ' + r.status + ' ' + r.body)
```

3. 라벨 두 개 달린 코멘트는 UI로 만들 수 없다(이번 범위는 하나 고르기). 콘솔에서 위 fetch로 `CreateComment`에 `labelValueIds: [A, B]`, `title`을 넣어 하나 만든다. 시나리오 끝에서 지운다.
4. ★ 표시는 서버 데이터를 바꾼다. 만든 코멘트는 끝에서 지운다.

## 자동

| 명령 | 기대 |
|------|------|
| `./scripts/agent_check.sh` | `dart analyze` 오류 없음 |
| `./scripts/agent_check.sh test/screen_comment_test.dart test/label_vocab_test.dart test/upload_asset_queue_retry_postprocess_test.dart test/asset_postprocess_filter_retry_test.dart` | 통과 |
| `flutter test` 전체 | 실패 목록이 HEAD와 같다(이번 변경으로 새로 깨진 테스트 없음) |

## 1. 조회·표시

| # | 전제 | 절차 | 기대 |
|---|------|------|------|
| 1-1 | 로그인 | 코멘트 관리 진입 → 조회 | `ListComments` 200. 콘솔 오류 없음. 라벨 칸에 라벨 끝 이름, 없으면 `—` |
| 1-2 | 라벨 두 개 코멘트 | 코멘트 관리 라벨 칸 | `정상 · 용접`처럼 두 끝 이름이 ` · `로 보이고, 마우스를 올리면 두 경로가 줄바꿈으로 보인다 |
| 1-3 | 1-2 코멘트 | 코멘트 상세 진입 | `GetComment` 200. 본문 위에 제목, 메타의 라벨에 두 끝 이름. "노트 (n)" 절이 없다 |
| 1-4 | 녹화 코멘트(음성·영상) | 코멘트 상세 | 관련 파일 버튼이 `sources` 순서대로 음성·영상(·자막) |
| 1-5 | 글만 있는 코멘트 | 상세·목록 | `body`가 줄바꿈 그대로 보인다 |
| 1-6 | 멀티모달 화면 | 코멘트 패널 열기 | 행 메타에 라벨 끝 이름(강조색). STT 미리보기 절이 없다 |

## 2. 쓰기 ★

| # | 전제 | 절차 | 기대 |
|---|------|------|------|
| 2-1 | 멀티모달 또는 코멘트 패널 | 코멘트 등록 → 글 + 라벨 하나 → 저장 | `CreateComment` 200. 요청에 `body`, `labelValueIds:[x]`, `notes` 없음 |
| 2-2 | 1-2 코멘트(라벨 A, B) | 수정 창 → 라벨 콤보에서 C 고르고 저장 | `UpdateComment` 200. 요청 `labelValueIds`가 `[C, B]`, mask에 `label_value_ids`. 저장 뒤 라벨 칸이 `C끝 · B끝` |
| 2-3 | 2-1 코멘트 | 본문만 고쳐 저장 | mask `body`(필요 시 `label_value_ids`)이고 `notes` 경로가 없다 |
| 2-4 | AUTO 코멘트 | 수정 창 | 본문 잠김(기존 동작 유지), mask에 `body` 없음 |
| 2-5 | STT 처리 중 코멘트(있을 때만) | 수정 창 | "받아쓰는 중에는 본문을 고칠 수 없습니다…" 안내, 본문 잠김. 심플 패널의 `수정` 버튼 비활성 |
| 2-6 | 만든 코멘트 | 지우기 | `DeleteComment` 200, 목록에서 사라짐 |

## 3. 라벨 관리

| # | 절차 | 기대 |
|---|------|------|
| 3-1 | 라벨 관리 → 조회 | `ListLabels` 요청 본문에 `"order":"LABEL_ORDER_PATH"`. 표가 경로 순(상위 → 하위) |
| 3-2 | 코멘트 등록 창 라벨 콤보 | 전체 트리 `ListLabels`에는 `order`가 없다. 콤보가 트리로 보인다 |

## 기록

### 2026-12-24 (Cursor 내부 브라우저, release 빌드, `https://tks.faivv.ai/api`, 계정 shcho)

| # | 결과 | 근거 |
|---|------|------|
| 자동 | 통과 | `agent_check.sh` 오류 없음. 코멘트 관련 테스트 52개 통과. `flutter test` 전체 실패 12건은 HEAD와 같은 목록(`ask_question_test` 4, `job_timeline_edit_test` 7, `video_multimodal_screen_test` 1) |
| 1-1 | 통과 | `ListComments` 200, 콘솔 오류 없음. AUTO 코멘트 내용이 `body`로 보이고 라벨 칸은 `특이사항 없음` |
| 1-2 | 통과 | 콘솔로 만든 #422(라벨 216·182, 제목) 라벨 칸 `기공 · 정상(NORMAL)`, 툴팁은 두 경로 줄바꿈 |
| 1-3 | 통과 | 상세에 제목 `검증 제목 1224`가 본문 위, 본문 줄바꿈 유지, 라벨 두 끝 이름, 노트 절 없음 |
| 1-4 | 통과 | #75 관련 파일 `음성 #26306 · 자막 #26308 · 영상 #26307`(서버 `sources` 순서), STT `실패` |
| 1-6 | 통과 | 작업 1470 코멘트 패널: 헤더 라벨 경로, 펼치면 `본문` 절에 AUTO 글, 메타에 라벨 끝 이름, STT `없음` |
| 2-1 | 일부 | 내부 브라우저에서 Flutter 글 입력칸에 글자가 들어가지 않아 UI로 글을 넣지 못함(기존 제약). 등록 창의 "글을 입력하세요" 검사는 기존 동작. 생성 요청 형태는 단위 테스트와 콘솔 `CreateComment`(200, `body`·`title`·`labelValueIds`)로 확인 |
| 2-2 | 통과 | 수정 창 라벨 초기값이 첫 라벨(기공). `좋아요`로 바꿔 저장 → `UpdateComment` 200, 서버 `labels` = `[565 좋아요, 182 정상(NORMAL)]`(두 번째 라벨 유지), 상세 라벨 `좋아요 · 정상(NORMAL)` |
| 2-5 | 미확인 | STT 처리 중 코멘트가 서버에 없음. 단위 테스트(`updateBody omits body from mask while STT is running`)로 대신 확인 |
| 2-6 | 통과 | #422 `DeleteComment` 200, 이후 `GetComment` 404 |
| 3-1 | 통과 | 라벨 관리 `ListLabels` 본문 `{"includeDeprecated":true,"pageSize":50,"order":"LABEL_ORDER_PATH"}`, 표가 경로 순 |
| 3-2 | 통과 | 등록 창 라벨 콤보의 전체 트리 `ListLabels` 본문 `{}`(order 없음) |

발견한 제품 오류: 없음.
