# 타임라인 basis·segment 막대 UI (1~5)

## 목표

고급 옵션의 기준(basis)·막대 단위(segment_unit)가 일자별 수집 타임라인에서 읽히게 한다. 모드 줄·범례·막대 문구·추정·축 잘림·막대 클릭(job/pass)까지 맞춘다. 추가 RPC 없음.

## 먼저 읽을 것

1. `README.md` 목적 절
2. `.cursor/skills/apply-guidelines/SKILL.md`
3. `protos/mediatag/work/v1/work.proto` TimeBasis·SegmentUnit·TimeRange
4. `docs/guides/2026-11-23_수집 현황 KPI · 타임라인 변경 안내.md` 타임라인 단위
5. `docs/guides/2026-11-26_수집 날짜 조회 · 데이터 유형 변경 안내.md` 막대·estimated·축 밖
6. `present_collection_nodes_use_case.dart`, `collection_event.dart`, `collection_event_timeline_mapper.dart`, `collection_timeline_host.dart`, `collection_timeline_board_view.dart`, `collection_timeline_inspector.dart`

## 현재 상태

- VM이 basis/segment_unit을 ListCollectionNodes에 넣는다.
- Present가 segments→CollectionEvent. jobId/passId 미전달.
- 범례 고정: 수집 / 기록 없음. 모드 줄 없음.
- estimated: 액센트 색 + 제목 「추정 ·」. 점선 없음.
- windowLabel에 축 잘림 `→` 있음.
- 막대 클릭이 job/pass 상세로 안 이어지거나 event에 id가 없다.

## 바꿀 것

1. **모드 줄**: 타임라인 상단에 현재 basis·segment 문구  
   - WORK+JOB: `작업 구간 · 작업 막대`  
   - WORK+PASS: `작업 구간 · 패스 막대`  
   - COLLECTION: `수집 구간 · 기록 막대`
2. **Event 메타**: Present에서 segment `jobId`/`passId`를 CollectionEvent에 실음. PASS+passId면 막대 문구에 패스 힌트. COLLECTION은 번호 없음.
3. **범례**: basis에 맞게  
   - WORK: 작업 구간(또는 기존 수집 색 의미 유지하되 라벨을 작업 구간에 맞춤) / 기록 없음 / 추정  
   - COLLECTION: 기록 구간 / 기록 없음 / 추정  
   색은 STATUS_OK / STATUS_WARN / estimated 액센트 유지.
4. **축 잘림**: continuesBefore/After를 문구에 `←`/`→`로 일관 표시(왼쪽 잘림은 `←`, 오른쪽은 `→`).
5. **막대 클릭**: WORK이고 jobId가 있으면 기존 네비로 작업 상세(가능하면 passId 전달). id 없거나 COLLECTION이면 행/노드 선택만.

## 유지할 것

- ListCollectionNodes segments가 막대 소스
- `_applySegmentForLevel`, COLLECTION 시 segment 콤보 비활성
- neon_timeline 교체·점선 엔진 도입 금지
- 파이프라인·Shell ListJobs·작업자 필터 복구 금지

## 이번 작업에서 만들지 않음

- 추가 RPC, COLLECTION 전용 화면, 파일 행 타임라인 복구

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
- 관련 테스트 있으면 함께 통과
- WORK↔COLLECTION·JOB↔PASS 전환 시 모드 줄·범례가 바뀜
- PASS에서 passId 있으면 막대 문구에 패스 힌트
- estimated 범례·표시
- 축 잘림 ←/→
- WORK+jobId 막대 클릭 시 작업 상세 진입
