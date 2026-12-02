# 센서 CSV · 업로드 파이프라인 연동

## 목표
우선순위 ① 표준화본 CSV·`GetPassWaveform`의 새 채널·시간 열(`t_ns`, `wire_speed_m_min`)로 다중 모달·파형 화면이 맞게 보이게 한다. ① 검증 통과 후에만 ②로 넘어가, 업로드 창은 정하기만 하고 닫고, 조각 전송은 앱 업로드 관리자가, stalled/registrable 재시도는 적재 파이프라인에서 하게 한다.

## 먼저 읽을 것
1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md` (가이드라인 저장소는 워킹 트리 밖에서 읽기만)
3. `lib/src/domain/timeseries_csv_parser.dart`, `lib/src/data/repositories/remote_pass_waveform_repository.dart`, `test/timeseries_csv_parser_test.dart`, `lib/src/domain/entities/upload_trace.dart`, `lib/src/data/repositories/remote_trace_repository.dart`, `lib/src/presentation/features/collection_monitoring/pipeline_trace_view_model.dart`, `lib/src/data/datasources/asset_tus_upload_web.dart`, `lib/src/presentation/features/asset_lookup/asset_upload_dialog.dart`, `lib/src/domain/use_cases/upload_asset_queue_use_case.dart`, `lib/src/domain/entities/camera_recording.dart`, `lib/src/data/datasources/asset_file_picker_web.dart`
4. `docs/guides/2026-12-02_센서 CSV 이름 변경 · 데이터 유형 배치 안내.md`, `docs/guides/2026-12-02_업로드 화면 개선 · 적재 파이프라인 이어 올리기 안내.md`, `protos/mediatag/work/v1/work.proto`, `protos/mediatag/trace/v1/trace.proto`

## 현재 상태
- `timeseries_csv_parser.dart`: 시간 열에 `t_ns` 없음 → 행×10ms. 속도에 `wire_speed_m_min` 없음 → 속도 빈 그래프.
- `remote_pass_waveform_repository.dart`: `_channelKey` 소문자화로 current/voltage/rpm은 맞지만 `wire_speed_m_min` case 없음.
- `TraceSnapshot`/`remote_trace_repository`: `upload_id`·`stalled`·`registrable`·`kept_until`·`created_by`·`mine` 미매핑.
- 업로드는 창 안에서 진행, tus는 전체 `Uint8List`를 메모리에 올린 뒤 자름.
- 파이프라인에 이어 올리기·다시 등록 버튼 없음.

## 게이트
Phase 1이 `./scripts/agent_check.sh test/timeseries_csv_parser_test.dart`와 구현 후 검수를 통과하기 전에는 Phase 2 파일을 수정하지 않는다.

## 바꿀 것

### Phase 1 — 센서 CSV
1. `timeseries_csv_parser.dart`: 시간 후보에 `t_ns` 추가. 속도 fallback/`_isSpeedChannel`에 `wire_speed_m_min` 추가(예전 이름 유지).
2. `remote_pass_waveform_repository.dart`: 속도 case에 `wire_speed_m_min` 추가.
3. `timeseries_csv_parser_test.dart`: `t_ns` + `wire_speed_m_min` 케이스 반영.

### Phase 2 — 업로드 (Phase 1 통과 후만)
1. `TraceSnapshot`에 uploadId·stalled·registrable·keptUntil·totalBytes·receivedBytes·createdBy 매핑. `listTraces(mine:)`. 파이프라인 「내 업로드」 필터.
2. stalled → [이어 올리기], registrable → [정보 고쳐 다시 등록], keptUntil 표시. tus HEAD+PATCH resume, `POST /assets {uploadId,…}`.
3. 앱 업로드 관리자(locator 싱글톤 ChangeNotifier): 창은 POST /uploads 후 닫기, File.slice PATCH, beforeunload, 상단 n/m → 파이프라인. 32MB 미만도 tus.
4. 업로드 창: 파일 먼저·파일별 표, ListDataTypes 미리채우기·dataTypeId, 시간 0 상태, 놓일 자리 미리보기.

## 유지할 것
- 전류·전압·rpm 소문자 매칭. RetryPostprocess 기존 경로. 생성 코드 직접 수정 금지.
- Phase 1에서 업로드·파이프라인 파일 수정 금지.

## 이번 작업에서 만들지 않음
- 폴더 통째 올리기, File System Access API 영속 핸들, 공사 필수 데이터 유형 UI, 데이터 유형 관리 CRUD, 막대 단위 노드 유지, 골격 관절 전용 UI, `/clips/{id}/content` 구간만 받기.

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
- 관련 테스트가 있으면 `./scripts/agent_check.sh <test 경로…>` 통과
- Phase 1: CSV `t_ns`·`wire_speed_m_min`로 시간·속도 표시, agent_check(test) 통과 후 Phase 2 시작
- Phase 2: 창 정하기→관리자 전송→파이프라인 stalled/registrable 재시도·mine 동작
