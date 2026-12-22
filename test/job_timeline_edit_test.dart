import 'dart:async';
import 'dart:typed_data';

import 'package:weld_dashboard/src/presentation/features/video_multimodal/widgets/timeline_board_helpers.dart';

import 'package:connectrpc/connect.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/asset/v1/asset.pbenum.dart';
import 'package:weld_dashboard/src/data/repositories/remote_work_detail_repository.dart';
import 'package:weld_dashboard/src/data/repositories/job_timeline_edit_requests.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/entities/label_vocab.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment_type.dart';
import 'package:weld_dashboard/src/domain/entities/work_detail_catalog.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/repositories/job_timeline_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/label_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/tool_run_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/work_detail_repository.dart';
import 'package:weld_dashboard/src/domain/timeline_time.dart';
import 'package:weld_dashboard/src/domain/entities/asset_upload.dart';
import 'package:weld_dashboard/src/domain/entities/camera_recording.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/entities/upload_data_type.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_screen_comment_use_case.dart';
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
import 'package:weld_dashboard/src/presentation/features/video_multimodal/widgets/multimodal_timeline_board.dart';
import 'support/idle_list_screen_comments.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('asset kind becomes the same clip kind', () {
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_TIMESERIES,
        fileName: 'signals_30fps.csv',
      ),
      TimelineClipKind.timeseries,
    );
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_POSE,
        fileName: 'pose.json',
      ),
      TimelineClipKind.pose,
    );
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_SUBTITLE,
        fileName: 'caption.vtt',
      ),
      TimelineClipKind.subtitle,
    );
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_POINTCLOUD,
        fileName: 'depth.ply',
      ),
      TimelineClipKind.pointCloud,
    );
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_REGION,
        fileName: 'boxes.json',
      ),
      TimelineClipKind.region,
    );
    expect(
      timelineClipKindFromAssetKind(
        AssetKind.ASSET_KIND_DOCUMENT,
        fileName: 'sheet.pdf',
      ),
      TimelineClipKind.pdf,
    );
  });

  test('update mask lists only changed fields', () {
    final request = buildUpdateClipRequest(clipId: '1', startNs: '1000000000');

    expect(request.clip.clipId.toString(), '1');
    expect(request.clip.timelineStartNs.toString(), '1000000000');
    expect(request.clip.hasTimelineEndNs(), isFalse);
    expect(request.clip.hasTrackId(), isFalse);
    expect(request.clip.hasProvenance(), isFalse);
    expect(request.updateMask.paths, ['timeline_start_ns']);
    expect(request.updateMask.toProto3Json(), 'timelineStartNs');
  });

  test('timeline update mask lists only the changed name', () {
    final request = buildUpdateTimelineRequest(jobId: '128', name: '수정한 이름');

    expect(request.timeline.jobId.toString(), '128');
    expect(request.timeline.name, '수정한 이름');
    expect(request.updateMask.paths, ['name']);
  });

  test('timeline delete sends only the job id', () {
    final request = buildDeleteTimelineRequest(jobId: '128');

    expect(request.jobId.toString(), '128');
  });

  test('track update omits fields that were not changed', () {
    final request = buildUpdateTrackRequest(trackId: '1', name: '음성');

    expect(request.track.name, '음성');
    expect(request.track.hasOrder(), isFalse);
    expect(request.track.hasVisible(), isFalse);
    expect(request.updateMask.paths, ['name']);
  });

  test('create clip attaches by asset id and skips provenance', () {
    final request = buildCreateClipRequest(
      trackId: '1',
      kind: TimelineClipKind.video,
      startNs: '0',
      endNs: '1000000000',
      assetId: '20',
    );

    expect(request.clip.hasClipId(), isFalse);
    expect(request.clip.hasProvenance(), isFalse);
    expect(request.clip.hasKind(), isTrue);
    expect(request.clip.source.assetId.toString(), '20');
    expect(request.clip.source.hasAssetDurationNs(), isFalse);
    expect(request.clip.source.hasAssetStartTimeNs(), isFalse);
    expect(request.clip.timelineEndNs.toString(), '1000000000');
    expect(
      request.clip.timelineStartNs.compareTo(request.clip.timelineEndNs),
      lessThan(0),
    );
  });

  test('create clip sends the source interval and omits read-only fields', () {
    final request = buildCreateClipRequest(
      trackId: '1',
      kind: TimelineClipKind.video,
      startNs: '10000000000',
      endNs: '399295000000',
      assetId: '20',
      sourceStartNs: '0',
      sourceEndNs: '389295000000',
    );

    expect(request.clip.source.startNs.toString(), '0');
    expect(request.clip.source.endNs.toString(), '389295000000');
    expect(request.clip.source.hasAssetDurationNs(), isFalse);
    expect(request.clip.source.hasAssetStartTimeNs(), isFalse);
    expect(request.clip.timelineStartNs.toString(), '10000000000');
    expect(request.clip.timelineEndNs.toString(), '399295000000');
  });

  test('relation clip sends kind and the two clip ids', () {
    final request = buildCreateClipRequest(
      trackId: '3',
      kind: TimelineClipKind.relation,
      startNs: '0',
      endNs: '1000000000',
      description: 'clip.mp4 ↔ take-b.mp4',
      fromClipId: '1',
      toClipId: '2',
    );

    expect(request.clip.kind.name, 'CLIP_KIND_RELATION');
    expect(request.clip.relation.fromClipId.toString(), '1');
    expect(request.clip.relation.toClipId.toString(), '2');
    expect(request.clip.hasSource(), isFalse);
    expect(request.clip.hasLabelValueId(), isFalse);
    expect(request.clip.hasProvenance(), isFalse);
    expect(request.clip.hasClipId(), isFalse);
    expect(request.clip.description, 'clip.mp4 ↔ take-b.mp4');
  });

  test('create track leaves id and visibility for the server', () {
    final request = buildCreateTrackRequest(jobId: '1', name: '자막');

    expect(request.track.jobId.toString(), '1');
    expect(request.track.hasTrackId(), isFalse);
    expect(request.track.hasVisible(), isFalse);
  });

  test('closed interval is rejected before a write', () async {
    final repository = _ThrowingTimelineRepository();
    expect(
      () => CreateClipUseCase(repository).execute(
        trackId: 'track-1',
        kind: TimelineClipKind.video,
        startNs: '5',
        endNs: '5',
      ),
      throwsA(
        isA<JobTimelineException>().having(
          (error) => error.failure,
          'failure',
          JobTimelineFailure.invalidArgument,
        ),
      ),
    );
    expect(repository.writeCount, 0);
  });

  test(
    'a source interval past the asset length is rejected before a write',
    () async {
      final repository = _ThrowingTimelineRepository();
      expect(
        () => CreateClipUseCase(repository).execute(
          trackId: 'track-1',
          kind: TimelineClipKind.video,
          startNs: '0',
          endNs: '1000000000',
          sourceStartNs: '0',
          sourceEndNs: '2000000000',
          sourceLimitNs: '1000000000',
        ),
        throwsA(
          isA<JobTimelineException>().having(
            (error) => error.failure,
            'failure',
            JobTimelineFailure.invalidArgument,
          ),
        ),
      );
      expect(repository.writeCount, 0);
    },
  );

  test('a relation of the same clip is rejected before a write', () async {
    final repository = _ThrowingTimelineRepository();
    expect(
      () => CreateClipUseCase(repository).execute(
        trackId: 'track-1',
        kind: TimelineClipKind.relation,
        startNs: '0',
        endNs: '1000000000',
        fromClipId: '1',
        toClipId: '1',
      ),
      throwsA(
        isA<JobTimelineException>().having(
          (error) => error.failure,
          'failure',
          JobTimelineFailure.invalidArgument,
        ),
      ),
    );
    expect(repository.writeCount, 0);
  });

  test('tag CreateClip is rejected before a write', () async {
    final repository = _ThrowingTimelineRepository();
    expect(
      () => CreateClipUseCase(repository).execute(
        trackId: 'track-1',
        kind: TimelineClipKind.tag,
        startNs: '0',
        endNs: '1000000000',
        labelValueId: '10',
      ),
      throwsA(
        isA<JobTimelineException>().having(
          (error) => error.failure,
          'failure',
          JobTimelineFailure.invalidArgument,
        ),
      ),
    );
    expect(repository.writeCount, 0);
  });

  test('connect codes stay distinct', () {
    final overlap = timelineExceptionFromConnect(
      ConnectException(Code.failedPrecondition, '구간이 겹칩니다.'),
      emptyMessage: '실패',
    );
    final aborted = timelineExceptionFromConnect(
      ConnectException(Code.aborted, ''),
      emptyMessage: '실패',
    );

    expect(overlap.failure, JobTimelineFailure.failedPrecondition);
    expect(overlap.message, '구간이 겹칩니다.');
    expect(aborted.failure, JobTimelineFailure.aborted);
    expect(aborted.message, '실패');
  });

  test('overlap keeps the timeline already on screen', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    repository.failure = const JobTimelineException(
      '구간이 겹칩니다.',
      failure: JobTimelineFailure.failedPrecondition,
    );

    await viewModel.updateTimelineClip(
      clipId: 'clip-1',
      startNs: '1000000000',
      endNs: '2000000000',
    );

    expect(viewModel.timelineTracks.single.name, '영상');
    expect(viewModel.timelineHint, '구간이 겹칩니다.');
    expect(repository.getCount, 1);
    expect(repository.updateCount, 1);
    expect(repository.lastStartNs, '1000000000');
    expect(repository.lastEndNs, '2000000000');
  });

  test('unchanged timeline save skips UpdateTimeline', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    final emptyName = await viewModel.didSaveTimeline(
      name: '  ',
      description: '',
    );
    final message = await viewModel.didSaveTimeline(
      name: '작업',
      description: '',
    );

    expect(emptyName, '타임라인 이름을 입력하세요.');
    expect(message, isNull);
    expect(repository.updateTimelineCount, 0);
  });

  test('timeline save sends only the changed name and reloads', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    final message = await viewModel.didSaveTimeline(
      name: '수정',
      description: '',
    );

    expect(message, isNull);
    expect(repository.updateTimelineCount, 1);
    expect(repository.lastUpdatedTimelineName, '수정');
    expect(repository.lastUpdatedTimelineDescription, isNull);
    expect(viewModel.timelineName, '수정');
    expect(repository.getCount, 2);
  });

  test('timeline save keeps the server message when the write fails', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    repository.failure = const JobTimelineException(
      '저장 거절',
      failure: JobTimelineFailure.invalidArgument,
    );

    final message = await viewModel.didSaveTimeline(
      name: '수정',
      description: '',
    );

    expect(message, '저장 거절');
    expect(viewModel.timelineName, '작업');
    expect(repository.getCount, 1);
  });

  test('open register context keeps adding targets from other clips', () {
    final viewModel = _viewModel(
      _ScriptedTimelineRepository(_loadedTimeline()),
    );
    viewModel.preparePointCommentContext(clipId: '901', seconds: 1.0);
    expect(viewModel.isCommentTargetSelectMode, isTrue);

    viewModel.didTogglePendingPointTarget(clipId: '902', seconds: 2.0);
    viewModel.didTogglePendingRangeTarget(
      clipId: '903',
      startSeconds: 3.0,
      endSeconds: 4.0,
    );

    final targets = viewModel.takeScreenCommentTargets();
    expect(targets.map((target) => target.clipId), ['901', '902', '903']);
    expect(targets.last.startNs, 3000000000);
    expect(targets.last.endNs, 4000000000);

    viewModel.clearPendingCommentContext();
    expect(viewModel.isCommentTargetSelectMode, isFalse);
    expect(viewModel.takeScreenCommentTargets(), isEmpty);
  });

  test('pending targets give timeline previews until the register closes', () {
    final viewModel = _viewModel(
      _ScriptedTimelineRepository(_loadedTimeline()),
    );
    viewModel.preparePointCommentContext(clipId: '901', seconds: 1.5);
    viewModel.didTogglePendingRangeTarget(
      clipId: '902',
      startSeconds: 4.0,
      endSeconds: 2.0,
    );
    viewModel.didTogglePendingPointTarget(clipId: '', seconds: 6.0);

    final previews = viewModel.pendingCommentTargetPreviews;
    expect(previews.map((preview) => preview.clipId), ['901', '902', '']);
    expect(previews[0].startSeconds, 1.5);
    expect(previews[0].endSeconds, 1.5);
    expect(previews[1].startSeconds, 2.0);
    expect(previews[1].endSeconds, 4.0);
    expect(previews[2].startSeconds, 6.0);

    viewModel.clearPendingCommentContext();
    expect(viewModel.pendingCommentTargetPreviews, isEmpty);
  });

  test('timeline delete reloads and clears the selected clip', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didSelectSampleClip('clip-1');
    repository.nextTimeline = const JobTimeline(
      jobId: 'job-1',
      name: '',
      tracks: [],
    );

    final message = await viewModel.didDeleteTimeline();

    expect(message, isNull);
    expect(repository.deleteTimelineCount, 1);
    expect(repository.lastDeletedTimelineJobId, 'job-1');
    expect(repository.getCount, 2);
    expect(viewModel.selectedClipId, isEmpty);
    expect(viewModel.timelineTracks, isEmpty);
  });

  test('server clip resize sends only the changed endpoint', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    await viewModel.didCommitClipRange('clip-1', 1, 10);

    expect(repository.updateCount, 1);
    expect(repository.lastStartNs, '1000000000');
    expect(repository.lastEndNs, isNull);
    expect(repository.lastTrackId, isNull);
  });

  test('deleting a server clip refreshes from the server', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    repository.nextTimeline = const JobTimeline(
      jobId: 'job-1',
      name: '작업',
      tracks: [],
    );
    viewModel.didSelectSampleClip('clip-1');

    await viewModel.didTapDeleteSelection();

    expect(repository.deleteCount, 1);
    expect(viewModel.timelineTracks, isEmpty);
    expect(viewModel.selectedClipId, isEmpty);
  });

  test('track add sends only the typed name', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    await viewModel.didSubmitNewTimelineTrack('  ');
    expect(repository.createTrackCount, 0);
    expect(viewModel.timelineHint, '트랙 이름을 입력하세요.');

    await viewModel.didSubmitNewTimelineTrack('  자막  ');

    expect(repository.createTrackCount, 1);
    expect(repository.lastCreatedTrackName, '자막');
    expect(repository.lastCreatedTrackOrder, isNull);
    expect(repository.lastCreatedTrackIsVisible, isNull);
  });

  test('track edit without a selected server clip does nothing', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    await viewModel.didSubmitTimelineTrackName('카메라');
    await viewModel.didTapDeleteSelectedTimelineTrack();

    expect(repository.updateTrackCount, 0);
    expect(repository.deleteTrackCount, 0);
  });

  test('renaming uses the selected server track id and name only', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didSelectSampleClip('clip-1');

    await viewModel.didSubmitTimelineTrackName('영상');
    expect(repository.updateTrackCount, 0);

    await viewModel.didSubmitTimelineTrackName('카메라');

    expect(repository.updateTrackCount, 1);
    expect(repository.lastUpdatedTrackId, 'track-video');
    expect(repository.lastUpdatedTrackName, '카메라');
    expect(repository.lastUpdatedTrackOrder, isNull);
    expect(repository.lastUpdatedTrackIsVisible, isNull);
  });

  test('empty server track can be selected for rename and delete', () async {
    final repository = _ScriptedTimelineRepository(
      const JobTimeline(
        jobId: 'job-1',
        name: '작업',
        tracks: [
          TimelineTrack(
            trackId: 'track-empty',
            name: '빈 트랙',
            order: 1,
            isVisible: true,
            clips: [],
          ),
        ],
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSelectTimelineTrack('track-empty');
    expect(viewModel.selectedServerTrack?.trackId, 'track-empty');
    expect(viewModel.canEditSelectedServerTrack, isTrue);

    await viewModel.didSubmitTimelineTrackName('새 이름');
    expect(repository.updateTrackCount, 1);
    expect(repository.lastUpdatedTrackId, 'track-empty');
    expect(repository.lastUpdatedTrackName, '새 이름');

    await viewModel.didTapDeleteSelectedTimelineTrack();
    expect(repository.deleteTrackCount, 1);
    expect(repository.lastDeletedTrackId, 'track-empty');
    expect(viewModel.selectedServerTrack, isNull);
  });

  test('dropping an asset on a server track creates a clip', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(
      repository,
      workDetail: _VideoAttachmentRepository(),
    );
    await viewModel.openTimeline();

    await viewModel.didDropAsset(
      dragData: '${VideoMultimodalViewModel.ASSET_DRAG_PREFIX}asset-9',
      trackId: 'track-video',
      startSeconds: 1.5,
    );

    final startNs = nanosecondsFromSeconds(1.5);
    final endNs = nanosecondsFromSeconds(
      1.5 + VideoMultimodalViewModel.DEFAULT_TIMELESS_CLIP_SECONDS,
    );
    expect(repository.createClipCount, 1);
    expect(repository.lastCreatedClipTrackId, 'track-video');
    expect(repository.lastCreatedClipKind, TimelineClipKind.video);
    expect(repository.lastCreatedClipStartNs, startNs);
    expect(repository.lastCreatedClipEndNs, endNs);
    expect(isOpenNanosecondInterval(startNs, endNs), isTrue);
    expect(repository.lastCreatedClipAssetId, 'asset-9');
    expect(repository.lastCreatedClipLabelValueId, isEmpty);
    expect(repository.lastCreatedClipDescription, isEmpty);
    expect(repository.lastCreatedSourceStartNs, isEmpty);
    expect(repository.lastCreatedSourceEndNs, isEmpty);
    final notice = viewModel.takeCreatedClipNotice();
    expect(notice?.kindLabel, '영상');
    expect(notice?.body, 'take.mp4');
    expect(viewModel.takeCreatedClipNotice(), isNull);
  });

  test('a timeseries asset creates a timeseries clip', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(
      repository,
      workDetail: const _VideoAttachmentRepository(
        fileType: WorkAttachmentType.text,
        fileName: 'signals_30fps.csv',
        clipKind: TimelineClipKind.timeseries,
      ),
    );
    await viewModel.openTimeline();

    await viewModel.didDropAsset(
      dragData: '${VideoMultimodalViewModel.ASSET_DRAG_PREFIX}asset-9',
      trackId: 'track-video',
      startSeconds: 1.5,
    );

    expect(repository.createClipCount, 1);
    expect(repository.lastCreatedClipKind, TimelineClipKind.timeseries);
    expect(repository.lastCreatedClipAssetId, 'asset-9');
  });

  test('dropping an asset with a duration places the whole file', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(
      repository,
      workDetail: const _VideoAttachmentRepository(durationNs: '2000000000'),
    );
    await viewModel.openTimeline();

    await viewModel.didDropAsset(
      dragData: '${VideoMultimodalViewModel.ASSET_DRAG_PREFIX}asset-9',
      trackId: 'track-video',
      startSeconds: 1.5,
    );

    final startNs = nanosecondsFromSeconds(1.5);
    expect(repository.createClipCount, 1);
    expect(repository.lastCreatedClipStartNs, startNs);
    expect(
      repository.lastCreatedClipEndNs,
      addNanoseconds(startNs, '2000000000'),
    );
    expect(repository.lastCreatedSourceStartNs, '0');
    expect(repository.lastCreatedSourceEndNs, '2000000000');
  });

  test('drops off a server track do not create a clip', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(
      repository,
      workDetail: _VideoAttachmentRepository(),
    );
    await viewModel.openTimeline();
    const dragData = '${VideoMultimodalViewModel.ASSET_DRAG_PREFIX}asset-9';

    await viewModel.didDropAsset(
      dragData: dragData,
      trackId: 'saved_attachment',
      startSeconds: 2,
    );
    await viewModel.didDropAsset(
      dragData: dragData,
      trackId: 'audio_manual',
      startSeconds: 2,
    );
    await viewModel.didDropAsset(
      dragData: dragData,
      trackId: 'relation',
      startSeconds: 2,
    );
    await viewModel.didDropAsset(
      dragData: 'file:take.mp4',
      trackId: 'track-video',
      startSeconds: 1.5,
    );
    await viewModel.didDropAsset(
      dragData: dragData,
      trackId: 'track-video',
      startSeconds: -1,
    );

    expect(repository.createClipCount, 0);
    expect(viewModel.timelineHint, '구간이 너무 짧습니다.');
    expect(viewModel.takeCreatedClipNotice(), isNull);
  });

  testWidgets('server clip delete asks before the request', (tester) async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await tester.runAsync(() => viewModel.openTimeline());
    viewModel.didSelectSampleClip('clip-1');
    repository.nextTimeline = const JobTimeline(
      jobId: 'job-1',
      name: '작업',
      tracks: [],
    );
    await tester.pumpWidget(_board(viewModel));

    await tester.tap(find.text('클립 삭제'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('이 클립을 삭제할까요?'), findsOneWidget);
    expect(repository.deleteCount, 0);
    expect(viewModel.selectedClipId, 'clip-1');

    await tester.tap(find.text('취소'));
    await tester.pump();
    expect(repository.deleteCount, 0);
    expect(viewModel.selectedClipId, 'clip-1');

    await tester.tap(find.text('클립 삭제'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('확인'));
    await tester.pump();

    expect(repository.deleteCount, 1);
    expect(repository.lastDeletedClipId, 'clip-1');
    expect(viewModel.selectedClipId, isEmpty);
  });

  testWidgets('track buttons call the open track actions', (tester) async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await tester.runAsync(() => viewModel.openTimeline());
    await tester.pumpWidget(_board(viewModel));

    await tester.enterText(
      find.byKey(const Key('new-timeline-track-name')),
      '자막',
    );
    await tester.tap(find.text('트랙 추가'));
    await tester.pump();

    expect(repository.createTrackCount, 1);
    expect(repository.lastCreatedTrackName, '자막');
    expect(repository.lastCreatedTrackOrder, isNull);
    expect(repository.lastCreatedTrackIsVisible, isNull);

    await tester.pump();
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, '트랙 수정'))
          .onPressed,
      isNull,
    );
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, '트랙 삭제'))
          .onPressed,
      isNull,
    );

    viewModel.didSelectSampleClip('clip-1');
    await tester.pump();
    await tester.enterText(
      find.byKey(const Key('selected-timeline-track-name')),
      '카메라',
    );
    await tester.tap(find.text('트랙 수정'));
    await tester.pump();
    expect(repository.lastUpdatedTrackId, 'track-video');
    expect(repository.lastUpdatedTrackName, '카메라');

    await tester.tap(find.text('트랙 삭제'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('이 트랙의 클립도 함께 지워집니다.'), findsOneWidget);
    await tester.tap(find.text('지우기'));
    await tester.pump();
    expect(repository.deleteTrackCount, 1);
    expect(repository.lastDeletedTrackId, 'track-video');
  });

  test('two server clips create a relation comment', () async {
    final repository = _ScriptedTimelineRepository(_twoClipTimeline());
    final comments = _RelationCommentUpload();
    final viewModel = _viewModel(repository, commentUpload: comments);
    await viewModel.openTimeline();
    viewModel.didTapToggleRelationMode();
    await viewModel.didTapClipForRelation('clip-1');

    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(comments.createCount, 0);
    expect(viewModel.relationPrompt, 'Relation 모드 — 두 번째 클립을 클릭하세요');

    await viewModel.didTapClipForRelation('clip-2');

    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(comments.createCount, 1);
    expect(comments.lastBody, 'clip.mp4 ↔ take-b.mp4');
    expect(comments.lastTargets.length, 3);
    expect(comments.lastTargets.last.kind, ScreenCommentTargetKind.job);
    expect(viewModel.isRelationMode, isFalse);
    expect(viewModel.takeCreatedClipNotice(), isNull);
    expect(viewModel.noticeText, '관계 코멘트를 등록했습니다.');
  });

  test('relation comments do not create relation tracks', () async {
    final repository = _ScriptedTimelineRepository(
      _twoClipTimeline(
        extraTracks: const [
          TimelineTrack(
            trackId: 'track-later',
            name: '관계',
            order: 4,
            clips: [],
          ),
        ],
      ),
    );
    final comments = _RelationCommentUpload();
    final viewModel = _viewModel(repository, commentUpload: comments);
    await viewModel.openTimeline();
    viewModel.didTapToggleRelationMode();
    await viewModel.didTapClipForRelation('clip-2');
    await viewModel.didTapClipForRelation('clip-1');

    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(comments.createCount, 1);
    expect(
      comments.lastTargets.map((target) => target.clipId).toList(),
      containsAll(['clip-2', 'clip-1']),
    );
  });

  test('the same clip twice does not write a relation', () async {
    final repository = _ScriptedTimelineRepository(_twoClipTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didTapToggleRelationMode();
    await viewModel.didTapClipForRelation('clip-1');
    await viewModel.didTapClipForRelation('clip-1');

    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(viewModel.isRelationMode, isTrue);
    expect(viewModel.relationPrompt, 'Relation 모드 — 두 번째 클립을 클릭하세요');
    expect(viewModel.takeCreatedClipNotice(), isNull);
  });

  test('a closed relation interval does not write', () async {
    final repository = _ScriptedTimelineRepository(
      _twoClipTimeline(
        startNs: '5',
        endNs: '5',
        secondStartNs: '5',
        secondEndNs: '5',
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didTapToggleRelationMode();
    await viewModel.didTapClipForRelation('clip-1');
    await viewModel.didTapClipForRelation('clip-2');

    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(viewModel.timelineHint, '구간이 너무 짧습니다.');
    expect(viewModel.isRelationMode, isTrue);
    expect(viewModel.takeCreatedClipNotice(), isNull);
  });

  test('a clip outside the timeline does not write a relation', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didTapToggleRelationMode();

    expect(await viewModel.didTapClipForRelation('missing'), isFalse);
    expect(repository.createTrackCount, 0);
    expect(repository.createClipCount, 0);
    expect(viewModel.relationPrompt, 'Relation 모드 — 첫 번째 클립을 클릭하세요');
  });

  test('clip selection outside relation mode does not write', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    expect(await viewModel.didTapClipForRelation('clip-1'), isFalse);
    expect(repository.createClipCount, 0);
    viewModel.didSelectSampleClip('clip-1');
    expect(viewModel.selectedClipId, 'clip-1');
    expect(viewModel.isRelationMode, isFalse);
  });

  testWidgets('relation banner cancels without a write', (tester) async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(repository);
    await tester.runAsync(() => viewModel.openTimeline());
    await tester.pumpWidget(_board(viewModel));

    await tester.tap(find.text('클립 관계'));
    await tester.pump();
    expect(find.text('Relation 모드 — 첫 번째 클립을 클릭하세요'), findsOneWidget);
    expect(repository.createTrackCount, 0);

    await tester.tap(find.text('취소'));
    await tester.pump();
    expect(find.text('Relation 모드 — 첫 번째 클립을 클릭하세요'), findsNothing);
    expect(viewModel.isRelationMode, isFalse);
    expect(repository.createClipCount, 0);
  });

  testWidgets('created relations show a notice instead of a clip dialog', (
    tester,
  ) async {
    final repository = _ScriptedTimelineRepository(_twoClipTimeline());
    final comments = _RelationCommentUpload();
    final viewModel = _viewModel(repository, commentUpload: comments);
    await tester.runAsync(() => viewModel.openTimeline());
    await tester.pumpWidget(_board(viewModel));

    await tester.tap(find.text('클립 관계'));
    await tester.pump();
    await tester.tap(find.text('clip.mp4'), warnIfMissed: false);
    await tester.pump();
    expect(viewModel.noticeText, isEmpty);

    await tester.tap(find.text('take-b.mp4'), warnIfMissed: false);
    await tester.pump();
    await tester.pump();

    expect(comments.createCount, 1);
    expect(find.text('클립 생성'), findsNothing);
    expect(viewModel.noticeText, '관계 코멘트를 등록했습니다.');
    expect(repository.createClipCount, 0);
  });

  testWidgets('a created video clip shows a kind dialog', (tester) async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    final viewModel = _viewModel(
      repository,
      workDetail: _VideoAttachmentRepository(),
    );
    await tester.runAsync(() => viewModel.openTimeline());
    await tester.pumpWidget(_board(viewModel));

    final target = tester.widget<DragTarget<String>>(
      find.byType(DragTarget<String>),
    );
    target.onAcceptWithDetails!(
      DragTargetDetails<String>(
        data: '${VideoMultimodalViewModel.ASSET_DRAG_PREFIX}asset-9',
        offset: Offset.zero,
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('클립 생성'), findsOneWidget);
    expect(find.text('영상 클립을 만들었습니다'), findsOneWidget);
    expect(find.text('take.mp4'), findsOneWidget);
    await tester.tap(find.text('확인'));
    await tester.pump();
    expect(find.text('영상 클립을 만들었습니다'), findsNothing);
    expect(repository.createClipCount, 1);
    expect(repository.lastCreatedClipKind, TimelineClipKind.video);
  });

  testWidgets('row list scrolls under a fixed track labels header', (
    tester,
  ) async {
    final repository = _ScriptedTimelineRepository(_manyTrackTimeline());
    final viewModel = _viewModel(repository);
    await tester.runAsync(() => viewModel.openTimeline());
    await tester.binding.setSurfaceSize(const Size(800, 600));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_board(viewModel));
    await tester.pump();

    expect(find.text('트랙 (24)'), findsOneWidget);
    final tagsBottom = tester.getRect(find.text('트랙 (24)')).bottom;
    final before = tester.getRect(find.text('트랙 0'));
    expect(before.top, greaterThan(tagsBottom));

    await tester.drag(
      find.byKey(const Key('timeline-track-labels')),
      const Offset(0, -420),
    );
    await tester.pump();

    expect(find.text('트랙 (24)'), findsOneWidget);
    final firstRow = tester.getRect(find.text('트랙 0'));
    expect(firstRow.bottom, lessThanOrEqualTo(tagsBottom));
    final trackClip = tester.getRect(find.text('file-0.mp4'));
    expect((firstRow.top - trackClip.top).abs(), lessThan(16));
  });

  testWidgets(
    'ruler seeks at 600 pixels per minute before and after scrolling',
    (tester) async {
      final viewModel = _viewModel(
        _ScriptedTimelineRepository(
          _timelineWithClip(
            clipId: '1',
            playbackUrl: 'https://example.test/video.mp4',
            endNs: '2700000000000',
          ),
        ),
      );
      await tester.runAsync(() => viewModel.openTimeline());
      await tester.pumpWidget(_board(viewModel));
      final ruler = find.byWidgetPredicate(
        (widget) =>
            widget is CustomPaint && widget.painter is TimelineRulerPainter,
      );
      expect(viewModel.pixelsPerSecond * 60, 600);
      expect(viewModel.pixelsPerSecond * 300, 3000);
      expect(viewModel.pixelsPerSecond * 400, 4000);
      await tester.tapAt(tester.getTopLeft(ruler) + const Offset(400, 5));
      await tester.pump();
      expect(viewModel.playheadSeconds, closeTo(40, 0.001));

      final scroll = tester.widget<SingleChildScrollView>(
        find
            .ancestor(of: ruler, matching: find.byType(SingleChildScrollView))
            .first,
      );
      scroll.controller!.jumpTo(600);
      await tester.pump();
      await tester.tapAt(tester.getTopLeft(ruler) + const Offset(1000, 5));
      await tester.pump();
      expect(viewModel.playheadSeconds, closeTo(100, 0.001));

      final drag = await tester.startGesture(
        tester.getTopLeft(ruler) + const Offset(800, 5),
      );
      await tester.pump();
      expect(viewModel.playheadSeconds, closeTo(80, 0.001));
      await drag.moveBy(const Offset(150, 0));
      await tester.pump();
      expect(viewModel.playheadSeconds, closeTo(95, 0.001));
      await drag.moveBy(const Offset(-250, 0));
      await tester.pump();
      expect(viewModel.playheadSeconds, closeTo(70, 0.001));
      await drag.up();
      await tester.pump();
    },
  );

  test(
    'selecting a clip reads GetClip and keeps the latest response',
    () async {
      final repository = _ScriptedTimelineRepository(_pairTimeline());
      repository.holdClipDetail = true;
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('clip-a');
      expect(repository.getClipIds, ['clip-a']);
      viewModel.didSelectSampleClip('clip-b');
      // 첫 GetClip이 끝날 때까지 두 번째는 pending만 둔다.
      expect(repository.getClipIds, ['clip-a']);

      repository.clipGates[0].complete(
        const ClipDetail(
          clipId: 'clip-a',
          fields: [ClipField(label: 'clipId', value: 'clip-a')],
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(repository.getClipIds, ['clip-a', 'clip-b']);
      expect(viewModel.selectedClipId, 'clip-b');

      repository.clipGates[1].complete(
        const ClipDetail(
          clipId: 'clip-b',
          hasAsset: true,
          fields: [
            ClipField(label: 'clipId', value: 'clip-b'),
            ClipField(label: 'provenance.targetId', value: '클립 9247'),
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(viewModel.selectedClipId, 'clip-b');
      expect(
        viewModel.clipDetailFields
            .firstWhere((field) => field.label == 'provenance.targetId')
            .value,
        '클립 9247',
      );
      expect(
        viewModel.clipDetailFields.any((field) => field.value == 'clip-a'),
        isFalse,
      );
    },
  );

  test('a missing clip keeps the selected timeline clip', () async {
    final repository = _ScriptedTimelineRepository(_loadedTimeline());
    repository.clipFailure = const JobTimelineException(
      '클립을 찾지 못했습니다.',
      failure: JobTimelineFailure.notFound,
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSelectSampleClip('clip-1');
    await Future<void>.delayed(Duration.zero);

    expect(repository.getClipIds, ['clip-1']);
    expect(viewModel.selectedClipId, 'clip-1');
    expect(viewModel.clipDetailMessage, '클립을 찾지 못했습니다.');
    expect(viewModel.selectedClip?.clipId, 'clip-1');
  });

  test(
    'a video GetClip plays from timelineStartNs until timelineEndNs',
    () async {
      const mediaUrl = 'http://media.example/9764.mp4';
      final repository = _ScriptedTimelineRepository(
        _timelineWithClip(
          clipId: '9764',
          playbackUrl: mediaUrl,
          endNs: '390083999999',
        ),
      );
      repository.nextClipDetail = const ClipDetail(
        clipId: '9764',
        fields: [],
        isVideo: true,
        timelineStartNs: '0',
        timelineEndNs: '390083999999',
      );
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('9764');
      await Future<void>.delayed(Duration.zero);

      expect(repository.getClipIds, ['9764']);
      expect(viewModel.playheadSeconds, closeTo(0, 0.0001));
      expect(viewModel.wantsPlayback, isTrue);
      expect(viewModel.activeVideoBar?.mediaUrl, mediaUrl);
      expect(viewModel.activeVideoBar?.startSeconds, closeTo(0, 0.0001));
      expect(viewModel.activeVideoBar?.endSeconds, closeTo(390.084, 0.001));

      // 파일 시계는 T를 덮어쓰지 않는다(가이드 §6). 클립 끝에서도 재생 의도는 유지.
      final held = viewModel.playheadSeconds;
      viewModel.didReceiveVideoClock(
        mediaUrl: mediaUrl,
        localSeconds: 392,
        isPlaying: false,
      );
      expect(viewModel.playheadSeconds, closeTo(held, 0.05));
      expect(viewModel.wantsPlayback, isTrue);

      viewModel.didReceiveVideoClock(
        mediaUrl: mediaUrl,
        localSeconds: 390.084,
        isPlaying: true,
      );
      expect(viewModel.wantsPlayback, isTrue);
      expect(viewModel.activeVideoBar?.attachmentId, '9764');
    },
  );

  test('a timeline seek keeps the playing video on that time', () async {
    const mediaUrl = 'http://media.example/9764.mp4';
    final repository = _ScriptedTimelineRepository(
      _timelineWithClip(
        clipId: '9764',
        playbackUrl: mediaUrl,
        endNs: '390083999999',
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didTapTogglePlayback();
    viewModel.didSeekToSeconds(10);

    final bar = viewModel.activeVideoBar;
    expect(viewModel.playheadSeconds, closeTo(10, 0.0001));
    expect(viewModel.wantsPlayback, isTrue);
    expect(bar?.startSeconds, closeTo(0, 0.0001));
    expect(
      ((viewModel.playheadSeconds - bar!.startSeconds) * 1000).round(),
      10000,
    );

    // 파일 시계로 T를 밀지 않는다. 드리프트만 seekToken으로 맞춘다.
    final before = viewModel.seekToken;
    viewModel.didReceiveVideoClock(
      mediaUrl: mediaUrl,
      localSeconds: 0,
      isPlaying: true,
    );
    expect(viewModel.playheadSeconds, closeTo(10, 0.05));
    expect(viewModel.seekToken, greaterThan(before));

    final aligned = viewModel.seekToken;
    viewModel.didReceiveVideoClock(
      mediaUrl: mediaUrl,
      localSeconds: 10,
      isPlaying: true,
    );
    expect(viewModel.playheadSeconds, closeTo(10, 0.05));
    expect(viewModel.seekToken, aligned);
  });

  test('a paused timeline seek stays paused', () async {
    final repository = _ScriptedTimelineRepository(
      _timelineWithClip(
        clipId: '9764',
        playbackUrl: 'http://media.example/9764.mp4',
        endNs: '390083999999',
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSeekToSeconds(10);

    expect(viewModel.playheadSeconds, closeTo(10, 0.0001));
    expect(viewModel.wantsPlayback, isFalse);
    expect(viewModel.activeVideoBar?.mediaUrl, 'http://media.example/9764.mp4');
  });

  test('a seek outside every video moves only the playhead', () async {
    const mediaUrl = 'http://media.example/9764.mp4';
    final repository = _ScriptedTimelineRepository(
      _timelineWithClip(
        clipId: '9764',
        playbackUrl: mediaUrl,
        endNs: '390083999999',
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didTapTogglePlayback();

    viewModel.didSeekToSeconds(390.084);

    expect(viewModel.playheadSeconds, closeTo(390.084, 0.001));
    expect(viewModel.activeVideoBar, isNull);
    // 갭에서도 재생 의도 유지(가이드 §6: 빈 화면 + 시계 계속).
    expect(viewModel.wantsPlayback, isTrue);

    viewModel.didReceiveVideoClock(
      mediaUrl: mediaUrl,
      localSeconds: 0,
      isPlaying: true,
    );
    expect(viewModel.playheadSeconds, closeTo(390.084, 0.05));
  });

  test('a seek on a later clip uses that clip timeline start', () async {
    const mediaUrl = 'http://media.example/later.mp4';
    final repository = _ScriptedTimelineRepository(
      _timelineWithClip(
        clipId: 'later',
        playbackUrl: mediaUrl,
        startNs: '100000000000',
        endNs: '130000000000',
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didSeekToSeconds(110);
    viewModel.didTapTogglePlayback();
    viewModel.didSeekToSeconds(120);

    final bar = viewModel.activeVideoBar;
    expect(viewModel.playheadSeconds, closeTo(120, 0.0001));
    expect(viewModel.wantsPlayback, isTrue);
    expect(bar?.startSeconds, closeTo(100, 0.0001));
    expect(
      ((viewModel.playheadSeconds - bar!.startSeconds) * 1000).round(),
      20000,
    );

    viewModel.didReceiveVideoClock(
      mediaUrl: mediaUrl,
      localSeconds: 10,
      isPlaying: true,
    );
    expect(viewModel.playheadSeconds, closeTo(120, 0.0001));
  });

  test('preview uses the selected track and the file start time', () async {
    const depthUrl = 'http://media.example/depth.mp4';
    const actionUrl = 'http://media.example/action.mp4';
    final repository = _ScriptedTimelineRepository(
      JobTimeline(
        jobId: 'job-1',
        name: '작업',
        tracks: [
          TimelineTrack(
            trackId: 'depth',
            name: '깊이',
            order: 1,
            clips: [
              TimelineClip(
                clipId: '101',
                trackId: 'depth',
                kind: TimelineClipKind.video,
                startNs: '0',
                endNs: '40000000000',
                assetId: '1',
                fileName: 'depth.mp4',
                playbackUrl: depthUrl,
                description: '',
                showsToolBadge: false,
                sourceStartNs: '0',
                sourceEndNs: '40000000000',
                assetDurationNs: '40000000000',
                assetStartTimeNs: '428559000000',
              ),
            ],
          ),
          TimelineTrack(
            trackId: 'action',
            name: '액션',
            order: 2,
            clips: [
              TimelineClip(
                clipId: '103',
                trackId: 'action',
                kind: TimelineClipKind.video,
                startNs: '25000000000',
                endNs: '35000000000',
                assetId: '3',
                fileName: 'action.mp4',
                playbackUrl: actionUrl,
                description: '',
                showsToolBadge: false,
                sourceStartNs: '0',
                sourceEndNs: '15000000000',
                assetDurationNs: '15000000000',
              ),
              TimelineClip(
                clipId: '104',
                trackId: 'action',
                kind: TimelineClipKind.video,
                startNs: '40000000000',
                endNs: '55000000000',
                assetId: '4',
                fileName: 'later.mp4',
                playbackUrl: 'http://media.example/later.mp4',
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
        ],
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();
    viewModel.didSeekToSeconds(28);

    expect(viewModel.activeVideoBar?.mediaUrl, depthUrl);
    expect(viewModel.fileSeekMilliseconds(viewModel.activeVideoBar!), 456559);
    expect(
      viewModel.playbackRateFor(viewModel.activeVideoBar!),
      closeTo(1, 0.0001),
    );

    viewModel.didSelectSampleClip('103');
    await Future<void>.delayed(Duration.zero);
    viewModel.didSeekToSeconds(28);

    expect(viewModel.activeVideoBar?.mediaUrl, actionUrl);
    expect(viewModel.fileSeekMilliseconds(viewModel.activeVideoBar!), 4500);
    expect(
      viewModel.playbackRateFor(viewModel.activeVideoBar!),
      closeTo(1.5, 0.0001),
    );

    viewModel.didSelectSampleClip('101');
    await Future<void>.delayed(Duration.zero);
    viewModel.didSeekToSeconds(50);

    expect(viewModel.activeVideoBar, isNull);
  });

  test('an unselected playhead uses the first covering video track', () async {
    const laterUrl = 'http://media.example/later.mp4';
    const smallUrl = 'http://media.example/small.mp4';
    const largeUrl = 'http://media.example/large.mp4';
    final repository = _ScriptedTimelineRepository(
      JobTimeline(
        jobId: 'job-1',
        name: '작업',
        tracks: [
          TimelineTrack(
            trackId: 'tag',
            name: '자막',
            order: 1,
            clips: [
              TimelineClip(
                clipId: 'tag-1',
                trackId: 'tag',
                kind: TimelineClipKind.subtitle,
                startNs: '0',
                endNs: '100000000000',
                assetId: '',
                fileName: '',
                playbackUrl: '',
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
          TimelineTrack(
            trackId: 'later',
            name: '나중',
            order: 2,
            clips: [
              TimelineClip(
                clipId: '102',
                trackId: 'later',
                kind: TimelineClipKind.video,
                startNs: '20000000000',
                endNs: '40000000000',
                assetId: '2',
                fileName: 'later.mp4',
                playbackUrl: laterUrl,
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
          TimelineTrack(
            trackId: 'action',
            name: '액션',
            order: 3,
            clips: [
              TimelineClip(
                clipId: '103',
                trackId: 'action',
                kind: TimelineClipKind.video,
                startNs: '0',
                endNs: '30000000000',
                assetId: '3',
                fileName: 'small.mp4',
                playbackUrl: smallUrl,
                description: '',
                showsToolBadge: false,
              ),
              TimelineClip(
                clipId: '110',
                trackId: 'action',
                kind: TimelineClipKind.video,
                startNs: '5000000000',
                endNs: '15000000000',
                assetId: '4',
                fileName: 'large.mp4',
                playbackUrl: largeUrl,
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
        ],
      ),
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSeekToSeconds(10);
    expect(viewModel.playheadSeconds, closeTo(10, 0.0001));
    expect(viewModel.selectedClipId, isEmpty);
    expect(viewModel.activeVideoBar?.mediaUrl, largeUrl);

    viewModel.didSeekToSeconds(25);
    expect(viewModel.activeVideoBar?.mediaUrl, laterUrl);

    viewModel.didSeekToSeconds(50);
    expect(viewModel.playheadSeconds, closeTo(50, 0.0001));
    expect(viewModel.activeVideoBar, isNull);

    viewModel.didSelectSampleClip('tag-1');
    await Future<void>.delayed(Duration.zero);
    viewModel.didSeekToSeconds(10);
    expect(viewModel.activeVideoBar, isNull);
  });

  test(
    'a pose GetClip keeps pose selected and plays its target video',
    () async {
      const poseUrl = 'http://media.example/pose.json';
      const videoUrl = 'http://media.example/video.mp4';
      final repository = _ScriptedTimelineRepository(
        _poseTimeline('http://media.example/stale-timeline-video.mp4'),
      );
      repository.clipDetailsById['pose-1'] = const ClipDetail(
        clipId: 'pose-1',
        fields: [ClipField(label: 'kind', value: 'POSE')],
        hasAsset: true,
        isPose: true,
        timelineStartNs: '10000000000',
        timelineEndNs: '20000000000',
        sourceStartNs: '2000000000',
        sourceEndNs: '8000000000',
        assetId: '30',
        assetContentUrl: poseUrl,
        targetKind: ClipTargetKind.clip,
        targetId: 'video-1',
        hasTargetClip: true,
        targetClipId: 'video-1',
        targetClipKind: 'VIDEO',
        targetTimelineStartNs: '5000000000',
        targetTimelineEndNs: '30000000000',
        hasTargetAsset: true,
        targetAssetId: '20',
        targetAssetFileName: 'target.mp4',
        targetAssetContentUrl: videoUrl,
      );
      repository.contentByUrl[poseUrl] = _poseBody(time: 3);
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('pose-1');
      await Future<void>.delayed(Duration.zero);

      expect(viewModel.selectedClipId, 'pose-1');
      expect(viewModel.selectedClip?.clipId, 'pose-1');
      expect(viewModel.activeVideoBar?.attachmentId, 'video-1');
      expect(viewModel.activeVideoBar?.mediaUrl, videoUrl);
      expect(viewModel.wantsPlayback, isTrue);
      expect(viewModel.playheadSeconds, 10);
      expect(repository.readUrls, [poseUrl]);
      expect(viewModel.activeVideoOverlayFrames, hasLength(1));
      expect(
        viewModel.activeVideoOverlayFrames.single.start,
        const Duration(seconds: 6),
      );
    },
  );

  test(
    'a pose without target clip does not select an arbitrary video',
    () async {
      final repository = _ScriptedTimelineRepository(
        _poseTimeline('http://media.example/video.mp4'),
      );
      repository.clipDetailsById['pose-1'] = const ClipDetail(
        clipId: 'pose-1',
        fields: [ClipField(label: 'kind', value: 'POSE')],
        hasAsset: true,
        isPose: true,
        timelineStartNs: '10000000000',
        timelineEndNs: '20000000000',
        assetId: '30',
        assetContentUrl: 'http://media.example/pose.json',
        hasTargetAsset: true,
        targetAssetId: '20',
        targetAssetContentUrl: 'http://media.example/video.mp4',
      );
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('pose-1');
      await Future<void>.delayed(Duration.zero);

      expect(viewModel.selectedClipId, 'pose-1');
      expect(viewModel.activeVideoBar, isNull);
      expect(viewModel.clipDetailMessage, contains('대상 영상 클립'));
    },
  );

  test(
    'a pose with an asset target does not treat it as a video clip',
    () async {
      final repository = _ScriptedTimelineRepository(
        _poseTimeline('http://media.example/video.mp4'),
      );
      repository.clipDetailsById['pose-1'] = const ClipDetail(
        clipId: 'pose-1',
        fields: [ClipField(label: 'kind', value: 'POSE')],
        hasAsset: true,
        isPose: true,
        timelineStartNs: '10000000000',
        timelineEndNs: '20000000000',
        assetId: '30',
        assetContentUrl: 'http://media.example/pose.json',
        hasTargetAsset: true,
        targetAssetId: '20',
        targetAssetContentUrl: 'http://media.example/video.mp4',
      );
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('pose-1');
      await Future<void>.delayed(Duration.zero);

      expect(repository.getClipIds, ['pose-1']);
      expect(viewModel.activeVideoBar, isNull);
      expect(viewModel.clipDetailMessage, contains('대상 영상 클립'));
    },
  );

  test('a pose without target asset does not start video playback', () async {
    final repository = _ScriptedTimelineRepository(
      _poseTimeline('http://media.example/video.mp4'),
    );
    repository.clipDetailsById['pose-1'] = const ClipDetail(
      clipId: 'pose-1',
      fields: [],
      hasAsset: true,
      isPose: true,
      timelineStartNs: '10000000000',
      timelineEndNs: '20000000000',
      assetId: '30',
      assetContentUrl: 'http://media.example/pose.json',
      hasTargetClip: true,
      targetClipId: 'video-1',
      targetClipKind: 'VIDEO',
      targetTimelineStartNs: '5000000000',
      targetTimelineEndNs: '30000000000',
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSelectSampleClip('pose-1');
    await Future<void>.delayed(Duration.zero);

    expect(viewModel.activeVideoBar, isNull);
    expect(viewModel.clipDetailMessage, contains('대상 영상 파일'));
  });

  test('a pose uses the target returned by its own GetClip', () async {
    const poseUrl = 'http://media.example/pose.json';
    const videoUrl = 'http://media.example/target.mp4';
    final poseTimeline = _poseTimeline(videoUrl);
    final repository = _ScriptedTimelineRepository(
      JobTimeline(
        jobId: poseTimeline.jobId,
        name: poseTimeline.name,
        tracks: [poseTimeline.tracks.last],
      ),
    );
    repository.clipDetailsById['pose-1'] = const ClipDetail(
      clipId: 'pose-1',
      fields: [],
      hasAsset: true,
      isPose: true,
      timelineStartNs: '10000000000',
      timelineEndNs: '20000000000',
      assetId: '30',
      assetContentUrl: poseUrl,
      targetKind: ClipTargetKind.clip,
      targetId: 'video-1',
      hasTargetClip: true,
      targetClipId: 'video-1',
      targetClipKind: 'VIDEO',
      targetTimelineStartNs: '5000000000',
      targetTimelineEndNs: '30000000000',
      hasTargetAsset: true,
      targetAssetId: '20',
      targetAssetFileName: 'target.mp4',
      targetAssetContentUrl: videoUrl,
    );
    repository.contentByUrl[poseUrl] = _poseBody(time: 1);
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSelectSampleClip('pose-1');
    await Future<void>.delayed(Duration.zero);

    expect(repository.getClipIds, ['pose-1']);
    expect(viewModel.selectedClipId, 'pose-1');
    expect(viewModel.activeVideoBar?.mediaUrl, videoUrl);
  });

  test(
    'a pose outside its target timeline aligns to the video start',
    () async {
      const poseUrl = 'http://media.example/pose.json';
      const videoUrl = 'http://media.example/video.mp4';
      final repository = _ScriptedTimelineRepository(_poseTimeline(videoUrl));
      repository.clipDetailsById['pose-1'] = const ClipDetail(
        clipId: 'pose-1',
        fields: [],
        hasAsset: true,
        isPose: true,
        timelineStartNs: '40000000000',
        timelineEndNs: '50000000000',
        assetId: '30',
        assetContentUrl: poseUrl,
        targetKind: ClipTargetKind.clip,
        targetId: 'video-1',
        hasTargetClip: true,
        targetClipId: 'video-1',
        targetClipKind: 'VIDEO',
        targetTimelineStartNs: '5000000000',
        targetTimelineEndNs: '30000000000',
        hasTargetAsset: true,
        targetAssetId: '20',
        targetAssetFileName: 'video.mp4',
        targetAssetContentUrl: videoUrl,
      );
      repository.contentByUrl[poseUrl] = _poseBody(time: 1);
      final viewModel = _viewModel(repository);
      await viewModel.openTimeline();

      viewModel.didSelectSampleClip('pose-1');
      await Future<void>.delayed(Duration.zero);

      expect(viewModel.activeVideoBar?.attachmentId, 'video-1');
      expect(viewModel.playheadSeconds, 5);
      expect(viewModel.activeVideoOverlayFrames, hasLength(1));
      expect(
        viewModel.activeVideoOverlayFrames.single.start,
        const Duration(seconds: 1),
      );
    },
  );

  test('a late pose body cannot overwrite a newer clip selection', () async {
    const poseUrl = 'http://media.example/pose.json';
    const videoUrl = 'http://media.example/video.mp4';
    final repository = _ScriptedTimelineRepository(_poseTimeline(videoUrl));
    repository.clipDetailsById['pose-1'] = const ClipDetail(
      clipId: 'pose-1',
      fields: [],
      hasAsset: true,
      isPose: true,
      timelineStartNs: '10000000000',
      timelineEndNs: '20000000000',
      assetId: '30',
      assetContentUrl: poseUrl,
      targetKind: ClipTargetKind.clip,
      targetId: 'video-1',
      hasTargetClip: true,
      targetClipId: 'video-1',
      targetClipKind: 'VIDEO',
      targetTimelineStartNs: '5000000000',
      targetTimelineEndNs: '30000000000',
      hasTargetAsset: true,
      targetAssetId: '20',
      targetAssetFileName: 'video.mp4',
      targetAssetContentUrl: videoUrl,
    );
    final poseBody = Completer<String>();
    repository.contentGatesByUrl[poseUrl] = poseBody;
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    viewModel.didSelectSampleClip('pose-1');
    await Future<void>.delayed(Duration.zero);
    viewModel.didSelectSampleClip('video-1');
    poseBody.complete(_poseBody(time: 1));
    await Future<void>.delayed(Duration.zero);

    expect(viewModel.selectedClipId, 'video-1');
    expect(viewModel.activeVideoBar?.attachmentId, 'video-1');
    expect(viewModel.activeVideoOverlayFrames, isEmpty);
  });

  test('an overlapping pose is not drawn on another video', () async {
    const poseUrl = 'http://media.example/pose.json';
    const frontUrl = 'http://media.example/front.mp4';
    const targetUrl = 'http://media.example/back.mp4';
    final repository = _ScriptedTimelineRepository(
      JobTimeline(
        jobId: 'job-1',
        name: '작업',
        overlays: [
          TimelineOverlay(
            assetId: '30',
            kind: TimelineOverlayKind.pose,
            contentUrl: poseUrl,
            timelineStartNs: '0',
            timelineEndNs: '40000000000',
            sourceStartNs: '0',
            sourceEndNs: '40000000000',
          ),
        ],
        tracks: [
          TimelineTrack(
            trackId: 'front',
            name: '앞',
            order: 1,
            clips: [
              TimelineClip(
                clipId: '3065',
                trackId: 'front',
                kind: TimelineClipKind.video,
                startNs: '0',
                endNs: '40000000000',
                assetId: '11',
                fileName: 'depth_front_view.mp4',
                playbackUrl: frontUrl,
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
          TimelineTrack(
            trackId: 'back',
            name: '뒤',
            order: 2,
            clips: [
              TimelineClip(
                clipId: '9764',
                trackId: 'back',
                kind: TimelineClipKind.video,
                startNs: '0',
                endNs: '40000000000',
                assetId: '12',
                fileName: 'depth_back_color.mp4',
                playbackUrl: targetUrl,
                description: '',
                showsToolBadge: false,
              ),
            ],
          ),
          const TimelineTrack(
            trackId: 'pose',
            name: '포즈',
            order: 3,
            clips: [
              TimelineClip(
                clipId: '17364',
                trackId: 'pose',
                kind: TimelineClipKind.pose,
                startNs: '0',
                endNs: '40000000000',
                assetId: '30',
                fileName: 'run204.json',
                playbackUrl: '',
                description: '',
                showsToolBadge: true,
              ),
            ],
          ),
        ],
      ),
    );
    repository.contentByUrl[poseUrl] = _poseBody(time: 1);
    repository.clipDetailsById['17364'] = const ClipDetail(
      clipId: '17364',
      fields: [],
      hasAsset: true,
      isPose: true,
      timelineStartNs: '0',
      timelineEndNs: '40000000000',
      sourceStartNs: '0',
      sourceEndNs: '40000000000',
      assetId: '30',
      assetContentUrl: poseUrl,
      targetKind: ClipTargetKind.clip,
      targetId: '9764',
      hasTargetClip: true,
      targetClipId: '9764',
      targetClipKind: 'VIDEO',
      targetTimelineStartNs: '0',
      targetTimelineEndNs: '40000000000',
      hasTargetAsset: true,
      targetAssetId: '12',
      targetAssetFileName: 'depth_back_color.mp4',
      targetAssetContentUrl: targetUrl,
    );
    final viewModel = _viewModel(repository);
    await viewModel.openTimeline();

    expect(viewModel.activeVideoBar?.attachmentId, '3065');
    expect(viewModel.activeVideoOverlayFrames, isEmpty);

    viewModel.didSelectSampleClip('17364');
    await Future<void>.delayed(Duration.zero);

    expect(viewModel.activeVideoBar?.attachmentId, '9764');
    expect(viewModel.activeVideoBar?.mediaUrl, targetUrl);
    expect(viewModel.activeVideoOverlayFrames, hasLength(1));
  });
}

Widget _board(VideoMultimodalViewModel viewModel) {
  return MaterialApp(
    home: Scaffold(
      body: AnimatedBuilder(
        animation: viewModel,
        builder: (context, _) {
          return MultimodalTimelineBoard(
            viewModel: viewModel,
            maxHeight: VideoMultimodalViewModel.MAX_TIMELINE_HEIGHT,
          );
        },
      ),
    ),
  );
}

JobTimeline _twoClipTimeline({
  String startNs = '0',
  String endNs = '10000000000',
  String secondStartNs = '20000000000',
  String secondEndNs = '30000000000',
  List<TimelineTrack> extraTracks = const [],
}) {
  return JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      TimelineTrack(
        trackId: 'track-video',
        name: '영상',
        order: 0,
        clips: [
          TimelineClip(
            clipId: 'clip-1',
            trackId: 'track-video',
            kind: TimelineClipKind.video,
            startNs: startNs,
            endNs: endNs,
            assetId: 'asset-1',
            fileName: 'clip.mp4',
            playbackUrl: 'https://example.test/clip.mp4',
            description: '',
            showsToolBadge: false,
          ),
          TimelineClip(
            clipId: 'clip-2',
            trackId: 'track-video',
            kind: TimelineClipKind.video,
            startNs: secondStartNs,
            endNs: secondEndNs,
            assetId: 'asset-2',
            fileName: 'take-b.mp4',
            playbackUrl: 'https://example.test/take-b.mp4',
            description: '',
            showsToolBadge: false,
          ),
        ],
      ),
      ...extraTracks,
    ],
  );
}

JobTimeline _manyTrackTimeline() {
  return JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      for (var index = 0; index < 24; index++)
        TimelineTrack(
          trackId: 'track-$index',
          name: '트랙 $index',
          order: index,
          clips: [
            TimelineClip(
              clipId: 'clip-$index',
              trackId: 'track-$index',
              kind: TimelineClipKind.video,
              startNs: '0',
              endNs: '1000000000',
              assetId: 'asset-$index',
              fileName: 'file-$index.mp4',
              playbackUrl: 'https://example.test/file-$index.mp4',
              description: '',
              showsToolBadge: false,
            ),
          ],
        ),
    ],
  );
}

JobTimeline _timelineWithClip({
  required String clipId,
  required String playbackUrl,
  required String endNs,
  String startNs = '0',
}) {
  return JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      TimelineTrack(
        trackId: 'track-1',
        name: '영상',
        order: 1,
        clips: [
          TimelineClip(
            clipId: clipId,
            trackId: 'track-1',
            kind: TimelineClipKind.video,
            startNs: startNs,
            endNs: endNs,
            assetId: '9',
            fileName: 'take.mp4',
            playbackUrl: playbackUrl,
            description: '',
            showsToolBadge: false,
          ),
        ],
      ),
    ],
  );
}

JobTimeline _poseTimeline(String videoUrl) {
  return JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      TimelineTrack(
        trackId: 'video-track',
        name: '영상',
        order: 1,
        clips: [
          TimelineClip(
            clipId: 'video-1',
            trackId: 'video-track',
            kind: TimelineClipKind.video,
            startNs: '5000000000',
            endNs: '30000000000',
            assetId: '20',
            fileName: 'video.mp4',
            playbackUrl: videoUrl,
            description: '',
            showsToolBadge: false,
          ),
        ],
      ),
      const TimelineTrack(
        trackId: 'pose-track',
        name: '포즈',
        order: 2,
        clips: [
          TimelineClip(
            clipId: 'pose-1',
            trackId: 'pose-track',
            kind: TimelineClipKind.pose,
            startNs: '10000000000',
            endNs: '20000000000',
            assetId: '30',
            fileName: 'pose.json',
            playbackUrl: '',
            description: '',
            showsToolBadge: true,
          ),
        ],
      ),
    ],
  );
}

String _poseBody({required double time}) =>
    '''
{"data":{"frameRate":24,"keypointSchema":["tip"],"skeleton":[],
"lsfResult":{"value":{"sequence":[{"time":$time,"enabled":true,
"x":10,"y":20,"width":30,"height":40,
"keypoints":[{"name":"tip","x":50,"y":60}]}]}}}}
''';

JobTimeline _pairTimeline() {
  return const JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      TimelineTrack(
        trackId: 'track-1',
        name: '영상',
        order: 1,
        clips: [
          TimelineClip(
            clipId: 'clip-a',
            trackId: 'track-1',
            kind: TimelineClipKind.video,
            startNs: '0',
            endNs: '1000000000',
            assetId: '1',
            fileName: 'a.mp4',
            playbackUrl: 'https://example.test/a.mp4',
            description: '',
            showsToolBadge: false,
          ),
          TimelineClip(
            clipId: 'clip-b',
            trackId: 'track-1',
            kind: TimelineClipKind.subtitle,
            startNs: '0',
            endNs: '1000000000',
            assetId: '',
            fileName: '',
            playbackUrl: '',
            description: '',
            showsToolBadge: false,
          ),
        ],
      ),
    ],
  );
}

JobTimeline _loadedTimeline() {
  return const JobTimeline(
    jobId: 'job-1',
    name: '작업',
    tracks: [
      TimelineTrack(
        trackId: 'track-video',
        name: '영상',
        order: 1,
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

VideoMultimodalViewModel _viewModel(
  _ScriptedTimelineRepository repository, {
  WorkDetailRepository? workDetail,
  _RelationCommentUpload? commentUpload,
}) {
  LabelRootsSessionCache.clear();
  final detail = workDetail ?? _EmptyWorkDetailRepository();
  return VideoMultimodalViewModel(
    listHistoryWorkAttachmentsUseCase: ListHistoryWorkAttachmentsUseCase(
      detail,
    ),
    listAssetLookupPageUseCase: ListAssetLookupPageUseCase(
      _WorkDetailAssetLookupRepository(detail),
    ),
    getJobTimelineUseCase: GetJobTimelineUseCase(repository),
    getClipUseCase: GetClipUseCase(repository),
    createTrackUseCase: CreateTrackUseCase(repository),
    updateTrackUseCase: UpdateTrackUseCase(repository),
    deleteTrackUseCase: DeleteTrackUseCase(repository),
    createClipUseCase: CreateClipUseCase(repository),
    updateClipUseCase: UpdateClipUseCase(repository),
    deleteClipUseCase: DeleteClipUseCase(repository),
    updateTimelineUseCase: UpdateTimelineUseCase(repository),
    deleteTimelineUseCase: DeleteTimelineUseCase(repository),
    toolRunUseCase: ToolRunUseCase(_IdleToolRunRepository()),
    labelUseCase: LabelUseCase(_IdleLabelRepository()),
    askQuestionUseCase: AskQuestionUseCase(_IdleAskRepository()),
    getSessionHistoryUseCase: GetSessionHistoryUseCase(_IdleAskRepository()),
    askSessionStore: _MemoryAskSessionStore(),
    loadJobProjectIdUseCase: LoadJobProjectIdUseCase(detail),
    loadTimeseriesWaveformUseCase: LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(repository),
    ),
    loadAudioWaveformUseCase: LoadAudioWaveformUseCase(
      GetJobTimelineUseCase(repository),
    ),
    jobAdminUseCase: JobAdminUseCase(_UnusedJobAdminRepository()),
    listJobPassesUseCase: ListJobPassesUseCase(_IdleAssetLookupRepository()),
    listScreenCommentsUseCase: idleListScreenCommentsUseCase(),
    createScreenCommentUseCase: CreateScreenCommentUseCase(
      commentUpload ?? _RelationCommentUpload(),
    ),
    jobId: 'job-1',
  );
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
          kindCode: _kindCodeFor(attachment.fileType),
          fileName: attachment.fileName,
          equipmentId: '',
          sizeBytes: 0,
          durationNs: int.tryParse(attachment.durationNs.trim()),
          isDerived: false,
          isAttached: true,
        ),
    ];
    return AssetLookupPage(
      rows: rows,
      nextPageToken: '',
      totalCount: rows.length,
    );
  }

  String _kindCodeFor(WorkAttachmentType type) {
    switch (type) {
      case WorkAttachmentType.video:
        return 'video';
      case WorkAttachmentType.audio:
        return 'audio';
      case WorkAttachmentType.image:
        return 'image';
      case WorkAttachmentType.pdf:
        return 'document';
      case WorkAttachmentType.text:
        return 'timeseries';
    }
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
  Future<AskSessionHistory> getSessionHistory({
    required String sessionId,
  }) async {
    return const AskSessionHistory(sessionId: '');
  }
}

class _VideoAttachmentRepository implements WorkDetailRepository {
  const _VideoAttachmentRepository({
    this.durationNs = '',
    this.fileType = WorkAttachmentType.video,
    this.fileName = 'take.mp4',
    this.clipKind,
  });

  final String durationNs;
  final WorkAttachmentType fileType;
  final String fileName;
  final TimelineClipKind? clipKind;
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
    return [
      WorkAttachment(
        attachmentId: 'asset-9',
        jobId: 'job-1',
        fileType: fileType,
        fileName: fileName,
        note: '',
        content: '',
        durationNs: durationNs,
        clipKind: clipKind,
      ),
    ];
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

class _ThrowingTimelineRepository implements JobTimelineRepository {
  int writeCount = 0;

  @override
  Future<JobTimeline> getTimeline({required String jobId}) {
    throw StateError('unused');
  }

  @override
  Future<ClipDetail> getClip({required String clipId}) {
    throw StateError('unused');
  }

  @override
  Future<void> createTrack({
    required String jobId,
    required String name,
    int? order,
    bool? isVisible,
  }) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<void> updateTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<void> deleteTrack({required String trackId}) {
    writeCount += 1;
    throw StateError('unused');
  }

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
  }) {
    writeCount += 1;
    throw StateError('unused');
  }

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
  }) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<void> deleteClip({required String clipId}) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<void> updateTimeline({
    required String jobId,
    String? name,
    String? description,
  }) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<void> deleteTimeline({required String jobId}) {
    writeCount += 1;
    throw StateError('unused');
  }

  @override
  Future<String> readContent({required String url}) {
    throw StateError('unused');
  }

  @override
  Future<Uint8List> readBytes({
    required String url,
    int? startByte,
    int? endByte,
  }) {
    throw StateError('unused');
  }
}

class _ScriptedTimelineRepository implements JobTimelineRepository {
  _ScriptedTimelineRepository(this.current);

  JobTimeline current;
  JobTimeline? nextTimeline;
  JobTimelineException? failure;
  int getCount = 0;
  int updateCount = 0;
  int deleteCount = 0;
  String? lastDeletedClipId;
  int updateTimelineCount = 0;
  String? lastUpdatedTimelineName;
  String? lastUpdatedTimelineDescription;
  int deleteTimelineCount = 0;
  String? lastDeletedTimelineJobId;
  int createTrackCount = 0;
  String? lastCreatedTrackName;
  int? lastCreatedTrackOrder;
  bool? lastCreatedTrackIsVisible;
  int updateTrackCount = 0;
  String? lastUpdatedTrackId;
  String? lastUpdatedTrackName;
  int? lastUpdatedTrackOrder;
  bool? lastUpdatedTrackIsVisible;
  int deleteTrackCount = 0;
  String? lastDeletedTrackId;
  int createClipCount = 0;
  String? lastCreatedClipTrackId;
  TimelineClipKind? lastCreatedClipKind;
  String? lastCreatedClipStartNs;
  String? lastCreatedClipEndNs;
  String? lastCreatedClipAssetId;
  String lastCreatedClipLabelValueId = '';
  String lastCreatedClipDescription = '';
  String lastCreatedFromClipId = '';
  String lastCreatedToClipId = '';
  String lastCreatedSourceStartNs = '';
  String lastCreatedSourceEndNs = '';
  String? lastStartNs;
  String? lastEndNs;
  String? lastTrackId;
  final List<String> getClipIds = [];
  final List<Completer<ClipDetail>> clipGates = [];
  bool holdClipDetail = false;
  ClipDetail? nextClipDetail;
  final Map<String, ClipDetail> clipDetailsById = {};
  final Map<String, String> contentByUrl = {};
  final Map<String, Completer<String>> contentGatesByUrl = {};
  final List<String> readUrls = [];
  JobTimelineException? clipFailure;

  @override
  Future<JobTimeline> getTimeline({required String jobId}) async {
    getCount += 1;
    final upcoming = nextTimeline;
    if (getCount > 1 && upcoming != null) {
      current = upcoming;
    }
    return current;
  }

  @override
  Future<ClipDetail> getClip({required String clipId}) async {
    getClipIds.add(clipId);
    if (clipFailure != null) {
      throw clipFailure!;
    }
    if (holdClipDetail) {
      final gate = Completer<ClipDetail>();
      clipGates.add(gate);
      return gate.future;
    }
    return clipDetailsById[clipId] ??
        nextClipDetail ??
        ClipDetail(
          clipId: clipId,
          fields: [ClipField(label: 'clipId', value: clipId)],
        );
  }

  @override
  Future<void> createTrack({
    required String jobId,
    required String name,
    int? order,
    bool? isVisible,
  }) async {
    createTrackCount += 1;
    lastCreatedTrackName = name;
    lastCreatedTrackOrder = order;
    lastCreatedTrackIsVisible = isVisible;
    _throwFailure();
  }

  @override
  Future<void> updateTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) async {
    updateTrackCount += 1;
    lastUpdatedTrackId = trackId;
    lastUpdatedTrackName = name;
    lastUpdatedTrackOrder = order;
    lastUpdatedTrackIsVisible = isVisible;
    _throwFailure();
  }

  @override
  Future<void> deleteTrack({required String trackId}) async {
    deleteTrackCount += 1;
    lastDeletedTrackId = trackId;
    _throwFailure();
  }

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
  }) async {
    createClipCount += 1;
    lastCreatedClipTrackId = trackId;
    lastCreatedClipKind = kind;
    lastCreatedClipStartNs = startNs;
    lastCreatedClipEndNs = endNs;
    lastCreatedClipAssetId = assetId;
    lastCreatedClipLabelValueId = labelValueId;
    lastCreatedClipDescription = description;
    lastCreatedFromClipId = fromClipId;
    lastCreatedToClipId = toClipId;
    lastCreatedSourceStartNs = sourceStartNs;
    lastCreatedSourceEndNs = sourceEndNs;
    _throwFailure();
  }

  void _throwFailure() {
    final error = failure;
    failure = null;
    if (error != null) {
      throw error;
    }
  }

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
  }) async {
    updateCount += 1;
    lastTrackId = trackId;
    lastStartNs = startNs;
    lastEndNs = endNs;
    final error = failure;
    failure = null;
    if (error != null) {
      throw error;
    }
  }

  @override
  Future<void> deleteClip({required String clipId}) async {
    deleteCount += 1;
    lastDeletedClipId = clipId;
  }

  @override
  Future<void> updateTimeline({
    required String jobId,
    String? name,
    String? description,
  }) async {
    updateTimelineCount += 1;
    lastUpdatedTimelineName = name;
    lastUpdatedTimelineDescription = description;
    final error = failure;
    failure = null;
    if (error != null) {
      throw error;
    }
    current = JobTimeline(
      jobId: current.jobId,
      name: name ?? current.name,
      description: description ?? current.description,
      tracks: current.tracks,
      overlays: current.overlays,
    );
  }

  @override
  Future<void> deleteTimeline({required String jobId}) async {
    deleteTimelineCount += 1;
    lastDeletedTimelineJobId = jobId;
    final error = failure;
    failure = null;
    if (error != null) {
      throw error;
    }
  }

  @override
  Future<String> readContent({required String url}) async {
    readUrls.add(url);
    final gate = contentGatesByUrl[url];
    if (gate != null) {
      return gate.future;
    }
    return contentByUrl[url] ?? '';
  }

  @override
  Future<Uint8List> readBytes({
    required String url,
    int? startByte,
    int? endByte,
  }) async {
    return Uint8List(0);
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
  }) async => const LookupPage<LabelNode>(items: [], nextPageToken: '');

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

class _RelationCommentUpload implements AssetUploadRepository {
  int createCount = 0;
  List<ScreenCommentTarget> lastTargets = const [];
  String lastBody = '';

  @override
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    List<ScreenCommentNote> notes = const [],
    String parentCommentId = '',
    String labelValueId = '',
    String authorAccountId = '',
  }) async {
    createCount += 1;
    lastTargets = targets;
    lastBody = body;
    return ScreenComment(commentId: '$createCount', body: body, sttLabel: '');
  }

  @override
  Future<ScreenComment?> getScreenComment({required String commentId}) async =>
      null;

  @override
  Future<LookupPage<ScreenComment>> listScreenCommentsPage({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
    int pageSize = 50,
    String pageToken = '',
  }) async => const LookupPage<ScreenComment>(items: [], nextPageToken: '');

  @override
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
    String passId = '',
    String clipId = '',
    bool onTimeline = false,
    bool includePlacements = false,
    bool includePending = false,
    int? assetStartNs,
    int? assetEndNs,
    List<String> labelValueIds = const [],
    ScreenCommentOrigin? origin,
    String bodyQuery = '',
    String authorQuery = '',
  }) async {
    return const [];
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    String? body,
    List<ScreenCommentNote>? notes,
    List<ScreenCommentTarget>? targets,
    String? labelValueId,
    List<Map<String, Object?>>? context,
    String? authorAccountId,
    List<String> updateMask = const [],
  }) {
    throw StateError('unused');
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) async {}

  @override
  Future<AssetUploadResult> upload({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  }) {
    throw StateError('unused');
  }

  @override
  Future<AssetUploadFormats> listUploadFormats() {
    throw StateError('unused');
  }

  @override
  Future<List<UploadDataType>> listDataTypes({bool includeInactive = false}) {
    throw StateError('unused');
  }

  @override
  Future<CameraRecordingFile?> pickFile() {
    throw StateError('unused');
  }

  @override
  Future<AssetPickResult> pickFiles() {
    throw StateError('unused');
  }

  @override
  Future<AssetUploadResult> uploadFile({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required CameraRecordingFile file,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
    String commentId = '',
    void Function(double progressPercent)? onProgress,
  }) {
    throw StateError('unused');
  }

  @override
  Future<TusUploadSession> startTusUpload({
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    required CameraRecordingFile file,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
    String commentId = '',
  }) {
    throw StateError('unused');
  }

  @override
  Future<AssetUploadResult> continueTusUpload({
    required String uploadUrl,
    required String uploadId,
    required CameraRecordingFile file,
    int startOffset = 0,
    void Function(double progressPercent)? onProgress,
  }) {
    throw StateError('unused');
  }

  @override
  Future<int> tusUploadOffset({required String uploadUrl}) {
    throw StateError('unused');
  }

  @override
  String tusUploadUrl({required String uploadId}) {
    throw StateError('unused');
  }

  @override
  Future<AssetUploadResult> registerUploaded({
    required String uploadId,
    required String jobId,
    required String passId,
    required String equipmentId,
    required DateTime? timeOrigin,
    String subject = '',
    String situation = '',
    String dataTypeId = '',
    String commentId = '',
    String fallbackFileName = '',
    DateTime? fileModifiedAt,
  }) {
    throw StateError('unused');
  }

  @override
  Future<String> retryPostprocess({required String assetId}) {
    throw StateError('unused');
  }
}
