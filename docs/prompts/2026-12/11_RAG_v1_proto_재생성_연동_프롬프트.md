# RAG v1 proto 재생성 및 연동

## 목표
기존 `tacittag.rag.v2` proto 및 생성 코드를 제거하고, `mediatag.rag.v1` 패키지가 선언된 `v1` `rag.proto`를 `protos/mediatag/rag/v1/rag.proto`로 배치해 `buf generate`로 재생성한다. 이를 통해 `RagService` 호출 경로가 `/mediatag.rag.v1.RagService/AskQuestion` 및 `/mediatag.rag.v1.RagService/GetSessionHistory`로 연동되게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. 대상 파일 경로
   - `protos/tacittag/rag/v2/rag.proto`
   - `protos/tacittag/rag/v1/rag.proto`
   - `buf.gen.yaml`
   - `lib/src/data/datasources/remote/media_tag_data_source.dart`
   - `lib/src/data/repositories/ask_requests.dart`
   - `test/ask_question_test.dart`
4. 계약·안내 문서: `docs/guides/2026-12-08_README.md` (`rag/v1/rag.proto` 이동 안내)

## 현재 상태
- `protos/tacittag/rag/v2/rag.proto`: `package tacittag.rag.v2;` 선언. 기존 생성 코드가 `lib/src/data/datasources/generated/tacittag/rag/v2/`에 존재하며 Connect 호출 경로가 `/tacittag.rag.v2.RagService/AskQuestion`으로 되어 있다.
- `protos/tacittag/rag/v1/rag.proto`: `package mediatag.rag.v1;` 선언. `AskQuestion`, `GetSessionHistory`, `IndexProject`, `DeleteProject`, `GetIndexStats` RPC와 기존 호환 메시지·필드를 포함한다.
- `buf.gen.yaml`: `clean: true` 설정으로 `protos/` 입력에서 `lib/src/data/datasources/generated/`로 생성한다.
- `lib/src/data/datasources/remote/media_tag_data_source.dart`: `../generated/tacittag/rag/v2/rag.connect.client.dart`를 import해 `RagServiceClient`를 생성한다.
- `lib/src/data/repositories/ask_requests.dart`: `../datasources/generated/tacittag/rag/v2/rag.pb.dart`를 import해 요청/응답을 매핑한다.
- `test/ask_question_test.dart`: `package:weld_dashboard/src/data/datasources/generated/tacittag/rag/v2/rag.pb.dart`를 import해 테스트한다.

## 바꿀 것
1. `protos/tacittag/rag/v2/rag.proto`를 삭제한다.
2. `protos/tacittag/rag/v1/rag.proto`를 `protos/mediatag/rag/v1/rag.proto`로 이동하고, 빈 `protos/tacittag/` 디렉토리를 정리한다.
3. 프로젝트 루트에서 `buf generate`를 실행해 `lib/src/data/datasources/generated/tacittag/rag/v2/`를 제거하고 `lib/src/data/datasources/generated/mediatag/rag/v1/` 생성 코드를 생성한다.
4. 아래 3개 파일의 import 경로를 `tacittag/rag/v2`에서 `mediatag/rag/v1`으로 변경한다.
   - `lib/src/data/datasources/remote/media_tag_data_source.dart`: `../generated/mediatag/rag/v1/rag.connect.client.dart`
   - `lib/src/data/repositories/ask_requests.dart`: `../datasources/generated/mediatag/rag/v1/rag.pb.dart`
   - `test/ask_question_test.dart`: `package:weld_dashboard/src/data/datasources/generated/mediatag/rag/v1/rag.pb.dart`
5. `lib/src/data/datasources/generated/mediatag/rag/v1/rag.connect.spec.dart`에 `static const name = 'mediatag.rag.v1.RagService';` 및 `/$name/AskQuestion`이 생성되었는지 확인한다.

## 유지할 것
- `RemoteAskRepository`, `AskQuestionUseCase`, `GetSessionHistoryUseCase`, UI(`video_multimodal` Ask 사이드 패널)의 기존 동작과 시그니처
- `protos/mediatag/` 아래 다른 서비스 proto 파일 및 생성 코드
- `buf.gen.yaml`, `buf.yaml` 설정

## 이번 작업에서 만들지 않음
- `v1`에 새로 추가된 RPC(`DeleteProject`, `GetIndexStats`)나 `Citation` 신규 필드(`asset_id`, `frame_path`)의 새 UI/도메인 기능 연동
- `AskQuestion` 요청/응답 매핑 로직 변경이나 리팩터

## 복잡한 코드 제거 및 금지
- 한 화면·한 동작을 위해 새 추상 계층, 전략, 팩토리, 제네릭 헬퍼를 만들지 않는다.
- 같은 역할의 위젯, ViewModel, UseCase, 화면 흐름이 있으면 그것을 쓴다.
- 이번 변경으로 쓰이지 않게 된 분기, 플래그, 래퍼, 죽은 코드는 제거한다.
- 조건 중첩과 모드 플래그 조합으로 경우를 늘리지 않는다.
- 호출을 한 겹 감싸기 위한 파일은 만들지 않는다. 파일 분리는 책임이 분명할 때만 한다.
- 새 상태관리, 새 디자인 시스템, 카드 UI를 도입하지 않는다.
- 프롬프트 범위 밖의 리팩터, 이름 정리, 스타일 통일을 끼워 넣지 않는다.

## 완료 확인
- `./scripts/agent_check.sh` 통과 (`dart analyze`)
- 관련 테스트가 있으면 `./scripts/agent_check.sh test/ask_question_test.dart` 통과
- 코드베이스(`lib/`, `test/`, `protos/`)에 `tacittag/rag/v2` 및 `tacittag.rag.v2` 참조가 남지 않았고, `rag.connect.spec.dart`가 `mediatag.rag.v1.RagService`(`/mediatag.rag.v1.RagService/AskQuestion`)를 가리키는지 확인
