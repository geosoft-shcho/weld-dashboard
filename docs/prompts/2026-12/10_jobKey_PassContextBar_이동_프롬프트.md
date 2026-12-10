# jobKey 항목을 job_info_tab에서 제거하고 PassContextBar에 표기

## 목표

`job_info_tab.dart`에서 읽기 전용 `detail.jobKey` 텍스트를 제거하고, `PassContextBar`의 `contextData` 카드 항목(`작업키`)으로 표기한다.

## 바꿀 것

1. `lib/src/domain/entities/pass_joint_context.dart`
   - `this.jobKey = ''` 및 `final String jobKey;` 추가.
2. `lib/src/data/repositories/remote_pass_waveform_repository.dart`
   - `_contextFrom`에서 `jobKey: job.jobKey` 전달.
3. `lib/src/presentation/features/job_lookup/job_lookup_detail_view_model.dart`
   - `contextData`에서 `jobKey: (_detail?.jobKey.isNotEmpty ?? false) ? _detail!.jobKey : job.jobKey` 전달.
4. `lib/src/presentation/core/widgets/pass_context_bar.dart`
   - `_card` 항목에 `('작업키', data.jobKey)` 추가 (`공통키` 바로 다음).
5. `lib/src/presentation/features/job_lookup/widgets/job_info_tab.dart`
   - `if (detail.jobKey.isNotEmpty) ...` 블록(L244~247) 제거.

## 복잡한 코드 제거 및 금지

- 새 추상 계층, 헬퍼, 상태관리를 추가하지 않는다.
- 요청 범위 밖의 리팩터·이름 정리·스타일 통일을 하지 않는다.
- 커밋·푸시는 하지 않는다.

## 완료 기준

- `./scripts/agent_check.sh` 통과 (`dart analyze` 무경고).
