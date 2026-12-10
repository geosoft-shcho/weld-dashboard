# 프로파일·품질 이슈 페이지 LookupDetailScaffold 레이아웃 통일

## 목표
`PassProfileScreen`과 `QualityIssueScreen`의 상단 레이아웃을 `JobLookupDetailScreen`과 동일한 `LookupDetailScaffold` 구조로 통일한다.

## 먼저 읽을 것
- `lib/src/presentation/features/job_lookup/job_lookup_detail_screen.dart`
- `lib/src/presentation/core/widgets/lookup_detail_scaffold.dart`
- `lib/src/presentation/features/pass_profile/pass_profile_screen.dart`
- `lib/src/presentation/features/quality_issue/quality_issue_screen.dart`

## 바꿀 것
1. `pass_profile_screen.dart`:
   - `_PassProfileBody`의 최상위 `ColoredBox` + `ScaffoldPage`를 `LookupDetailScaffold`로 교체한다.
   - `board?.context` 기반으로 `title` (`ctx == null ? '패스 프로파일' : '${ctx.projectNo}_${ctx.unitNo}-${ctx.itemCode} · ${ctx.jointNo}'`), `jobId` 기반으로 `subtitle` (`jobId.isEmpty ? '' : '#$jobId'`)을 구성한다.
   - `onBack`은 `coordinator.didTapBackToWorkHistory(context)`로 연결하고, `commandBarExtra`에 `작업 상세` (`didTapOpenWorkDetail`), `품질 이슈` (`didTapOpenQualityIssue`) 버튼을 배치한다.
2. `quality_issue_screen.dart`:
   - `_QualityIssueBody`의 최상위 `ColoredBox` + `ScaffoldPage`를 `LookupDetailScaffold`로 교체한다.
   - `board?.context` 기반으로 `title` (`ctx == null ? '품질 이슈' : '${ctx.projectNo}_${ctx.unitNo}-${ctx.itemCode} · ${ctx.jointNo}'`), `jobId` 기반으로 `subtitle` (`jobId.isEmpty ? '' : '#$jobId'`)을 구성한다.
   - `onBack`은 `coordinator.didTapBackToWorkHistory(context)`로 연결하고, `commandBarExtra`에 `작업 상세` (`didTapOpenWorkDetail`), `프로파일` (`didTapOpenPassProfile`) 버튼을 배치한다.

## 유지할 것
- 두 화면의 `ScreenCommentBinder`, `PassContextBar`, 패스 탭, 파형 툴바/차트, 비교 요약, 품질 결과 테이블, 로딩/에러/빈 상태 분기
- `context.select` 기반의 최소 리빌드 구조

## 금지 사항
- `LookupDetailScaffold` 수정 금지
- 프롬프트 범위 밖 리팩터·이름 정리·스타일 통일 금지
- 새 추상 계층·헬퍼·상태관리 추가 금지
- 복잡한 코드 추가 금지

## 완료 확인
- `./scripts/agent_check.sh` 통과
