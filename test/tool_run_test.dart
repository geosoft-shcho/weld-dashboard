import 'dart:async';
import 'dart:typed_data';

import 'package:fixnum/fixnum.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/asset/v1/asset.pbenum.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/run/v1/run.pb.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/tool/v1/tool.pb.dart';
import 'package:weld_dashboard/src/data/repositories/tool_run_requests.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/entities/label_vocab.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment_type.dart';
import 'package:weld_dashboard/src/domain/entities/work_detail_catalog.dart';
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
import 'package:weld_dashboard/src/domain/entities/job_detail.dart';
import 'package:weld_dashboard/src/domain/repositories/job_admin_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/job_admin_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_history_work_attachments_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_asset_lookup_page_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_job_passes_use_case.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_lookup_repository.dart';
import 'package:weld_dashboard/src/domain/entities/asset_lookup_row.dart';
import 'package:weld_dashboard/src/domain/use_cases/tool_run_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_track_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/label_roots_session_cache.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/video_multimodal_view_model.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/widgets/multimodal_dialogs.dart';
import 'support/idle_list_screen_comments.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('start request uses one RunTarget', () {
    final clip = buildStartRunRequest(
      toolId: '7',
      kind: ToolRunTargetKind.clip,
      targetId: '880',
    );
    expect(clip.trigger, RunTrigger.RUN_TRIGGER_MANUAL);
    expect(clip.target.whichTarget(), RunTarget_Target.clipId);
    expect(clip.target.clipId.toString(), '880');

    final asset = buildStartRunRequest(
      toolId: '7',
      kind: ToolRunTargetKind.asset,
      targetId: '5012',
    );
    expect(asset.trigger, RunTrigger.RUN_TRIGGER_MANUAL);
    expect(asset.target.whichTarget(), RunTarget_Target.assetId);

    final job = buildStartRunRequest(
      toolId: '7',
      kind: ToolRunTargetKind.job,
      targetId: '128',
    );
    expect(job.trigger, RunTrigger.RUN_TRIGGER_AUTO_TAGGING);
    expect(job.target.whichTarget(), RunTarget_Target.jobId);
    expect(job.toProto3Json().toString().contains('targetId'), isFalse);
  });

  test('list follows the job and get waits for the result', () {
    final listed = buildListJobRunsRequest('128');
    expect(listed.target.whichTarget(), RunTarget_Target.jobId);
    expect(listed.target.jobId.toString(), '128');

    final read = buildGetRunRequest('9');
    expect(read.waitForTerminal, isFalse);
    expect(read.runId.toString(), '9');

    expect(
      () => buildStartRunRequest(
        toolId: '7',
        kind: ToolRunTargetKind.job,
        targetId: '',
      ),
      throwsA(isA<ToolRunException>()),
    );
  });

  test('enabled tools omit disabled rows and queued is in progress', () {
    final tools = enabledInferenceTools([
      Tool(
        toolId: Int64(7),
        name: 'pose',
        enabled: true,
        dispatch: ToolDispatch.TOOL_DISPATCH_ON_DEMAND,
      ),
      Tool(
        toolId: Int64(9),
        name: 'asset-postprocess',
        toolVersion: '1',
        enabled: true,
        dispatch: ToolDispatch.TOOL_DISPATCH_MANDATORY,
        description:
            '업로드 후처리. 올린 파일의 속성·길이를 채우고 성적서 처리·센서/포즈 표준화 뒤 타임라인에 놓는다(mediatag 내장)',
      ),
      Tool(toolId: Int64(8), name: 'off', enabled: false),
      Tool(toolId: Int64.ZERO, name: 'missing', enabled: true),
    ]);
    expect(tools.map((tool) => tool.name), ['pose', 'asset-postprocess']);
    expect(
      tools.last.description,
      '업로드 후처리. 올린 파일의 속성·길이를 채우고 성적서 처리·센서/포즈 표준화 뒤 타임라인에 놓는다(mediatag 내장)',
    );

    final stt = enabledInferenceTools([
      Tool(
        toolId: Int64(1),
        name: 'STT faster-whisper',
        endpoint: 'http://192.168.100.3:38901',
        remoteModelName: 'faster-whisper',
        toolVersion: 'large-v3-turbo',
        pattern: ToolPattern.TOOL_PATTERN_PUSH,
        payloadKind: 'stt',
        supportedInputKinds: [AssetKind.ASSET_KIND_VIDEO],
        unit: ToolUnit.TOOL_UNIT_SECOND,
        dispatch: ToolDispatch.TOOL_DISPATCH_ON_DEMAND,
        description: '음성에서 대사를 글자로 옮긴다',
        enabled: true,
      ),
    ]);
    expect(stt.single.description, '음성에서 대사를 글자로 옮긴다');
    expect(stt.single.isSpeechToText, isTrue);
    expect(
      stt.single.summary,
      'id 1 · endpoint http://192.168.100.3:38901\n'
      'model faster-whisper · version large-v3-turbo\n'
      'pattern push · payload stt · input video · unit second · dispatch on demand',
    );
    expect(stt.single.inputClipKinds, {TimelineClipKind.video});
    expect(tools.first.inputClipKinds, isEmpty);

    final queued = toolRunSnapshotFrom(
      Run(
        runId: Int64(3),
        toolId: Int64(7),
        status: RunStatus.RUN_STATUS_QUEUED,
      ),
    );
    expect(queued.status, ToolRunStatus.queued);
    expect(queued.isInProgress, isTrue);

    final running = toolRunSnapshotFrom(
      Run(
        runId: Int64(4),
        toolId: Int64(7),
        status: RunStatus.RUN_STATUS_RUNNING,
        progressPercent: 40,
        estimatedRemainingSeconds: 0,
      ),
    );
    expect(running.progressPercent, 40);
    expect(running.estimatedRemainingSeconds, 0);
  });

  test('start prefers a clip, then a file, then the job', () async {
    final repository = _ScriptedToolRuns();
    final useCase = ToolRunUseCase(repository);

    await useCase.start(toolId: '7', jobId: '128', clipId: '10', assetId: '20');
    expect(repository.startedKind, ToolRunTargetKind.clip);
    expect(repository.startedTargetId, '10');

    await useCase.start(toolId: '7', jobId: '128', clipId: '', assetId: '20');
    expect(repository.startedKind, ToolRunTargetKind.asset);
    expect(repository.startedTargetId, '20');

    await useCase.start(toolId: '7', jobId: '128', clipId: '', assetId: '');
    expect(repository.startedKind, ToolRunTargetKind.job);
    expect(repository.startedTargetId, '128');
  });

  testWidgets('inference dialog lists enabled tools', (tester) async {
    final tools = _ScriptedToolRuns()
      ..tools = const [
        InferenceTool(
          toolId: '7',
          name: 'pose',
          summary: 'id 7 · pattern push · input video',
        ),
      ];
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);
    await viewModel.openTimeline();

    await tester.pumpWidget(
      fluent.FluentApp(
        home: Builder(
          builder: (context) {
            return fluent.Button(
              onPressed: () =>
                  showMultimodalInferencePicker(context, viewModel),
              child: const Text('열기'),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('열기'));
    await tester.pump();
    await tester.pump();

    expect(find.text('도구를 고르세요'), findsOneWidget);
    expect(find.text('클립을 고르세요'), findsOneWidget);
    expect(find.text('도구(모델)'), findsOneWidget);
    expect(find.text('클립 대상'), findsOneWidget);
    expect(find.byType(fluent.ComboBox<String>), findsNWidgets(2));
    expect(find.text('실행'), findsOneWidget);

    final toolCombo = tester.widget<fluent.ComboBox<String>>(
      find.byType(fluent.ComboBox<String>).first,
    );
    toolCombo.onChanged?.call('7');
    await tester.pump();

    expect(find.text('id'), findsNothing);
    expect(find.text('pattern'), findsNothing);
    expect(find.text('input'), findsOneWidget);
    expect(find.text('video'), findsOneWidget);
    expect(find.text('pose-sample'), findsNothing);
    await tester.pump(const Duration(milliseconds: 150));
  });

  testWidgets('run starts the tool chosen in the list', (tester) async {
    final tools = _ScriptedToolRuns()
      ..tools = const [
        InferenceTool(toolId: '7', name: 'pose'),
        InferenceTool(toolId: '8', name: 'bbox'),
      ];
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);
    await viewModel.openTimeline();

    await tester.pumpWidget(
      fluent.FluentApp(
        home: Builder(
          builder: (context) {
            return fluent.Button(
              onPressed: () =>
                  showMultimodalInferencePicker(context, viewModel),
              child: const Text('열기'),
            );
          },
        ),
      ),
    );
    await tester.tap(find.text('열기'));
    await tester.pump();
    await tester.pump();

    fluent.FilledButton runButton() {
      return tester.widget<fluent.FilledButton>(
        find.widgetWithText(fluent.FilledButton, '실행'),
      );
    }

    expect(runButton().onPressed, isNull);
    expect(find.byType(fluent.ComboBox<String>), findsNWidgets(2));

    final toolCombo = tester.widget<fluent.ComboBox<String>>(
      find.byType(fluent.ComboBox<String>).at(0),
    );
    toolCombo.onChanged?.call('8');
    await tester.pump();
    expect(viewModel.inferenceModelName, isEmpty);
    expect(runButton().onPressed, isNull);

    final clipCombo = tester.widget<fluent.ComboBox<String>>(
      find.byType(fluent.ComboBox<String>).at(1),
    );
    clipCombo.onChanged?.call('10');
    await tester.pump();
    expect(runButton().onPressed, isNotNull);

    await tester.tap(find.text('실행'));
    await tester.pump();
    expect(viewModel.inferenceModelName, 'bbox');
    expect(tools.startedKind, ToolRunTargetKind.clip);
    expect(tools.startedTargetId, '10');
    expect(find.text('추론 모델/작업 도구 선택'), findsNothing);
    await tester.pump(const Duration(milliseconds: 150));
  });

  test('opening the page restores a queued run', () async {
    final tools = _ScriptedToolRuns()
      ..jobRuns = [
        const ToolRunSnapshot(
          runId: '4',
          toolId: '7',
          status: ToolRunStatus.queued,
          errorMessage: '',
        ),
      ]
      ..tools = const [InferenceTool(toolId: '7', name: 'pose')];
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();

    expect(viewModel.inferencePhase, InferencePanelPhase.queued);
    expect(viewModel.inferenceModelName, 'pose');
    expect(viewModel.inferenceMessage, isEmpty);
  });

  test('a selected clip is the run target', () async {
    final tools = _ScriptedToolRuns();
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '10',
    );

    expect(tools.startedKind, ToolRunTargetKind.clip);
    expect(tools.startedTargetId, '10');
    expect(viewModel.inferencePhase, InferencePanelPhase.queued);
    expect(viewModel.selectedClipId, '10');
  });

  test('empty clipId does not start a run', () async {
    final tools = _ScriptedToolRuns();
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '',
    );

    expect(tools.startedTargetId, isEmpty);
    expect(viewModel.inferencePhase, InferencePanelPhase.failed);
    expect(viewModel.inferenceMessage, '클립 대상을 고르세요.');
  });

  test('speech to text does not start on a non-audio clip', () async {
    final tools = _ScriptedToolRuns();
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '1',
      toolName: 'STT',
      clipId: '10',
      isSpeechToText: true,
    );

    expect(tools.startedTargetId, isEmpty);
    expect(viewModel.inferencePhase, InferencePanelPhase.failed);
    expect(
      viewModel.inferenceMessage,
      'STT는 음성 클립을 대상으로 실행하세요. 음성 클립을 고른 뒤 다시 실행하세요.',
    );
  });

  test('StartRun stays queued until GetRun reports success', () async {
    final tools = _ScriptedToolRuns()
      ..startStatus = ToolRunStatus.succeeded
      ..nextReads.add(
        const ToolRunSnapshot(
          runId: '3',
          toolId: '7',
          status: ToolRunStatus.queued,
          errorMessage: '',
        ),
      );
    final timeline = _QuietTimelineRepository();
    final viewModel = _viewModel(tools, timeline: timeline);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '10',
    );
    await _flushTurns();

    expect(tools.getCount, greaterThan(0));
    expect(tools.startedKind, ToolRunTargetKind.clip);
    expect(tools.startedTargetId, '10');
    expect(viewModel.inferencePhase, InferencePanelPhase.queued);
    expect(viewModel.inferenceMessage, isEmpty);
    expect(timeline.readCount, 1);
  });

  test('GetRun success reloads the timeline', () async {
    final tools = _ScriptedToolRuns()
      ..nextReads.add(
        const ToolRunSnapshot(
          runId: '3',
          toolId: '7',
          status: ToolRunStatus.succeeded,
          errorMessage: '',
        ),
      );
    final timeline = _QuietTimelineRepository();
    final viewModel = _viewModel(tools, timeline: timeline);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    final commentsBefore = viewModel.commentListReloadCount;
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '10',
    );
    await _flushTurns();

    expect(viewModel.inferencePhase, InferencePanelPhase.hidden);
    expect(timeline.readCount, greaterThan(1));
    expect(viewModel.timelineTracks, isNotEmpty);
    expect(viewModel.commentListReloadCount, greaterThan(commentsBefore));
  });

  test('cancel calls CancelRun and closes the panel', () async {
    final tools = _ScriptedToolRuns();
    final viewModel = _viewModel(tools);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '10',
    );
    await viewModel.didCancelInference();

    expect(tools.cancelCount, 1);
    expect(viewModel.inferencePhase, InferencePanelPhase.hidden);
    expect(viewModel.isInferenceVisible, isFalse);
  });

  test('a failed run keeps the board and shows the server message', () async {
    final tools = _ScriptedToolRuns()
      ..nextReads.add(
        const ToolRunSnapshot(
          runId: '3',
          toolId: '7',
          status: ToolRunStatus.failed,
          errorMessage: '모델 오류',
        ),
      );
    final timeline = _QuietTimelineRepository();
    final viewModel = _viewModel(tools, timeline: timeline);
    addTearDown(viewModel.dispose);

    await viewModel.openTimeline();
    await viewModel.didStartInference(
      toolId: '7',
      toolName: 'pose',
      clipId: '10',
    );
    await _flushTurns();

    expect(viewModel.inferencePhase, InferencePanelPhase.failed);
    expect(viewModel.inferenceMessage, '모델 오류');
    expect(timeline.readCount, 1);
    expect(viewModel.commentListReloadCount, 0);
  });
}

Future<void> _flushTurns() async {
  await Future<void>.delayed(Duration.zero);
  await Future<void>.delayed(Duration.zero);
}

VideoMultimodalViewModel _viewModel(
  _ScriptedToolRuns tools, {
  JobTimelineRepository? timeline,
  WorkDetailRepository? workDetail,
}) {
  final timelineRepository = timeline ?? _QuietTimelineRepository();
  final detail = workDetail ?? _EmptyWorkDetailRepository();
  LabelRootsSessionCache.clear();
  return VideoMultimodalViewModel(
    listHistoryWorkAttachmentsUseCase: ListHistoryWorkAttachmentsUseCase(
      detail,
    ),
    listAssetLookupPageUseCase: ListAssetLookupPageUseCase(
      _WorkDetailAssetLookupRepository(detail),
    ),
    getJobTimelineUseCase: GetJobTimelineUseCase(timelineRepository),
    getClipUseCase: GetClipUseCase(timelineRepository),
    createTrackUseCase: CreateTrackUseCase(timelineRepository),
    updateTrackUseCase: UpdateTrackUseCase(timelineRepository),
    deleteTrackUseCase: DeleteTrackUseCase(timelineRepository),
    createClipUseCase: CreateClipUseCase(timelineRepository),
    updateClipUseCase: UpdateClipUseCase(timelineRepository),
    deleteClipUseCase: DeleteClipUseCase(timelineRepository),
    updateTimelineUseCase: UpdateTimelineUseCase(timelineRepository),
    deleteTimelineUseCase: DeleteTimelineUseCase(timelineRepository),
    toolRunUseCase: ToolRunUseCase(tools),
    labelUseCase: LabelUseCase(_IdleLabelRepository()),
    askQuestionUseCase: AskQuestionUseCase(_IdleAskRepository()),
    getSessionHistoryUseCase: GetSessionHistoryUseCase(_IdleAskRepository()),
    askSessionStore: _MemoryAskSessionStore(),
    loadJobProjectIdUseCase: LoadJobProjectIdUseCase(
      workDetail ?? _EmptyWorkDetailRepository(),
    ),
    loadTimeseriesWaveformUseCase: LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(timelineRepository),
    ),
    loadAudioWaveformUseCase: LoadAudioWaveformUseCase(
      GetJobTimelineUseCase(timelineRepository),
    ),
    jobAdminUseCase: JobAdminUseCase(_UnusedJobAdminRepository()),
    listJobPassesUseCase: ListJobPassesUseCase(
      _WorkDetailAssetLookupRepository(detail),
    ),
    listScreenCommentsUseCase: idleListScreenCommentsUseCase(),
    createScreenCommentUseCase: idleCreateScreenCommentUseCase(),
    jobId: '128',
    toolRunPoll: Duration.zero,
  );
}

class _ScriptedToolRuns implements ToolRunRepository {
  List<InferenceTool> tools = const [];
  List<ToolRunSnapshot> jobRuns = const [];
  final List<ToolRunSnapshot> nextReads = [];
  ToolRunTargetKind? startedKind;
  String startedTargetId = '';
  ToolRunStatus startStatus = ToolRunStatus.queued;
  int cancelCount = 0;
  int getCount = 0;

  @override
  Future<List<InferenceTool>> listEnabledTools({
    bool includeDisabled = false,
  }) async => tools;

  @override
  Future<List<ToolRunSnapshot>> listJobRuns({required String jobId}) async {
    return jobRuns;
  }

  @override
  Future<ToolRunSnapshot> startRun({
    required String toolId,
    required ToolRunTargetKind kind,
    required String targetId,
  }) async {
    startedKind = kind;
    startedTargetId = targetId;
    return ToolRunSnapshot(
      runId: '3',
      toolId: '7',
      status: startStatus,
      errorMessage: '',
    );
  }

  @override
  Future<ToolRunSnapshot> getRun({required String runId}) {
    getCount += 1;
    if (nextReads.isEmpty) {
      return Completer<ToolRunSnapshot>().future;
    }
    return Future.value(nextReads.removeAt(0));
  }

  @override
  Future<ToolRunSnapshot> cancelRun({required String runId}) async {
    cancelCount += 1;
    return ToolRunSnapshot(
      runId: runId,
      toolId: '7',
      status: ToolRunStatus.canceled,
      errorMessage: '',
    );
  }

  @override
  Future<List<ToolRunQueue>> getQueue() async => const [];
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

class _EmptyWorkDetailRepository implements WorkDetailRepository {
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
    return const [];
  }
}

class _QuietTimelineRepository implements JobTimelineRepository {
  int readCount = 0;

  JobTimeline _timeline(String jobId) {
    return JobTimeline(
      jobId: jobId,
      name: '작업',
      tracks: const [
        TimelineTrack(
          trackId: '1',
          name: '영상',
          order: 1,
          clips: [
            TimelineClip(
              clipId: '10',
              trackId: '1',
              kind: TimelineClipKind.video,
              startNs: '0',
              endNs: '10000000000',
              assetId: '20',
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
  Future<JobTimeline> getTimeline({required String jobId}) async {
    readCount += 1;
    return _timeline(jobId);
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

class _WorkDetailAssetLookupRepository implements AssetLookupRepository {
  _WorkDetailAssetLookupRepository(this._workDetail);

  final WorkDetailRepository _workDetail;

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
    final attachments = await _workDetail.listAttachments(jobId: jobId);
    final rows = [
      for (final attachment in attachments)
        AssetLookupRow(
          assetId: attachment.attachmentId,
          kindCode: attachment.fileType == WorkAttachmentType.video
              ? 'video'
              : attachment.fileType == WorkAttachmentType.audio
              ? 'audio'
              : 'document',
          fileName: attachment.fileName,
          equipmentId: '',
          sizeBytes: 0,
          durationNs: int.tryParse(attachment.durationNs),
          isDerived: false,
          isAttached: true,
          contentUrl: attachment.content,
        ),
    ];
    return AssetLookupPage(
      rows: rows,
      nextPageToken: '',
      totalCount: rows.length,
    );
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
