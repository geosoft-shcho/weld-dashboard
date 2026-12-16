import 'dart:typed_data';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/entities/label_vocab.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment_type.dart';
import 'package:weld_dashboard/src/domain/entities/work_detail_catalog.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/repositories/job_timeline_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/label_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/tool_run_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/work_detail_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_track_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_track_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_job_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/entities/ask_answer.dart';
import 'package:weld_dashboard/src/domain/repositories/ask_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/ask_question_use_case.dart';
import 'package:weld_dashboard/src/domain/repositories/ask_session_store.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_session_history_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/label_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_job_project_id_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_audio_waveform_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_timeseries_waveform_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_history_work_attachments_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_asset_lookup_page_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_job_passes_use_case.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_lookup_repository.dart';
import 'package:weld_dashboard/src/domain/entities/asset_lookup_row.dart';
import 'package:weld_dashboard/src/domain/entities/job_detail.dart';
import 'package:weld_dashboard/src/domain/repositories/job_admin_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/job_admin_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/tool_run_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_track_use_case.dart';
import 'package:weld_dashboard/src/presentation/core/di/locator.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/label_roots_session_cache.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/video_multimodal_screen.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/video_multimodal_view_model.dart';
import 'package:weld_dashboard/src/presentation/navigation/app_coordinator.dart';
import 'support/idle_list_screen_comments.dart';

void main() {
  setUp(() async {
    await locator.reset();
    LabelRootsSessionCache.clear();
    locator.registerFactoryParam<VideoMultimodalViewModel, String, void>((
      jobId,
      _,
    ) {
      final timeline = _FakeTimelineRepository();
      return VideoMultimodalViewModel(
        listHistoryWorkAttachmentsUseCase: ListHistoryWorkAttachmentsUseCase(
          _FakeWorkDetailRepository(),
        ),
        listAssetLookupPageUseCase: ListAssetLookupPageUseCase(
          _IdleAssetLookupRepository(),
        ),
        getJobTimelineUseCase: GetJobTimelineUseCase(timeline),
        getClipUseCase: GetClipUseCase(timeline),
        createTrackUseCase: CreateTrackUseCase(timeline),
        updateTrackUseCase: UpdateTrackUseCase(timeline),
        deleteTrackUseCase: DeleteTrackUseCase(timeline),
        createClipUseCase: CreateClipUseCase(timeline),
        updateClipUseCase: UpdateClipUseCase(timeline),
        deleteClipUseCase: DeleteClipUseCase(timeline),
          updateTimelineUseCase: UpdateTimelineUseCase(timeline),
        deleteTimelineUseCase: DeleteTimelineUseCase(timeline),
        toolRunUseCase: ToolRunUseCase(_IdleToolRunRepository()),
        labelUseCase: LabelUseCase(_IdleLabelRepository()),
        askQuestionUseCase: AskQuestionUseCase(_IdleAskRepository()),
        getSessionHistoryUseCase: GetSessionHistoryUseCase(_IdleAskRepository()),
        askSessionStore: _MemoryAskSessionStore(),
        loadJobProjectIdUseCase: LoadJobProjectIdUseCase(
          _FakeWorkDetailRepository(),
        ),
        loadTimeseriesWaveformUseCase: LoadTimeseriesWaveformUseCase(
          GetJobTimelineUseCase(timeline),
        ),
        loadAudioWaveformUseCase: LoadAudioWaveformUseCase(
          GetJobTimelineUseCase(timeline),
        ),
        jobAdminUseCase: JobAdminUseCase(_UnusedJobAdminRepository()),
        listJobPassesUseCase: ListJobPassesUseCase(_IdleAssetLookupRepository()),
        listScreenCommentsUseCase: idleListScreenCommentsUseCase(),
        createScreenCommentUseCase: idleCreateScreenCommentUseCase(),
        jobId: jobId,
      );
    });
  });

  tearDown(() async {
    await locator.reset();
  });

  testWidgets('shows the timeline for the open job', (tester) async {
    final coordinator = AppCoordinator();
    await tester.binding.setSurfaceSize(const Size(1440, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      FluentApp(
        home: ChangeNotifierProvider<AppCoordinator>.value(
          value: coordinator,
          child: const VideoMultimodalScreen(jobId: 'H001'),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('clip.mp4'), findsWidgets);
    expect(find.text('other.pdf'), findsNothing);
    expect(find.text('영상'), findsOneWidget);
  });
}

class _FakeTimelineRepository implements JobTimelineRepository {
  @override
  Future<JobTimeline> getTimeline({required String jobId}) async {
    return JobTimeline(
      jobId: jobId,
      name: '작업',
      tracks: const [
        TimelineTrack(
          trackId: 'track-video',
          name: '영상',
          order: 1,
          isVisible: true,
          clips: [
            TimelineClip(
              clipId: 'clip-1',
              trackId: 'track-video',
              kind: TimelineClipKind.video,
              startNs: '0',
              endNs: '10000000000',
              assetId: 'asset-1',
              fileName: 'clip.mp4',
              playbackUrl: 'https://example.test/clip.mp4',
              description: '',
              showsToolBadge: false,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Future<ClipDetail> getClip({required String clipId}) async {
    return ClipDetail.empty;
  }

  @override
  Future<void> createTrack({
    required String jobId,
    required String name,
    int? order,
    bool? isVisible,
  }) async {}

  @override
  Future<void> updateTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) async {}

  @override
  Future<void> deleteTrack({required String trackId}) async {}

  @override
  Future<void> createClip({
    required String trackId,
    required TimelineClipKind kind,
    required String startNs,
    required String endNs,
    String assetId = '',
    String labelValueId = '',
    String description = '',
    String fromClipId = '',
    String toClipId = '',
    String sourceStartNs = '',
    String sourceEndNs = '',
    String sourceClipId = '',
  }) async {}

  @override
  Future<void> updateClip({
    required String clipId,
    String? trackId,
    String? startNs,
    String? endNs,
    String? assetId,
    String? labelValueId,
    String? description,
    bool? isReviewed,
    String? sourceClipId,
  }) async {}

  @override
  Future<void> deleteClip({required String clipId}) async {}


  @override
  Future<void> updateTimeline({
    required String jobId,
    String? name,
    String? description,
  }) async {}

  @override
  Future<void> deleteTimeline({required String jobId}) async {}

  @override
  Future<String> readContent({required String url}) async => '';

  @override
  Future<Uint8List> readBytes({
    required String url,
    int? startByte,
    int? endByte,
  }) async => Uint8List(0);
}

class _IdleAskRepository implements AskRepository {
  @override
  Future<AskAnswer> askQuestion({
    required String projectId,
    required String question,
    String sessionId = '',
  }) {
    throw StateError('unused');
  }

  @override
  Future<AskSessionHistory> getSessionHistory({required String sessionId}) async {
    return const AskSessionHistory(sessionId: '');
  }
}

class _FakeWorkDetailRepository implements WorkDetailRepository {
  @override
  Future<String> loadProjectId({required String jobId}) async {
    return '';
  }

  @override
  Future<WorkDetailCatalog> loadCatalog({String jobId = ''}) async {
    return const WorkDetailCatalog(items: [], attachments: []);
  }

  @override
  Future<List<WorkAttachment>> listAttachments({String jobId = ''}) async {
    const attachments = [
      WorkAttachment(
        attachmentId: 'a1',
        jobId: 'H001',
        fileType: WorkAttachmentType.video,
        fileName: 'clip.mp4',
        note: '',
        content: 'assets/data/missing.mp4',
      ),
      WorkAttachment(
        attachmentId: 'a2',
        jobId: 'OTHER',
        fileType: WorkAttachmentType.pdf,
        fileName: 'other.pdf',
        note: '',
        content: 'memo',
      ),
    ];
    if (jobId.isEmpty) {
      return attachments;
    }
    return [
      for (final attachment in attachments)
        if (attachment.jobId == jobId) attachment,
    ];
  }
}

class _IdleLabelRepository implements LabelRepository {
  @override
  Future<List<LabelNode>> listLabels({bool includeDeprecated = false}) async =>
      const [];

  @override
  Future<LookupPage<LabelNode>> listLabelsPage({
    bool includeDeprecated = false,
    String query = '',
    int pageSize = 50,
    String pageToken = '',
  }) async =>
      const LookupPage<LabelNode>(items: [], nextPageToken: '');

  @override
  Future<LabelNode> createValue({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  }) {
    throw StateError('unused');
  }

  @override
  Future<LabelNode> updateValue({
    required String valueId,
    String? name,
    String? description,
    String? code,
    String? unit,
    bool? deprecated,
  }) {
    throw StateError('unused');
  }

  @override
  Future<LabelNode> renameValue({
    required String valueId,
    required String name,
  }) {
    throw StateError('unused');
  }

  @override
  Future<void> deprecateValue({required String valueId}) {
    throw StateError('unused');
  }
}

class _IdleToolRunRepository implements ToolRunRepository {
  @override
  Future<List<InferenceTool>> listEnabledTools({
    bool includeDisabled = false,
  }) async => const [];

  @override
  Future<List<ToolRunSnapshot>> listJobRuns({required String jobId}) async {
    return const [];
  }

  @override
  Future<ToolRunSnapshot> startRun({
    required String toolId,
    required ToolRunTargetKind kind,
    required String targetId,
  }) {
    throw StateError('unused');
  }

  @override
  Future<ToolRunSnapshot> getRun({required String runId}) {
    throw StateError('unused');
  }

  @override
  Future<ToolRunSnapshot> cancelRun({required String runId}) {
    throw StateError('unused');
  }

  @override
  Future<List<ToolRunQueue>> getQueue() async => const [];
}


class _MemoryAskSessionStore implements AskSessionStore {
  final Map<String, String> values = {};

  @override
  Future<String> readSessionId({required String jobId}) async {
    return values[jobId.trim()] ?? '';
  }

  @override
  Future<void> writeSessionId({
    required String jobId,
    required String sessionId,
  }) async {
    final id = jobId.trim();
    final session = sessionId.trim();
    if (id.isEmpty || session.isEmpty) {
      return;
    }
    values[id] = session;
  }

  @override
  Future<void> clearSessionId({required String jobId}) async {
    values.remove(jobId.trim());
  }
}

class _IdleAssetLookupRepository implements AssetLookupRepository {
  @override
  Future<AssetLookupPage> listAssets({
    required String kindCode,
    required String query,
    required String equipmentId,
    required bool unattachedOnly,
    String jobId = '',
    String projectId = '',
    String projectItemId = '',
    String workerId = '',
    String unitNo = '',
    String itemCode = '',
    String jointNo = '',
    int passNo = 0,
    bool sharedOnly = false,
    DateTime? startedFrom,
    DateTime? startedTo,
    String postprocessStatusCode = '',
    required int pageSize,
    required String pageToken,
  }) async {
    return const AssetLookupPage(rows: [], nextPageToken: '', totalCount: 0);
  }

  @override
  Future<List<JobPassOption>> listJobPasses({required String jobId}) async =>
      const [];

  @override
  Future<AssetLookupRow?> getAsset({required String assetId}) async => null;

  @override
  Future<void> deleteAsset({required String assetId}) async {}

  @override
  Future<String> updateAsset({
    required String assetId,
    required String subject,
    required String situation,
    DateTime? recordedAt,
    required List<String> changedFields,
  }) async => '';

  @override
  Future<String> readContent({required String url}) async => '';
}

class _UnusedJobAdminRepository implements JobAdminRepository {
  @override
  Future<void> attachAsset({
    required String jobId,
    required String assetId,
    required String passId,
  }) async {}

  @override
  Future<void> createPass({
    required String jobId,
    required PassEditDraft draft,
  }) async {}

  @override
  Future<void> deleteJob({required String jobId}) async {}

  @override
  Future<void> deletePass({required String passId}) async {}

  @override
  Future<void> detachAsset({
    required String jobId,
    required String assetId,
  }) async {}

  @override
  Future<JobDetail> getJobDetail({required String jobId}) {
    throw StateError('unused');
  }

  @override
  Future<JobDetail> updateJob({
    required JobDetail original,
    required JobEditDraft draft,
  }) {
    throw StateError('unused');
  }

  @override
  Future<JobDetail> updateJobReportSet({
    required String jobId,
    required String reportSetId,
  }) {
    throw StateError('unused');
  }

  @override
  Future<void> updatePass({
    required JobPassDetail original,
    required PassEditDraft draft,
  }) async {}
}
