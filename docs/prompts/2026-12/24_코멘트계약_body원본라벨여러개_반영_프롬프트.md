# 코멘트 계약(12-23) 반영 — 본문 body · 원본 sources · 라벨 여러 개 · 제목 · 라벨 목록 순서

## 목표
12-23 서버 계약(코멘트 글은 `body` 하나, 녹음·녹화·STT는 `sources` 목록, 라벨은 `labels` 여러 개, 선택 제목 `title`, 라벨 목록 `order`)에 맞춰 코멘트 달기·목록·상세·수정·녹화 업로드가 다시 동작하게 한다. 사용자는 지금과 같은 화면에서 코멘트를 남기고 보며, 받아쓴 글은 본문 아래에 이어 보이고, 한 코멘트에 달린 라벨이 모두 보이며, 라벨 하나를 고쳐도 다른 라벨이 지워지지 않는다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `docs/guides/2026-12-24_README.md` — 「2026-12-23에 바뀐 것」 다섯 절(코멘트 라벨 여러 개 · 코멘트 글은 body · 코멘트 원본 · 코멘트 제목 · 라벨 트리 펼치기)
4. `protos/mediatag/comment/v1/comment.proto` (`Comment`, `CommentSource`, `CommentSourceKind`, `CommentLabel`, `CreateCommentRequest`, `UpdateCommentRequest`)
5. `protos/mediatag/compose/v1/compose.proto` (`ListLabelsRequest.order`, `LabelOrder`, `LabelValue.child_count`)
6. `protos/mediatag/asset/v1/asset.proto` (`ListAssetsRequest.include_comment_sources` — 읽기만)
7. `lib/src/data/repositories/remote_asset_upload_repository.dart` (코멘트 매핑 `createScreenComment` ~ `_domainNote`)
8. `lib/src/domain/entities/screen_comment.dart`
9. `lib/src/domain/repositories/asset_upload_repository.dart`
10. `lib/src/domain/use_cases/create_screen_comment_use_case.dart`, `update_screen_comment_use_case.dart`
11. `lib/src/data/repositories/label_requests.dart`, `remote_label_repository.dart`
12. 아래 「바꿀 것」에 적은 화면 파일
13. `test/screen_comment_test.dart`, `test/support/idle_list_screen_comments.dart`, `AssetUploadRepository`를 구현한 테스트 가짜(`test/upload_asset_queue_retry_postprocess_test.dart`, `test/asset_postprocess_filter_retry_test.dart`, `test/ask_question_test.dart` 등)
14. 화면안: 없음

## 현재 상태
- `lib/src/data/datasources/generated/mediatag/{comment,compose,asset}/v1/`: 새 proto로 이미 재생성되어 있다. 직접 수정하지 않는다.
- `./scripts/agent_check.sh`: `remote_asset_upload_repository.dart`에서 오류 20건으로 실패한다. `CreateCommentRequest.audioAssetId`·`videoAssetId`·`labelValueId`·`notes`, `UpdateCommentRequest.notes`·`labelValueId`, `Comment.stt`·`audioAssetId`·`videoAssetId`·`subtitleAssetId`·`notes`·`labelValueId`·`labelPath`, `CommentNote` 타입이 모두 없어졌기 때문이다.
- `remote_asset_upload_repository.dart`:
  - `createScreenComment`는 `audioAssetId`·`videoAssetId`·`labelValueId`(단수)를 보내고, 글은 `notes`(typed 한 줄)로 보낸다.
  - `updateScreenComment`는 글을 `notes`로, 라벨을 `labelValueId`로 보낸다.
  - `_screenComment`는 `stt`·`audioAssetId`로 STT 상태를 만들고, `notes`를 이어 `body`를 만들고(`_bodyFromNotes`), `labelValueId`·`labelPath`를 읽는다.
  - `_protoNote`·`_domainNote`가 있다.
- `screen_comment.dart`:
  - `ScreenCommentNote` 클래스와 `ScreenComment.notes`가 있다.
  - `ScreenComment`에 `audioAssetId`·`videoAssetId`·`subtitleAssetId`·`labelValueId`·`labelPath`가 있고, `labelPathDisplay`·`labelPathLeaf`·`canPlay`가 이 값을 쓴다.
  - `displayBody`·`displayTitle`은 typed 노트를 먼저 보고, `displayTitle`은 라벨 경로를 가장 먼저 쓴다.
  - `ScreenCommentSttKind.missing`은 "음성은 있는데 STT 실행이 없음"을 뜻한다.
- `create_screen_comment_use_case.dart`: `audioAssetId`·`videoAssetId`·`notes`·`labelValueId`를 받는다. "영상은 음성과 함께만" 검사가 있다. `hasTimedNotes`로 `startedAt`이 필요한지 판단한다.
- `update_screen_comment_use_case.dart`: mask의 `body`를 `notes`로 바꿔 보낸다. `body`를 `ScreenCommentNote`로 감싼다.
- `camera_recording_view_model.dart`:
  - 대기 코멘트가 없으면 음성·영상을 작업에 올리고 타임라인에 놓은 뒤, `_createScreenCommentAfterPlacement`가 `audioAssetId`·`videoAssetId`로 코멘트를 만든다.
  - 대기 코멘트가 있으면 업로드 metadata의 `commentId`로 붙인다. `pendingUploadFiles()`는 음성→영상 순서이고, `UploadAssetQueueUseCase`는 commentId가 있으면 한 개씩 올린다. 그래서 가이드의 "음성 먼저" 조건은 이미 맞다.
- `camera_recording_dialog.dart`: 올리기 전 임시 글 저장에 `updateMask: ['notes']`를 쓴다.
- `text_screen_comment_dialog.dart`: 녹화 연결 저장에 `['notes', 'label_value_id']`를 쓴다. 새로 만들 때 `labelValueId` 하나를 넘긴다.
- `screen_comment_list_view_model.dart`: `updateLabel`은 `['label_value_id']`, `updateBody`는 `'notes'`·`'label_value_id'` mask를 쓴다. `createReply`는 `labelValueId` 하나를 넘긴다.
- `edit_screen_comment_dialog.dart`: 라벨 콤보 하나. 초깃값은 `comment.labelValueId`.
- `comment_detail_screen.dart`, `widgets/screen_comment_list.dart`: "노트 (n)" 절에서 `comment.notes`를 줄마다 그린다. 원본 버튼은 `videoAssetId`·`audioAssetId`·`subtitleAssetId` 세 칸으로 만든다. 라벨 이름은 `labelValueId`를 `labelPathFrom`으로 찾는다.
- `simple_screen_comment_panel.dart`: `_sttNotes`로 STT 노트 미리보기를 그리고, 원본 버튼은 위와 같은 세 칸이다.
- `comments_admin_screen.dart`의 `_labelPathCell`, `comment_board_marks.dart`: `labelPath`·`labelValueId`로 라벨 칸을 그린다.
- `video_multimodal_view_model.dart`: 태그·피드백·코멘트를 만들 때 `labelValueId` 하나를 넘긴다(약 2835·4140·4676행). 재생은 `comment.videoAssetId`를 쓴다(약 903·1031행).
- `label_requests.dart`의 `buildListLabelsRequest`: `order`를 보내지 않는다. 그래서 `labels_admin_view_model.dart`가 `pageSize`로 부르는 라벨 관리 표가 12-23부터 경로 순이 아니라 만든 순서로 온다.
- `label_vocab.dart`의 `isJudgmentLabelRoot`: 판단 묶음 루트를 `code`로 먼저 찾고, 없으면 이름으로 찾는다.

## 바꿀 것

### A. 도메인 — `screen_comment.dart`
1. `ScreenCommentNote` 클래스와 `ScreenComment.notes`를 지운다.
2. `ScreenCommentLabel { labelValueId, path }`를 추가하고, `ScreenComment.labels`(List, 단 순서)를 둔다. `labelValueId`·`labelPath` 필드는 지운다. 다음 getter를 둔다.
   - `labelValueIds`: 단 순서대로 모은 번호 목록
   - `primaryLabelValueId`: 첫 라벨 번호. 없으면 `''`
   - `labelPathDisplay`: 첫 라벨의 `path.join(' > ')`
   - `labelPathLeaf`: 첫 라벨의 `path.last`
   - `labelLeafs`: 라벨마다 `path.last`. 칩용
3. 메서드 `labelValueIdsWithPrimary(String valueId)`를 둔다. 첫 라벨만 `valueId`로 바꾸고 나머지는 순서대로 남긴다. 라벨이 없으면 `[valueId]`이고, `valueId`가 비면 첫 라벨만 뺀다. 같은 번호가 두 번 나오지 않게 한다. 이 메서드가 라벨 하나 고르기 UI로 저장해도 다른 라벨이 지워지지 않게 막는다.
4. `ScreenCommentSourceKind { audio, video, stt }`와 `ScreenCommentSource { kind, assetId, fromAssetId, runId, sttKind, errorMessage }`를 추가하고, `ScreenComment.sources`(List, 서버 순서)를 둔다. `audioAssetId`·`videoAssetId`·`subtitleAssetId` 필드는 지우고 같은 이름의 getter로 바꾼다. 각각 첫 AUDIO, 첫 VIDEO, `assetId`가 있는 첫 STT 원본의 `assetId`이고, 없으면 `''`이다. 이렇게 하면 화면의 재생·버튼 코드가 그대로 돈다.
5. `title` 필드를 추가한다(없으면 `''`).
6. `isSttInProgress` getter를 둔다. STT 원본 중 하나라도 `queued`·`running`이면 true다.
7. `displayTitle` 우선순위: 삭제 → `title` → `labelPathDisplay` → `body` 첫 줄 → `'코멘트 #id'`.
8. `displayBody` 우선순위: 삭제 → `body` → `labelPathLeaf` → `'코멘트 없음'`.
9. `ScreenCommentSttKind.missing`과 `'맡기지 못함'` 분기를 지운다. 소리 없는 영상은 서버가 STT 줄을 만들지 않으므로 STT 줄이 없으면 `notRun`이다.

### B. 저장소 인터페이스 · 유스케이스
10. `AssetUploadRepository.createScreenComment`와 `CreateScreenCommentUseCase.execute`:
    - `audioAssetId`·`videoAssetId`를 `List<String> sourceAssetIds`로 바꾼다. 순서는 호출한 쪽 순서이고, 녹화면 음성 → 영상이다.
    - `notes`를 지운다.
    - `labelValueId`를 `List<String> labelValueIds`로 바꾼다.
    - `String title`을 추가한다.
11. `CreateScreenCommentUseCase`의 검사:
    - "영상은 음성과 함께만" 검사를 지운다.
    - 글 없음 검사는 `sourceAssetIds`·`body`·`title`·`labelValueIds`를 함께 본다. 모두 비었고 답글도 대기 코멘트도 아니면 거절한다.
    - `sourceAssetIds`가 있으면 `context`가 필요하다.
    - `startedAt`은 `sourceAssetIds`나 `context`가 있을 때 필요하다.
    - 답글이면 `title`이 있을 때 거절한다("답글에는 제목을 넣을 수 없습니다.").
12. `AssetUploadRepository.updateScreenComment`와 `UpdateScreenCommentUseCase.execute`:
    - `notes`를 지운다.
    - `labelValueId`를 `List<String>? labelValueIds`로 바꾼다.
    - `String? title`을 추가한다.
    - mask의 `body → notes` 바꾸기를 지우고, 받은 mask를 그대로 보낸다.
    - AUTO 코멘트면 `body`나 `title`이 들어올 때 지금 문구로 거절한다.

### C. 데이터 — `remote_asset_upload_repository.dart`
13. Create: `sourceAssetIds`, `labelValueIds`, `body`(trim, 비면 생략), `title`(trim, 비면 생략)을 보낸다.
14. Update: `body` → `request.body`, `title` → `request.title`, `labelValueIds` → `request.labelValueIds`(빈 목록이면 다 뗀다). mask 경로는 `body`·`title`·`label_value_ids`·`targets`·`context`·`author_account_id`다.
15. `_screenComment`:
    - `body`를 그대로 읽는다(앞뒤 공백만 뗀다, 줄바꿈은 유지).
    - `title`을 읽는다.
    - `labels`는 `ScreenCommentLabel`로, `sources`는 `ScreenCommentSource`로 매핑한다. STT의 `run.status`는 기존 `_sttKind`로 바꾼다.
    - `sttLabel`·`sttMessage`는 STT 원본 전체를 보고 채운다. 하나라도 `queued`·`running`이면 처리 중, 아니고 하나라도 `failed`면 실패(메시지는 첫 실패의 `errorMessage`), 모두 `succeeded`면 완료, STT 줄이 없으면 `notRun`이다.
16. `_protoNote`·`_domainNote`·`_bodyFromNotes`와 `hasStt`·`audioAssetId`로 STT 상태를 만들던 분기를 지운다.

### D. 화면
17. `camera_recording_view_model.dart`의 `_createScreenCommentAfterPlacement`: `sourceAssetIds: [음성, if (영상) 영상]`으로 만든다. 음성 번호가 있어야 부르는 지금 조건은 그대로 둔다.
18. `camera_recording_dialog.dart`: 임시 글 저장 mask를 `['body']`로 바꾼다.
19. `text_screen_comment_dialog.dart`:
    - 녹화 연결 저장 mask를 `['body', 'label_value_ids', (작성자)]`로 바꾼다.
    - 라벨은 `labelValueIdsWithPrimary(고른 라벨)`로 보낸다. 연결된 코멘트 엔티티가 없으면 고른 라벨만 담아 보낸다.
    - 새로 만들 때는 `labelValueIds: [고른 라벨]`(비면 빈 목록)을 넘긴다.
20. `screen_comment_list_view_model.dart`:
    - `updateLabel`은 `comment.labelValueIdsWithPrimary(...)`와 `['label_value_ids']`로 보낸다.
    - `updateBody`는 `'body'`, `'label_value_ids'`로 보내고 라벨은 같은 방식으로 만든다.
    - `createReply`는 `labelValueIds`로 넘긴다.
21. `edit_screen_comment_dialog.dart`:
    - 라벨 콤보 초깃값을 `comment.primaryLabelValueId`로 한다. 저장하면 `labelValueIdsWithPrimary`로 만든 목록을 결과로 돌려준다. 결과 타입의 `labelValueId`는 `labelValueIds`로 바꾸고, 이 결과를 받는 `comment_detail_screen.dart`·`screen_comment_list.dart`·`ask_side_body.dart`·`multimodal_timeline_board.dart` 호출부도 맞춘다.
    - `comment.isSttInProgress`면 본문 입력과 저장을 막고 "받아쓰는 중에는 본문을 고칠 수 없습니다. 끝난 뒤 다시 여세요."를 보인다. 라벨만 고치는 경로는 막지 않는다.
22. `comment_detail_screen.dart`, `widgets/screen_comment_list.dart`:
    - "노트 (n)" 절을 지우고 본문(`body`)을 줄바꿈 그대로 보인다. 제목이 있으면 본문 위에 한 줄로 보인다.
    - 라벨 칸은 `labelLeafs`를 ` · `로 이어 보이고, 툴팁에는 라벨마다 `path.join(' > ')`를 줄바꿈으로 이어 보인다.
    - 원본 버튼은 `sources`를 순서대로 돌며 만든다. AUDIO는 음성, VIDEO는 영상이고, STT는 `assetId`가 있을 때만 자막이다. 연결하는 동작(`GetAsset`·재생)은 지금과 같다.
23. `simple_screen_comment_panel.dart`: `_sttNotes`·`_SttNotesPreview`를 지운다. 받아쓴 글은 본문에 이미 있다. 원본 버튼은 22번과 같게 만들고, 라벨 이름은 `primaryLabelValueId`로 찾는다.
24. `comments_admin_screen.dart`의 `_labelPathCell`, `comment_board_marks.dart`: 라벨 칸 문자열을 22번과 같게 만든다. `labelTextOf`는 `primaryLabelValueId`로 부른다.
25. `video_multimodal_view_model.dart`: 코멘트를 만드는 호출(태그·피드백·코멘트)의 `labelValueId: x`를 `labelValueIds: [if (x.isNotEmpty) x]`로 바꾼다. 클립(`TimelineClip.labelValueId`, `updateTimelineClip`) 쪽은 건드리지 않는다.

### E. 라벨 목록 순서
26. `buildListLabelsRequest`에 `compose_pb.LabelOrder? order` 인자를 더한다. `RemoteLabelRepository.listLabelsPage`는 `LabelOrder.LABEL_ORDER_PATH`를 보낸다. 그래서 라벨 관리 표가 지금처럼 경로 순으로 보인다. `listLabels`(전체 트리)는 order를 보내지 않는다(ID 순, 트리로 엮으므로 상관없다).

### F. 테스트 · README
27. `AssetUploadRepository`를 구현한 테스트 가짜와 `test/screen_comment_test.dart`를 새 시그니처에 맞춘다. 아래 경우의 기대를 넣는다.
    - `_screenComment` 매핑: `body`·`title`·`labels` 두 개·`sources`(VIDEO + STT SUCCEEDED, AUDIO + STT RUNNING) → `sttLabel` 처리 중, `videoAssetId`·`audioAssetId`·`subtitleAssetId` getter
    - `labelValueIdsWithPrimary`: 없음 → `[x]`, `[a, b]` + `x` → `[x, b]`, `[a, b]` + `''` → `[b]`, `[a, b]` + `b` → `[b]`
    - `CreateScreenCommentUseCase`: 영상만 있어도 통과, 답글 + 제목은 거절
    - `UpdateScreenCommentUseCase`: mask `body`가 그대로 나간다
28. `README.md` MediaTag 연결 절의 코멘트 설명에 "글은 `body`, 녹음·녹화·STT는 `sources`, 라벨은 `labels`(여러 개)"를 한 줄 보탠다.

## 유지할 것
- `CommentService` 경로, targets 매핑(`_protoTarget`·`_domainTarget`), placements, origin, author, confidence, 목록 필터(`labelValueIds`·`origin`·`bodyQuery`·`authorQuery`)
- 녹화 흐름: 대기 코멘트 → 업로드 metadata `commentId`(commentId가 있으면 `jobId`·`passId`를 빼는 `_metadataJson`), 음성 → 영상 직렬 업로드, 대기 코멘트 없을 때의 타임라인 배치 후 코멘트 만들기
- 라벨 하나 고르기 콤보 UI의 모양(여러 개 고르기 UI는 만들지 않는다)
- 클립의 `labelValueId`와 타임라인 편집 요청
- 라벨 `code` 입력칸과 `isJudgmentLabelRoot`의 code 비교(지금은 서버가 그대로 받고 준다)
- 생성 코드 `lib/src/data/datasources/generated/`

## 이번 작업에서 만들지 않음
- `AddCommentSources`·`RemoveCommentSources` 호출과 원본 더하기·빼기 UI, 업로드 `warnings`를 보고 원본을 다시 붙이는 흐름
- STT 실패 줄의 "다시 받아쓰기"(`StartRun`) 버튼
- 녹화를 영상 하나만 올리도록 바꾸기(지금처럼 음성·영상 둘 다)
- 제목 입력칸(이번에는 받아서 보이기만 한다)
- 라벨 여러 개 고르기 UI, 라벨 칩 편집
- 라벨 트리 한 단계씩 펼치기(`parentValueId`·`childCount`), `valueIds`로 이름 찾기, 라벨 지우기(`DeleteLabelValue`) UI, 같은 이름 409 전용 문구
- `ListAssets.includeCommentSources` 관리용 토글
- 라벨 `code` 제거와 `isJudgmentLabelRoot`의 대체 방법(아래 「서버에 알릴 것」)

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다. `ScreenCommentNote`, `_protoNote`·`_domainNote`·`_bodyFromNotes`, `_sttNotes`·`_SttNotesPreview`, "노트 (n)" 절, `ScreenCommentSttKind.missing`, "영상은 음성과 함께만" 검사, `hasTimedNotes`, mask의 `body → notes` 바꾸기가 이번에 지울 대상이다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.
- 원본 버튼·라벨 칸을 위해 화면마다 다른 헬퍼를 새로 만들지 않는다. 엔티티 getter(`labelLeafs`·`sources`)를 쓴다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- 관련 테스트가 있으면 `./scripts/agent_check.sh test/screen_comment_test.dart test/label_vocab_test.dart test/ask_question_test.dart test/upload_asset_queue_retry_postprocess_test.dart test/asset_postprocess_filter_retry_test.dart` 통과
- 글만 남긴 코멘트를 만들면 요청에 `body`가 있고 `notes`가 없다. 목록과 상세에 그 글이 줄바꿈 그대로 보인다
- 녹화 코멘트(대기 없음)를 만들면 요청 `sourceAssetIds`가 `[음성, 영상]` 순서다
- 녹화 STT가 끝난 코멘트를 다시 불러오면 받아쓴 글이 본문 아래에 보이고, "노트" 절은 없다
- 라벨이 두 개 달린 코멘트에서 라벨 칸에 두 이름이 보인다. 라벨 콤보로 첫 라벨을 바꿔 저장하면 요청 `labelValueIds`에 두 번째 라벨이 남아 있고, mask가 `label_value_ids`다
- 제목이 있는 코멘트는 목록 헤더에 제목이 먼저 보인다
- STT가 처리 중인 코멘트의 수정 창에서 본문을 저장할 수 없고 안내 문구가 보인다
- 상세의 원본 버튼이 `sources` 순서대로 음성·영상·자막(있을 때만)으로 나온다
- 라벨 관리 표가 경로 순(상위 → 하위, 형제는 이름순)으로 보인다

## 서버에 알릴 것
- `isJudgmentLabelRoot`가 판단 묶음 루트(`context`·`reasoning`·`action`·`outcome`)를 `LabelValue.code`로 먼저 찾는다. 이름 별칭(상황·판단·행동·결과)으로도 찾지만, `code`를 없애기 전에 판단 묶음 루트를 무엇으로 가리킬지 정해 달라고 알린다.

## 확인 질문 (구현 전 답을 받으면 이 문서를 고친 뒤 구현)
1. 라벨 고르기: 이 문서는 "하나 고르기 UI를 유지하되 저장할 때 다른 라벨은 남긴다"로 썼다. 여러 개 고르기 UI로 바꿀지 정해 달라.
2. 제목: 이번에는 보이기만 한다. 작성·수정 창에 제목 입력칸을 넣을지 정해 달라.
3. 원본 더하기·빼기, STT 다시 받아쓰기, 라벨 트리 한 단계 펼치기를 이번 범위에 넣을지 정해 달라.
