# 코멘트 관리 ListComments 검색 필드

## 목표
코멘트 관리에서 ListComments의 `origin` · `labelValueIds` · `bodyQuery` · `authorQuery`로 목록을 거른다. 조건은 AND, `totalCount`·쪽 넘김은 거른 결과 기준.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 워킹 트리 밖 읽기만)
3. `protos/mediatag/asset/v1/asset.proto` `ListCommentsRequest` (16–18)
4. 생성 코드 `asset.pb.dart` `ListCommentsRequest` (이미 `origin` · `bodyQuery` · `authorQuery` 있음 — **재생성·직접 수정 금지**)
5. `lib/src/presentation/features/screen_comment/comments_admin_screen.dart` (`filters: const []`)
6. `lib/src/data/repositories/remote_asset_upload_repository.dart` `listScreenCommentsPage` / `listScreenComments`
7. `lib/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart` `listAll` 경로의 `loadComments` · `didScrollNearEnd`
8. `lib/src/presentation/core/widgets/catalog_lookup_table.dart` `CatalogLookupFilterActions` · `asset_lookup_filters.dart` 필터 UX

## 현재 상태
- proto·generated에 `origin` / `body_query` / `author_query` 반영됨.
- 리포·유스케이스·VM은 `labelValueIds`까지만 전달. 코멘트 관리는 `listAll: true`로 전체 페이지만 조회하고 필터 UI 없음.

## 바꿀 것

### 1. 데이터·도메인
- `asset_upload_repository.dart` `listScreenCommentsPage` / `listScreenComments`에 선택 인자 추가:
  - `ScreenCommentOrigin? origin` (null = 거르지 않음)
  - `String bodyQuery = ''`
  - `String authorQuery = ''`
  - 기존 `labelValueIds` 유지
- `remote_asset_upload_repository.dart`: 비어 있지 않을 때만 요청에 세팅. origin은 MANUAL/AUTO만 `CommentOrigin`으로 매핑, null이면 필드 비움(UNSPECIFIED).
- `list_screen_comments_use_case.dart`: 동일 인자 전달.
- 테스트 fake (`test/screen_comment_test.dart`, `test/support/idle_list_screen_comments.dart`, `test/asset_postprocess_filter_retry_test.dart`, `test/upload_asset_queue_retry_postprocess_test.dart`, `test/job_timeline_edit_test.dart`): 시그니처만 맞추고 기본값으로 무시.

### 2. ViewModel
- `screen_comment_list_view_model.dart`:
  - 적용된 필터 필드 보관 (`_filterOrigin`, `_filterBodyQuery`, `_filterAuthorQuery`, `_filterLabelValueIds`).
  - `applyListFilters(...)` / `clearListFilters()` 후 `loadComments()`.
  - `listAll`의 `executePage` · `didScrollNearEnd`에 적용 필터 전달. 다른 경로(job/asset/reply)는 기본값 유지.

### 3. 코멘트 관리 UI
- `comments_admin_screen.dart` `CatalogLookupFrame.filters`:
  - **출처** ComboBox: 전체 / 사람(MANUAL) / 오토 태깅(AUTO)
  - **라벨** ComboBox: 전체 + `LabelUseCase.listLabels` → `flattenLabelNodes` 경로 표시, 선택 시 `labelValueIds: [id]`
  - **본문** `LookupSearchField` → `bodyQuery`
  - **작성자** `LookupSearchField` → `authorQuery`
  - `CatalogLookupFilterActions`(조회·초기화). 조회 시 선택값 적용 후 `loadComments`, 초기화 시 필터·선택 해제 후 재조회.
- 필터 초안은 화면 State, 서버 호출 값은 VM 적용 필터만 사용(쪽 넘김과 동일 조건).

### 4. 검증
- `./scripts/agent_check.sh`

## 유지할 것
- generated `lib/src/data/datasources/generated/` 수정 금지
- 멀티모달 사이드·상세의 기존 ListComments 호출 동작(필터 기본값으로 동일)
- 테이블 컬럼·삭제·상세 진입

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- 「바꿀 것」 밖 파일이 바뀌지 않았다.
- 「복잡한 코드 제거 및 금지」를 어기지 않았다.
- import·API·proto 필드가 실제 코드/계약과 일치한다.
- `./scripts/agent_check.sh`가 실패하지 않았다.
- 코멘트 관리에서 출처·라벨·본문·작성자 조건으로 조회하면 목록·건수가 거른 결과이고, 쪽 넘김도 같은 조건을 쓴다.
