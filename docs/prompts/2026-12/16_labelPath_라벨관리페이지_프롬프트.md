# 코멘트 labelPath · 라벨 관리 페이지

## 목표
코멘트 관리 표 라벨 열은 ListComments 응답 `label_path`로 `상황 > 이상 유형 > …`처럼 보이게 한다(ListLabels id 매핑 없음). 라벨 관리는 `ListLabels(query, pageSize, pageToken)`로 쪽 넘김·검색·건수를 하고, 행 경로는 응답 `LabelValue.path`를 쓴다. 라벨 고르기/트리는 기존처럼 `pageSize` 없이 전체를 받는다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `docs/guides/2026-12-16_README.md` §라벨 목록 페이지 · §코멘트 라벨 경로
4. `protos/mediatag/asset/v1/asset.proto` `Comment.label_path`
5. `protos/mediatag/compose/v1/compose.proto` `ListLabelsRequest` · `LabelValue.path`
6. `lib/src/presentation/features/screen_comment/comments_admin_screen.dart`
7. `lib/src/presentation/features/label_admin/labels_admin_view_model.dart` · `labels_admin_screen.dart`
8. `lib/src/data/repositories/label_requests.dart` · `remote_label_repository.dart`
9. `lib/src/data/repositories/remote_asset_upload_repository.dart` Comment 매핑
10. `lib/src/presentation/features/worker_lookup/worker_lookup_view_model.dart` 페이지·검색 패턴

## 현재 상태
- generated에 `Comment.labelPath`, `ListLabelsRequest.query/pageSize/pageToken`, `ListLabelsResponse.nextPageToken/totalCount`, `LabelValue.path` 이미 있음 → **재생성·generated 직접 수정 없음**
- `ScreenComment`에 `labelValueId`만 있고 `labelPath` 미매핑. 코멘트 관리 라벨 열은 id 문자열
- `LabelUseCase.listLabels`는 pageSize 없이 전체 → 트리를 `flattenLabelNodes`로 표 표시. 검색·쪽 넘김 없음

## 바꿀 것

### A. 코멘트 `labelPath`
1. `ScreenComment`에 `List<String> labelPath` 추가. 표시용 getter: `labelPathDisplay` = `join(' > ')` (비면 `''`).
2. `remote_asset_upload_repository` Comment→domain 매핑에서 `comment.labelPath` 복사.
3. `comments_admin_screen` 라벨 셀: `labelPathDisplay` 우선, 비고 `labelValueId`면 `#id`, 둘 다 없으면 `—`. 좁은 칸용으로 **마지막 구간만** 셀에 보이고 `Tooltip`에 전체 `labelPathDisplay`(가이드 권장).

### B. 라벨 관리 페이지네이션
1. `buildListLabelsRequest`에 `query` · `pageSize` · `pageToken` 인자 추가(0/빈 값은 필드 미설정 = 기존 전체 조회).
2. `labelNodeFrom`에 `LabelValue.path` → `LabelNode.path`(`List<String>`) 매핑.
3. `LabelRepository` / `LabelUseCase`: 기존 `listLabels`(pageSize 없음) 유지. **`listLabelsPage`** 추가 → `LookupPage<LabelNode>` (`items`는 flat 노드, 트리 조립 없음).
4. `LabelsAdminViewModel`: worker와 같이 `queryText` · `totalCount` · `nextPageToken` · `isLoadingMore` · 검색/초기화 · `onNearEnd`로 추가 로드. 표 데이터는 `listLabelsPage(pageSize: 50, …)`. 생성 다이얼로그 부모 목록만 기존 `listLabels()` 전체 호출.
5. `labels_admin_screen`: 검색 필드 + 조회/초기화. 건수는 `totalCount`. 열: 가이드에 맞게 **경로**(`path` 앞부분 ` > `) · **이름** · code · 단위 · 숨김(필요 시 ID 유지). 상위 열은 서버 `path`로 대체해 트리 lookup 제거.
6. create/update/deprecate 후 현재 조건으로 `load(reset: true)`.

### C. 테스트
- Comment 매핑·`labelPathDisplay` 최소 테스트(기존 screen_comment 테스트에 추가 가능).
- ListLabels page 요청 빌드(pageSize 있을 때 필드 세팅) 최소 테스트가 있으면 보강.

## 유지할 것
- 멀티모달/사이드/상세의 ListLabels 트리 고르기(pageSize 없음)
- 코멘트 관리 ListComments 필터용 ListLabels
- generated / proto 파일 직접 수정 없음
- 기존 Create/Update/Deprecate 라벨 API

## 이번 작업에서 만들지 않음
- 사이드 코멘트·상세·멀티모달의 labelPath 일괄 전환(관리 표만)
- 라벨 관리 UI를 새 디자인 시스템으로 교체
- proto 재생성 스크립트 실행(이미 반영됨)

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
- 관련 테스트 경로가 있으면 `./scripts/agent_check.sh <test…>` 통과
- 코멘트 관리 라벨 열: `labelPath` 있으면 경로 표시(툴팁 전체), ListLabels 매핑 없음
- 라벨 관리: 검색·쪽 추가 로드·`totalCount` 동작, `pageSize` 있는 ListLabels 호출
- 라벨 고르기(코멘트 필터 등)는 pageSize 없는 기존 호출 유지
