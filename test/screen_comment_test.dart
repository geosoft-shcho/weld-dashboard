import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/domain/entities/asset_upload.dart';
import 'package:weld_dashboard/src/domain/entities/camera_recording.dart';
import 'package:weld_dashboard/src/domain/entities/upload_data_type.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/camera_recording_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_screen_comments_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/prepare_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/comment_board_marks.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart';
import 'package:weld_dashboard/src/domain/use_cases/read_camera_preview_handle_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/release_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/start_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/stop_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/camera_recording_view_model.dart';

AssetUploadBatchResult _recordingBatch({String screenCommentBody = ''}) {
  return AssetUploadBatchResult(
    items: const [
      AssetUploadQueueItem(
        localId: '1',
        fileName: 'video.webm',
        status: AssetUploadItemStatus.completed,
        result: AssetUploadResult(
          assetId: '55',
          fileName: 'video.webm',
          runId: '',
        ),
      ),
      AssetUploadQueueItem(
        localId: '2',
        fileName: 'audio.webm',
        status: AssetUploadItemStatus.completed,
        result: AssetUploadResult(
          assetId: '77',
          fileName: 'audio.webm',
          runId: '',
        ),
      ),
    ],
    screenCommentBody: screenCommentBody,
  );
}

void main() {
  test('create allows body-only comment without audio', () async {
    final upload = _CommentUpload();
    final created = await CreateScreenCommentUseCase(upload).execute(
      body: '글만',
      startedAt: DateTime.utc(2026, 11, 27),
      context: [
        {'t_ms': 0, 'screen': 'queue'},
      ],
    );
    expect(created.commentId, '1');
    expect(upload.createdAudioAssetId, '');
    expect(upload.createdBody, '글만');
  });

  test('list rejects more than one filter key', () async {
    final upload = _CommentUpload();
    expect(
      () => ListScreenCommentsUseCase(upload).execute(jobId: '1', assetId: '2'),
      throwsA(isA<AssetUploadException>()),
    );
  });

  test('screen comment stt labels', () {
    expect(screenCommentSttLabel(ScreenCommentSttKind.notRun), '없음');
    expect(screenCommentSttLabel(ScreenCommentSttKind.missing), '맡기지 못함');
    expect(screenCommentSttLabel(ScreenCommentSttKind.queued), '처리 중');
    expect(screenCommentSttLabel(ScreenCommentSttKind.failed), '실패');
    expect(screenCommentSttLabel(ScreenCommentSttKind.succeeded), '완료');
    const comment = ScreenComment(
      commentId: '1',
      body: '',
      sttLabel: '실패',
      sttMessage: '인식된 말소리가 없어 STT 클립을 만들지 않았습니다',
    );
    expect(comment.sttLabel, '실패');
    expect(comment.sttMessage, '인식된 말소리가 없어 STT 클립을 만들지 않았습니다');
  });

  test('comment playback reads the selected clip and its time', () {
    final playback = screenCommentPlayback([
      {
        'selected': [
          {'clip_id': 18664},
        ],
        'range': {'start_ns': 284782016000000, 'end_ns': 284782016000000},
      },
    ]);
    expect(playback.clipId, '18664');
    expect(playback.playheadNs, 284782016000000);

    final camel = screenCommentPlayback([
      {
        'selected': [
          {'clipId': 99},
        ],
        'range': {'start_ns': 15000000000, 'end_ns': 15000000000},
      },
    ]);
    expect(camel.clipId, '99');
    expect(camel.playheadNs, 15000000000);

    final quality = screenCommentPlayback([
      {'screen': 'quality', 't_ms': 0, 'job_id': 1219},
    ]);
    expect(quality.clipId, '');
    expect(quality.playheadNs, isNull);

    final rangeOnly = screenCommentPlayback([
      {
        'screen': 'multimodal',
        't_ms': 0,
        'range': {'start_ns': 15000000000, 'end_ns': 15000000000},
      },
    ]);
    expect(rangeOnly.clipId, '');
    expect(rangeOnly.playheadNs, 15000000000);
  });

  test('comment board marks keep range points for ruler flags and skip without range', () {
    final marks = commentBoardMarksFromComments(const [
      ScreenComment(
        commentId: '10',
        body: '점',
        sttLabel: '없음',
        playClipId: '18664',
        playheadNs: 5000000000,
        createdByDisplayName: 'admin',
      ),
      ScreenComment(
        commentId: '11',
        body: '범위 없음',
        sttLabel: '없음',
      ),
    ]);
    expect(marks, hasLength(1));
    expect(marks.single.commentId, '10');
    expect(marks.single.clipId, '18664');
    expect(marks.single.startSeconds, 5);
    expect(
      marks.single.tooltipText,
      '점\n시각 00:00:05\n클립 18664\n작성자 admin',
    );
  });

  test('comment board mark tooltip uses empty body and omits empty clip author', () {
    expect(
      commentBoardMarkTooltipText(body: '  ', startSeconds: 65),
      '코멘트 없음\n시각 00:01:05',
    );
  });

  test('timeseries chart marks map clip-relative ms and skip other clips', () {
    final chartMarks = timeseriesCommentChartMarksFromBoardMarks(
      marks: [
        CommentBoardMark(
          commentId: '1',
          startSeconds: 12,
          clipId: 'csv-1',
          tooltipText: 'a',
          chartChannel: '전류',
        ),
        CommentBoardMark(
          commentId: '2',
          startSeconds: 20,
          clipId: 'other',
          tooltipText: 'b',
          chartChannel: '전류',
        ),
        CommentBoardMark(
          commentId: '3',
          startSeconds: 5,
          clipId: 'csv-1',
          tooltipText: 'out',
          chartChannel: '전류',
        ),
        CommentBoardMark(
          commentId: '4',
          startSeconds: 15,
          clipId: 'csv-1',
          tooltipText: 'no-channel',
        ),
      ],
      clipId: 'csv-1',
      clipStartSeconds: 10,
      clipEndSeconds: 30,
    );
    expect(chartMarks, hasLength(1));
    expect(chartMarks.single.commentId, '1');
    expect(chartMarks.single.timeMs, 2000);
    expect(chartMarks.single.chartChannel, '전류');
  });

  test('screen comment chart reads view.chart channel', () {
    final chart = screenCommentChart([
      {
        'view': {
          'chart': {'kind': 'timeseries', 'channel': '전압', 'unit': 'V'},
        },
      },
    ]);
    expect(chart.kind, 'timeseries');
    expect(chart.channel, '전압');
    expect(chart.unit, 'V');
  });

  test('timeseries comment marks group by channel', () {
    final byChannel = timeseriesCommentMarkTimesByChannel([
      TimeseriesCommentChartMark(
        commentId: '1',
        timeMs: 100,
        tooltipText: '',
        boardMark: const CommentBoardMark(
          commentId: '1',
          startSeconds: 1,
          chartChannel: '전류',
        ),
        chartChannel: '전류',
      ),
      TimeseriesCommentChartMark(
        commentId: '2',
        timeMs: 200,
        tooltipText: '',
        boardMark: const CommentBoardMark(
          commentId: '2',
          startSeconds: 2,
          chartChannel: '전압',
        ),
        chartChannel: '전압',
      ),
    ]);
    expect(byChannel['전류'], [100]);
    expect(byChannel['전압'], [200]);
  });

  test('comment context summary reads screen and media asset id', () {
    final summary = screenCommentContextSummary([
      {
        'media': {'asset_id': 24135},
        'screen': 'asset',
        't_ms': 0,
      },
    ]);
    expect(summary.screen, 'asset');
    expect(summary.mediaAssetId, '24135');

    final empty = screenCommentContextSummary(const []);
    expect(empty.screen, '');
    expect(empty.mediaAssetId, '');
  });

  test(
    'uploaded recording creates one screen comment after placement',
    () async {
      final upload = _CommentUpload();
      final camera = _IdleCamera();
      final context = [
        {'t_ms': 0, 'screen': 'multimodal', 'job_id': 128},
      ];
      final viewModel = CameraRecordingViewModel(
        prepareCameraRecordingUseCase: PrepareCameraRecordingUseCase(camera),
        startCameraRecordingUseCase: StartCameraRecordingUseCase(camera),
        stopCameraRecordingUseCase: StopCameraRecordingUseCase(camera),
        releaseCameraRecordingUseCase: ReleaseCameraRecordingUseCase(camera),
        readCameraPreviewHandleUseCase: ReadCameraPreviewHandleUseCase(camera),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        jobId: '128',
        onUploaded: () async {},
        onRecordingPlaced:
            ({required String assetId, required bool isVideo}) async {},
        capturesScreenComment: true,
        takeScreenCommentContext: () => context,
      );
      viewModel.phase = CameraRecordingPhase.stopped;
      viewModel.recording = CameraRecording(
        recordedAt: DateTime.utc(2026, 11, 5),
        video: CameraRecordingFile(
          bytes: Uint8List.fromList([1]),
          mimeType: 'video/webm',
          fileName: 'video.webm',
        ),
        audio: CameraRecordingFile(
          bytes: Uint8List.fromList([2]),
          mimeType: 'audio/webm',
          fileName: 'audio.webm',
        ),
      );
      await viewModel.didFinishAssetUpload(
        _recordingBatch(screenCommentBody: '설명'),
      );

      expect(upload.createCount, 1);
      expect(upload.createdContext, context);
      expect(upload.createdAudioAssetId, '77');
      expect(upload.createdVideoAssetId, '55');
      expect(upload.createdBody, '설명');
      expect(viewModel.noticeText, contains('타임라인에 올렸습니다'));
      expect(viewModel.noticeText, contains('코멘트도 등록되었습니다'));
      expect(viewModel.noticeText, contains('다시 녹화하려면 시작을 누르세요'));
      expect(viewModel.phase, CameraRecordingPhase.ready);
      expect(viewModel.recording, isNull);
      expect(viewModel.canStart, isTrue);
    },
  );

  test(
    'recording without screen comment capture does not create a comment',
    () async {
      final upload = _CommentUpload();
      final camera = _IdleCamera();
      final viewModel = CameraRecordingViewModel(
        prepareCameraRecordingUseCase: PrepareCameraRecordingUseCase(camera),
        startCameraRecordingUseCase: StartCameraRecordingUseCase(camera),
        stopCameraRecordingUseCase: StopCameraRecordingUseCase(camera),
        releaseCameraRecordingUseCase: ReleaseCameraRecordingUseCase(camera),
        readCameraPreviewHandleUseCase: ReadCameraPreviewHandleUseCase(camera),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        jobId: '128',
        onUploaded: () async {},
        onRecordingPlaced:
            ({required String assetId, required bool isVideo}) async {},
      );
      viewModel.phase = CameraRecordingPhase.stopped;
      viewModel.recording = CameraRecording(
        recordedAt: DateTime.utc(2026, 11, 5),
        video: CameraRecordingFile(
          bytes: Uint8List.fromList([1]),
          mimeType: 'video/webm',
          fileName: 'video.webm',
        ),
        audio: CameraRecordingFile(
          bytes: Uint8List.fromList([2]),
          mimeType: 'audio/webm',
          fileName: 'audio.webm',
        ),
      );

      await viewModel.didFinishAssetUpload(_recordingBatch());

      expect(upload.createCount, 0);
    },
  );

  test('quality recording sends the opened pass and one context row', () async {
    final upload = _CommentUpload();
    final camera = _IdleCamera();
    final context = [
      {'t_ms': 0, 'screen': 'quality', 'job_id': 128, 'pass_id': 9},
    ];
    final viewModel = CameraRecordingViewModel(
      prepareCameraRecordingUseCase: PrepareCameraRecordingUseCase(camera),
      startCameraRecordingUseCase: StartCameraRecordingUseCase(camera),
      stopCameraRecordingUseCase: StopCameraRecordingUseCase(camera),
      releaseCameraRecordingUseCase: ReleaseCameraRecordingUseCase(camera),
      readCameraPreviewHandleUseCase: ReadCameraPreviewHandleUseCase(camera),
      createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
      jobId: '128',
      passId: '9',
      onUploaded: () async {},
      onRecordingPlaced:
          ({required String assetId, required bool isVideo}) async {},
      capturesScreenComment: true,
      takeScreenCommentContext: () => context,
    );
    viewModel.phase = CameraRecordingPhase.stopped;
    viewModel.recording = CameraRecording(
      recordedAt: DateTime.utc(2026, 11, 5),
      video: CameraRecordingFile(
        bytes: Uint8List.fromList([1]),
        mimeType: 'video/webm',
        fileName: 'video.webm',
      ),
      audio: CameraRecordingFile(
        bytes: Uint8List.fromList([2]),
        mimeType: 'audio/webm',
        fileName: 'audio.webm',
      ),
    );

    await viewModel.didFinishAssetUpload(_recordingBatch());

    expect(upload.createCount, 1);
    expect(upload.createdPassId, '9');
    expect(upload.createdContext, context);
    expect(upload.createdContext.single['screen'], 'quality');
  });

  test(
    'save updates that comment body and delete removes only the comment',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(jobId: '128'),
      );

      await viewModel.loadComments();
      await viewModel.updateBody(commentId: '1', body: '고친 글');

      expect(upload.updatedCommentId, '1');
      expect(upload.updatedBody, '고친 글');
      expect(upload.createCount, 0);
      expect(viewModel.comments.single.body, '고친 글');

      await viewModel.deleteComment(commentId: '1');

      expect(upload.deleteCount, 1);
      expect(upload.deletedCommentId, '1');
      expect(upload.createCount, 0);
      expect(viewModel.comments, isEmpty);
    },
  );
}

class _CommentUpload implements AssetUploadRepository {
  int createCount = 0;
  List<Map<String, Object?>> createdContext = const [];
  String createdAudioAssetId = '';
  String createdVideoAssetId = '';
  String createdBody = '';
  String createdPassId = '';
  String updatedCommentId = '';
  String updatedBody = '';
  String deletedCommentId = '';
  int deleteCount = 0;
  List<ScreenComment> stored = const [
    ScreenComment(commentId: '1', body: '설명', sttLabel: '처리 중'),
  ];

  @override
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    required DateTime startedAt,
    required List<Map<String, Object?>> context,
  }) async {
    createCount += 1;
    createdAudioAssetId = audioAssetId;
    createdVideoAssetId = videoAssetId;
    createdBody = body;
    createdPassId = passId;
    createdContext = context;
    return const ScreenComment(commentId: '1', body: '설명', sttLabel: '처리 중');
  }

  @override
  Future<List<ScreenComment>> listScreenComments({
    String jobId = '',
    String assetId = '',
    String commentId = '',
  }) async {
    return stored;
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    required String body,
  }) async {
    updatedCommentId = commentId;
    updatedBody = body;
    final next = ScreenComment(
      commentId: commentId,
      body: body.trim(),
      sttLabel: '처리 중',
    );
    stored = [next];
    return next;
  }

  @override
  Future<void> deleteScreenComment({required String commentId}) async {
    deleteCount += 1;
    deletedCommentId = commentId;
    stored = const [];
  }

  @override
  Future<AssetUploadResult> upload({
    required String jobId,
    required DateTime timeOrigin,
    required CameraRecordingFile file,
  }) {
    return uploadFile(
      jobId: jobId,
      passId: '',
      equipmentId: '',
      timeOrigin: timeOrigin,
      file: file,
    );
  }

  @override
  Future<AssetUploadFormats> listUploadFormats() => throw UnimplementedError();

  @override
  Future<CameraRecordingFile?> pickFile() => throw UnimplementedError();

  @override
  Future<AssetPickResult> pickFiles() => throw UnimplementedError();


  @override
  Future<List<UploadDataType>> listDataTypes({bool includeInactive = false}) {
    throw UnimplementedError();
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
  }) {
    throw UnimplementedError();
  }

  @override
  Future<AssetUploadResult> continueTusUpload({
    required String uploadUrl,
    required String uploadId,
    required CameraRecordingFile file,
    int startOffset = 0,
    void Function(double progressPercent)? onProgress,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<int> tusUploadOffset({required String uploadUrl}) {
    throw UnimplementedError();
  }

  @override
  String tusUploadUrl({required String uploadId}) => '';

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
    String fallbackFileName = '',
    DateTime? fileModifiedAt,
  }) => throw UnimplementedError();

  @override
  Future<String> retryPostprocess({required String assetId}) =>
      throw UnimplementedError();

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
    void Function(double progressPercent)? onProgress,
  }) async {
    return AssetUploadResult(
      assetId: file.mimeType.startsWith('audio') ? '77' : '55',
      fileName: file.fileName,
      runId: '',
    );
  }
}

class _IdleCamera implements CameraRecordingRepository {
  @override
  Object? get previewHandle => null;

  @override
  Future<void> prepare() async {}

  @override
  Future<void> release() async {}

  @override
  Future<void> start() async {}

  @override
  Future<CameraRecording> stop() => throw UnimplementedError();
}
