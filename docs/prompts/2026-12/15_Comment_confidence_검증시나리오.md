# Comment.confidence 검증 시나리오

대상 프롬프트: `15_Comment_confidence_연동_프롬프트.md`

서버: `Comment.confidence`(26, optional double, 응답 전용) 반영본.  
앱: 위 프롬프트 구현 후 빌드.

공통 준비

1. `.env`에 MediaTag 주소를 두고 로그인한다.
2. 코멘트 관리(`#/comments`)와 코멘트 상세를 연다.
3. AUTO 샘플이 없으면 「서버에 AUTO·confidence 샘플이 있을 때」항목만 건너뛴다. 오토 태깅 도구 번호는 배포 시 안내에 따른다.

자동 검증(매 배포 전)

```bash
./scripts/agent_check.sh
./scripts/agent_check.sh test/screen_comment_test.dart
```

---

## 1. 응답 전용 — Create/Update에 confidence 미전송

| 항목 | 내용 |
|------|------|
| 전제 | 사람 코멘트 등록·수정 가능 |
| 절차 | 코멘트 관리 또는 멀티모달에서 글 코멘트를 만들고, 라벨만 고쳐 저장한다. 요청 본문(또는 앱 코드 Create/Update)을 본다 |
| 기대 | CreateComment · UpdateComment에 `confidence` 칸이 **없다**. 응답에만 있을 수 있다 |

---

## 2. 표시 — AUTO · 미수정 · 값 있음

| 항목 | 내용 |
|------|------|
| 전제 | `origin = AUTO`, `updated_by` 없음, `confidence` 있는 코멘트 1건 |
| 절차 | `#/comments` 목록에서 해당 행의 출처 열을 본다. 행을 열어 상세 메타를 본다 |
| 기대 | 출처 `AI`. 목록에 `신뢰도 N%`(0~100, 반올림). 상세에 신뢰도 메타 `N%` |

---

## 3. 표시 — AUTO · 사람 수정

| 항목 | 내용 |
|------|------|
| 전제 | `origin = AUTO`이고 `updated_by`가 있는 코멘트(라벨·대상만 고친 것). 서버 `confidence`가 남아 있어도 됨 |
| 절차 | 목록·상세에서 출처와 신뢰도를 본다 |
| 기대 | 출처 `AI · 사람 수정`. **신뢰도 문구·메타가 없다** |

---

## 4. 표시 — MANUAL · 값 없음

| 항목 | 내용 |
|------|------|
| 전제 | 사람이 쓴 코멘트(MANUAL). confidence 없음 |
| 절차 | 목록·상세를 본다 |
| 기대 | 출처 `사람`(또는 출처 열 `—`/생략). 신뢰도 표시 없음 |

---

## 5. AUTO 글(notes) 수정 가드 · 의견은 답글

| 항목 | 내용 |
|------|------|
| 전제 | AUTO 코멘트 |
| 절차 | 수정 창에서 본문 저장을 시도하고, 라벨만 바꿔 저장한다. 의견·좋아요/싫어요는 답글(+라벨)로 남긴다 |
| 기대 | notes/body 수정은 거절 또는 비활성. 라벨·대상 수정은 가능. 사람 말은 답글에만 |

---

## 6. 오토 태깅 흐름(관찰, 도구 번호 있을 때)

| 항목 | 내용 |
|------|------|
| 전제 | 배포된 오토 태깅 도구 번호와 영상(에셋 또는 클립) |
| 절차 | `RunService.StartRun`에 도구+영상 → `GetRun`으로 상태·진행률 → 끝나면 `ListComments` |
| 기대 | 새 RPC 없음. 진행률은 비어 있을 수 있음. 결과는 AUTO 라벨 코멘트로 한꺼번에(0건도 성공). notes·author는 비어 있을 수 있음. confidence는 도구가 주면 있고 없으면 없음 |

---

## 7. (회귀) 재실행 시 보존 규칙(서버 동작 관찰)

| 항목 | 내용 |
|------|------|
| 전제 | 같은 영상에 AUTO 코멘트(미수정)와 고친 AUTO·답글 달린 AUTO가 있음 |
| 절차 | 오토 태깅을 다시 돌린 뒤 ListComments |
| 기대 | 손대지 않은 AI 코멘트는 새 결과로 바뀜. 고쳤거나 답글이 달린 것은 남음. 사람이 고쳐도 confidence 값은 서버에 그대로일 수 있으나 화면은 §3처럼 숨김 |

---

## 브라우저 검수 (`#/comments`)

1. `http://localhost:51805/#/comments` 접속·로그인.
2. §2~§4에 해당하는 행이 있으면 목록에서 출처·신뢰도를 확인하고, 상세로 들어가 메타를 맞춘다.
3. AUTO 샘플이 없으면 §2·§3은 「샘플 없음」으로 기록하고 §1·§4·자동 검증만 통과로 본다.

---

## 검수 기록 (2026-12-15)

앱: 구현 후 `flutter run -d chrome`(당시 `http://localhost:56791/#/comments`).  
API: GetComment 147 `origin=AUTO`, `confidence=0.9`, `updatedBy` 없음. 154 `origin=MANUAL`, confidence 없음.

| 시나리오 | 결과 |
|----------|------|
| §1 Create/Update confidence 미전송 | 코드상 Create/Update에 confidence 없음(통과) |
| §2 AUTO·미수정·값 있음 | 목록 147 `AI` + `신뢰도 90%`. 상세 메타 `신뢰도 90%`(통과) |
| §3 AUTO·사람 수정 | 목록에 `AI · 사람 수정` 샘플 없음(관찰 보류) |
| §4 MANUAL | 154 등 `사람`, 신뢰도 문구 없음(통과) |
| 자동 | `./scripts/agent_check.sh test/screen_comment_test.dart` 통과 |
