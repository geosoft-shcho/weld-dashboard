import 'dart:typed_data';

import 'package:connectrpc/connect.dart' as connect;
import 'package:fixnum/fixnum.dart';
import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/comment/v1/comment.connect.client.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/comment/v1/comment.pb.dart'
    as comment_pb;
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/comment/v1/comment.pbenum.dart'
    as comment_enum;
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/run/v1/run.pb.dart'
    as run_pb;
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/run/v1/run.pbenum.dart'
    as run_enum;
import 'package:weld_dashboard/src/data/datasources/remote/media_tag_data_source.dart';
import 'package:weld_dashboard/src/data/repositories/remote_asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/entities/asset_upload.dart';
import 'package:weld_dashboard/src/domain/entities/camera_recording.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/entities/label_vocab.dart';
import 'package:weld_dashboard/src/domain/entities/upload_data_type.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/camera_recording_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_screen_comments_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/prepare_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/comment_board_marks.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/screen_comment_list_view_model.dart';
import 'package:weld_dashboard/src/domain/use_cases/read_camera_preview_handle_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/release_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/start_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/stop_camera_recording_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/screen_comment/screen_comment_label_picker.dart';
import 'package:weld_dashboard/src/presentation/features/screen_comment/screen_comment_session.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/camera_recording_view_model.dart';
import 'package:weld_dashboard/src/presentation/navigation/app_route_state.dart';

TimelineClip _stageClip({
  required String clipId,
  required String assetId,
  required int startNs,
  required int endNs,
}) {
  return TimelineClip(
    clipId: clipId,
    trackId: '1',
    kind: TimelineClipKind.video,
    startNs: '$startNs',
    endNs: '$endNs',
    assetId: assetId,
    fileName: '',
    playbackUrl: '',
    description: '',
    showsToolBadge: false,
  );
}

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
    final created = await CreateScreenCommentUseCase(
      upload,
    ).execute(body: '글만', startedAt: DateTime.utc(2026, 11, 27));
    expect(created.commentId, '1');
    expect(upload.createdSourceAssetIds, isEmpty);
    expect(upload.createdBody, '글만');
    expect(upload.createdContext, isEmpty);
  });

  test('create passes targets to repository', () async {
    final upload = _CommentUpload();
    final targets = [ScreenCommentTarget.clipWhole(clipId: '99')];
    await CreateScreenCommentUseCase(upload).execute(
      body: '대상',
      startedAt: DateTime.utc(2026, 11, 27),
      targets: targets,
    );
    expect(upload.createdTargets, targets);
  });

  test('create adds pass target on pass screen', () async {
    final upload = _CommentUpload();
    await CreateScreenCommentUseCase(upload).execute(
      jobId: '10',
      passId: '20',
      body: '패스 코멘트',
      startedAt: DateTime.utc(2026, 12, 22),
    );
    expect(upload.createdTargets, hasLength(1));
    expect(upload.createdTargets.single.kind, ScreenCommentTargetKind.passId);
    expect(upload.createdTargets.single.passId, '20');
  });

  test('create adds job target when only jobId is set', () async {
    final upload = _CommentUpload();
    await CreateScreenCommentUseCase(upload).execute(
      jobId: '10',
      body: '작업 코멘트',
      startedAt: DateTime.utc(2026, 12, 22),
    );
    expect(upload.createdTargets, hasLength(1));
    expect(upload.createdTargets.single.kind, ScreenCommentTargetKind.job);
    expect(upload.createdTargets.single.jobId, '10');
  });

  test('create allows body-only comment without startedAt', () async {
    final upload = _CommentUpload();
    await CreateScreenCommentUseCase(upload).execute(body: '글만');
    expect(upload.createdStartedAt, isNull);
    expect(upload.createdBody, '글만');
  });

  test('create keeps three or more targets', () async {
    final upload = _CommentUpload();
    final targets = [
      ScreenCommentTarget.clipWhole(clipId: '1'),
      ScreenCommentTarget.clipWhole(clipId: '2'),
      ScreenCommentTarget.clipWhole(clipId: '3'),
    ];
    await CreateScreenCommentUseCase(
      upload,
    ).execute(body: '대상 셋', targets: targets);
    expect(upload.createdTargets, hasLength(3));
    expect(upload.createdTargets.map((target) => target.clipId), [
      '1',
      '2',
      '3',
    ]);
  });

  test('create rejects duplicate targets', () async {
    final upload = _CommentUpload();
    expect(
      () => CreateScreenCommentUseCase(upload).execute(
        body: '중복',
        targets: [
          ScreenCommentTarget.clipWhole(clipId: '1'),
          ScreenCommentTarget.clipWhole(clipId: '1'),
        ],
      ),
      throwsA(isA<AssetUploadException>()),
    );
    expect(upload.createCount, 0);
  });

  test(
    'create keeps two clipRange boxes that differ only by locator',
    () async {
      final upload = _CommentUpload();
      final first = ScreenCommentTarget.clipRangePoint(
        clipId: '501',
        timelineStartNs: 7500000000,
        locator: const {'x': 0.1, 'y': 0.2, 'width': 0.3, 'height': 0.4},
      );
      final second = ScreenCommentTarget.clipRangePoint(
        clipId: '501',
        timelineStartNs: 7500000000,
        locator: const {'x': 0.5, 'y': 0.5, 'width': 0.2, 'height': 0.2},
      );
      expect(first.sameAs(second), isFalse);
      await CreateScreenCommentUseCase(upload).execute(
        body: '박스 둘',
        startedAt: DateTime.utc(2026, 12, 22),
        targets: [first, second],
      );
      expect(upload.createdTargets, hasLength(2));
      expect(upload.createdTargets[0].locator['x'], 0.1);
      expect(upload.createdTargets[1].locator['x'], 0.5);
    },
  );

  test('create comment target does not send jobId on the target', () async {
    final upload = _CommentUpload();
    await CreateScreenCommentUseCase(upload).execute(
      body: '가리킴',
      labelValueIds: const ['9'],
      targets: const [
        ScreenCommentTarget(
          kind: ScreenCommentTargetKind.commentId,
          commentId: '77',
        ),
      ],
    );
    expect(upload.createdTargets, hasLength(1));
    expect(
      upload.createdTargets.single.kind,
      ScreenCommentTargetKind.commentId,
    );
    expect(upload.createdTargets.single.commentId, '77');
    expect(upload.createdTargets.single.jobId, isEmpty);
    expect(upload.createdLabelValueIds, ['9']);
    expect(upload.createdParentCommentId, isEmpty);
  });

  test('reply cannot include comment targets', () async {
    final upload = _CommentUpload();
    expect(
      () => CreateScreenCommentUseCase(upload).execute(
        body: '답글',
        parentCommentId: '1',
        targets: const [
          ScreenCommentTarget(
            kind: ScreenCommentTargetKind.commentId,
            commentId: '2',
          ),
        ],
      ),
      throwsA(isA<AssetUploadException>()),
    );
    expect(upload.createCount, 0);
  });

  test('list allows multiple filter keys as AND', () async {
    final upload = _CommentUpload();
    final comments = await ListScreenCommentsUseCase(
      upload,
    ).execute(jobId: '1', assetId: '2');
    expect(comments, upload.stored);
  });

  test('screen comment stt labels', () {
    expect(screenCommentSttLabel(ScreenCommentSttKind.notRun), '없음');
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

  test('showsConfidence only for unedited AUTO with value', () {
    const withValue = ScreenComment(
      commentId: '1',
      body: '',
      sttLabel: '없음',
      origin: ScreenCommentOrigin.auto,
      confidence: 0.85,
    );
    expect(withValue.showsConfidence, isTrue);
    expect(withValue.confidenceDisplayLabel, '신뢰도 85%');

    const edited = ScreenComment(
      commentId: '2',
      body: '',
      sttLabel: '없음',
      origin: ScreenCommentOrigin.auto,
      updatedByAccountId: 9,
      confidence: 0.85,
    );
    expect(edited.showsConfidence, isFalse);
    expect(edited.confidenceDisplayLabel, '');

    const manual = ScreenComment(
      commentId: '3',
      body: '',
      sttLabel: '없음',
      origin: ScreenCommentOrigin.manual,
      confidence: 0.85,
    );
    expect(manual.showsConfidence, isFalse);

    const withoutValue = ScreenComment(
      commentId: '4',
      body: '',
      sttLabel: '없음',
      origin: ScreenCommentOrigin.auto,
    );
    expect(withoutValue.showsConfidence, isFalse);
    expect(withoutValue.confidenceDisplayLabel, '');
  });

  test('labelPathDisplay joins segments and leaf is last', () {
    const comment = ScreenComment(
      commentId: '1',
      body: '',
      sttLabel: '없음',
      labels: [
        ScreenCommentLabel(
          labelValueId: '197',
          path: ['상황', '이상 유형', '특이사항 없음'],
        ),
      ],
    );
    expect(comment.labelPathDisplay, '상황 > 이상 유형 > 특이사항 없음');
    expect(comment.labelPathLeaf, '특이사항 없음');
    const empty = ScreenComment(commentId: '2', body: '', sttLabel: '없음');
    expect(empty.labelPathDisplay, '');
    expect(empty.labelPathLeaf, '');
  });

  test('displayBody falls back to label leaf when body is empty', () {
    const withBody = ScreenComment(commentId: '1', body: '본문', sttLabel: '없음');
    expect(withBody.displayBody, '본문');
    const labelOnly = ScreenComment(
      commentId: '2',
      body: '',
      sttLabel: '없음',
      labels: [
        ScreenCommentLabel(labelValueId: '5', path: ['상황', '특이사항 없음']),
      ],
    );
    expect(labelOnly.displayBody, '특이사항 없음');
    const empty = ScreenComment(commentId: '3', body: '', sttLabel: '없음');
    expect(empty.displayBody, '코멘트 없음');
  });

  test(
    'displayTitle prefers title, then label path, then first line, then id',
    () {
      const titled = ScreenComment(
        commentId: '9',
        title: '제목',
        body: '본문',
        sttLabel: '없음',
        labels: [
          ScreenCommentLabel(labelValueId: '5', path: ['상황', '특이사항 없음']),
        ],
      );
      expect(titled.displayTitle, '제목');
      const autoWithLabel = ScreenComment(
        commentId: '318',
        body: '용접 아크가 안정적',
        sttLabel: '없음',
        labels: [
          ScreenCommentLabel(
            labelValueId: '528',
            path: ['상황', '이상 유형', '특이사항 없음'],
          ),
        ],
      );
      expect(autoWithLabel.displayTitle, '상황 > 이상 유형 > 특이사항 없음');
      const withBody = ScreenComment(
        commentId: '1',
        body: '첫 줄\n둘째 줄',
        sttLabel: '없음',
      );
      expect(withBody.displayTitle, '첫 줄');
      const bodyWithLabel = ScreenComment(
        commentId: '4',
        body: '사람 본문',
        sttLabel: '없음',
        labels: [
          ScreenCommentLabel(labelValueId: '5', path: ['상황', '특이사항 없음']),
        ],
      );
      expect(bodyWithLabel.displayTitle, '상황 > 특이사항 없음');
      const twoLabels = ScreenComment(
        commentId: '5',
        body: '사람 본문',
        sttLabel: '없음',
        labels: [
          ScreenCommentLabel(
            labelValueId: '182',
            path: ['판단', '명장 판단', '정상(NORMAL)'],
          ),
          ScreenCommentLabel(labelValueId: '89', path: ['코멘트']),
          ScreenCommentLabel(labelValueId: '300'),
        ],
      );
      expect(twoLabels.displayTitle, '판단 > 명장 판단 > 정상(NORMAL) · 코멘트 · #300');
      const empty = ScreenComment(commentId: '7', body: '', sttLabel: '없음');
      expect(empty.displayTitle, '코멘트 #7');
      final deleted = ScreenComment(
        commentId: '8',
        body: '본문',
        sttLabel: '없음',
        deletedAt: DateTime(2026),
      );
      expect(deleted.displayTitle, '삭제된 코멘트');
    },
  );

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

  test(
    'comment board marks keep range points for ruler flags and skip without range',
    () {
      final marks = commentBoardMarksFromComments(const [
        ScreenComment(
          commentId: '10',
          body: '점',
          sttLabel: '없음',
          playClipId: '18664',
          playheadNs: 5000000000,
          createdByDisplayName: 'admin',
          origin: ScreenCommentOrigin.manual,
        ),
        ScreenComment(commentId: '11', body: '범위 없음', sttLabel: '없음'),
        ScreenComment(
          commentId: '12',
          body: 'AI',
          sttLabel: '없음',
          playClipId: '18664',
          playheadNs: 6000000000,
          origin: ScreenCommentOrigin.auto,
        ),
        ScreenComment(
          commentId: '13',
          body: 'AI 수정',
          sttLabel: '없음',
          playClipId: '18664',
          playheadNs: 7000000000,
          origin: ScreenCommentOrigin.auto,
          updatedByAccountId: 9,
        ),
      ]);
      expect(marks, hasLength(3));
      expect(marks[0].commentId, '10');
      expect(marks[0].clipId, '18664');
      expect(marks[0].startSeconds, 5);
      expect(marks[0].endSeconds, 5);
      expect(marks[0].hasRange, isFalse);
      expect(marks[0].originDisplayLabel, '사람');
      expect(marks[0].tooltipText, contains('코멘트 10'));
      expect(marks[0].tooltipText, contains('클립 18664'));
      expect(marks[0].tooltipText, contains('작성자 admin'));
      expect(marks[1].originDisplayLabel, 'AI');
      expect(marks[2].originDisplayLabel, 'AI · 사람 수정');
    },
  );

  test('comment board marks emit one mark per placement with range', () {
    final marks = commentBoardMarksFromComments(const [
      ScreenComment(
        commentId: '318',
        body: '',
        sttLabel: '없음',
        origin: ScreenCommentOrigin.auto,
        labels: [
          ScreenCommentLabel(
            labelValueId: '528',
            path: ['상황', '이상 유형', '특이사항 없음'],
          ),
        ],
        placements: [
          ScreenCommentPlacement(
            clipId: '19290',
            trackId: '5974',
            timelineStartNs: 82162000000,
            timelineEndNs: 92433000000,
          ),
          ScreenCommentPlacement(
            clipId: '19300',
            trackId: '5975',
            timelineStartNs: 82162000000,
            timelineEndNs: 82162000000,
          ),
        ],
      ),
    ]);
    expect(marks, hasLength(2));
    expect(marks[0].commentId, '318');
    expect(marks[0].clipId, '19290');
    expect(marks[0].labelText, '상황 › 이상 유형 › 특이사항 없음');
    expect(marks[0].startSeconds, closeTo(82.162, 0.001));
    expect(marks[0].endSeconds, closeTo(92.433, 0.001));
    expect(marks[0].hasRange, isTrue);
    expect(marks[0].tooltipText, contains('라벨 상황 › 이상 유형 › 특이사항 없음'));
    expect(marks[0].tooltipText, contains('코멘트 318'));
    expect(marks[0].tooltipText, contains('구간'));
    expect(marks[0].tooltipText, contains('클립 19290'));
    expect(marks[1].clipId, '19300');
    expect(marks[1].hasRange, isFalse);
  });

  test(
    'comment board marks drop duplicate placements for same comment range',
    () {
      final marks = commentBoardMarksFromComments(const [
        ScreenComment(
          commentId: '318',
          body: '',
          sttLabel: '없음',
          placements: [
            ScreenCommentPlacement(
              clipId: '19290',
              trackId: '5974',
              timelineStartNs: 82162000000,
              timelineEndNs: 92433000000,
            ),
            ScreenCommentPlacement(
              clipId: '19290',
              trackId: '5974',
              timelineStartNs: 82162000000,
              timelineEndNs: 92433000000,
            ),
          ],
        ),
      ]);
      expect(marks, hasLength(1));
      expect(marks.single.commentId, '318');
      expect(marks.single.clipId, '19290');
    },
  );

  test(
    'comment board mark tooltip uses empty body and omits empty clip author',
    () {
      expect(
        commentBoardMarkTooltipText(
          body: '  ',
          startSeconds: 65,
          commentId: '9',
        ),
        '라벨 라벨 없음\n코멘트 9\n시각 00:01:05',
      );
      expect(
        commentBoardMarkTooltipText(
          body: '구간',
          startSeconds: 82,
          endSeconds: 92,
          clipId: '19290',
          commentId: '318',
          labelText: '상황 › 특이사항 없음',
        ),
        '라벨 상황 › 특이사항 없음\n'
        '코멘트 318\n'
        '구간 00:01:22 ~ 00:01:32\n'
        '클립 19290\n'
        '내용 구간',
      );
    },
  );

  test('identical clip ranges collapse to one draw group', () {
    final groups = groupCommentBoardMarksForClip(
      clipId: '19290',
      marks: const [
        CommentBoardMark(
          commentId: 'a',
          startSeconds: 0,
          endSeconds: 10,
          clipId: '19290',
          labelText: '라벨A',
          tooltipRows: [
            CommentBoardTooltipRow(label: '라벨', value: '라벨A'),
            CommentBoardTooltipRow(label: '코멘트', value: 'a'),
          ],
          tooltipText: '라벨 라벨A\n코멘트 a',
        ),
        CommentBoardMark(
          commentId: 'b',
          startSeconds: 0,
          endSeconds: 10,
          clipId: '19290',
          labelText: '라벨B',
          tooltipRows: [
            CommentBoardTooltipRow(label: '라벨', value: '라벨B'),
            CommentBoardTooltipRow(label: '코멘트', value: 'b'),
          ],
          tooltipText: '라벨 라벨B\n코멘트 b',
        ),
        CommentBoardMark(
          commentId: 'a',
          startSeconds: 0,
          endSeconds: 10,
          clipId: '19290',
          labelText: '라벨A-중복',
          tooltipText: '중복 a',
        ),
        CommentBoardMark(
          commentId: 'c',
          startSeconds: 10,
          endSeconds: 20,
          clipId: '19290',
          tooltipText: '셋',
        ),
        CommentBoardMark(
          commentId: 'd',
          startSeconds: 0,
          endSeconds: 10,
          clipId: 'other',
          tooltipText: '다른 클립',
        ),
      ],
    );
    expect(groups, hasLength(2));
    expect(groups[0].count, 2);
    expect(groups[0].primary.commentId, 'a');
    expect(groups[0].commentIds, ['a', 'b']);
    expect(groups[0].containsCommentId('b'), isTrue);
    expect(groups[0].markForSelection('b').commentId, 'b');
    expect(
      groups[0].tooltipRowsForSelection('b').map((row) => row.label),
      isNot(contains('건수')),
    );
    expect(groups[0].tooltipRowsForSelection('b').first.value, '라벨B');
    expect(groups[1].count, 1);
    expect(groups[1].primary.startSeconds, 10);
  });

  test('comment lane extras grow with identical range stack', () {
    final marks = const [
      CommentBoardMark(
        commentId: 'a',
        startSeconds: 0,
        endSeconds: 10,
        clipId: '19290',
      ),
      CommentBoardMark(
        commentId: 'b',
        startSeconds: 0,
        endSeconds: 10,
        clipId: '19290',
      ),
      CommentBoardMark(
        commentId: 'c',
        startSeconds: 10,
        endSeconds: 20,
        clipId: '19290',
      ),
    ];
    expect(
      maxIdenticalRangeCommentCountForClip(clipId: '19290', marks: marks),
      2,
    );
    final extras = commentBoardLaneExtras(
      laneCount: 2,
      clipLaneById: const {'19290': 0, 'other': 1},
      marks: marks,
    );
    expect(extras, [COMMENT_BOARD_MARK_STACK_STEP, 0]);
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
    'uploaded recording attaches assets to pending comment without timeline placement',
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
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        jobId: '128',
        onUploaded: () async {},
        onRecordingPlaced:
            ({required String assetId, required bool isVideo}) async {},
        capturesScreenComment: true,
        takeScreenCommentContext: () => context,
      );
      viewModel.pendingCommentId = '99';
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

      expect(upload.createCount, 0);
      expect(viewModel.pendingCommentId, isEmpty);
      expect(viewModel.noticeText, contains('코멘트에 올렸습니다'));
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
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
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
      deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
      jobId: '128',
      passId: '9',
      onUploaded: () async {},
      onRecordingPlaced:
          ({required String assetId, required bool isVideo}) async {},
      capturesScreenComment: true,
      takeScreenCommentContext: () => context,
    );
    viewModel.pendingCommentId = '99';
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
    expect(viewModel.pendingCommentId, isEmpty);
  });

  test(
    'blocks upload until pending comment exists and retries connection',
    () async {
      final upload = _CommentUpload();
      final camera = _IdleCamera();
      var openedCommentId = '';
      final viewModel = CameraRecordingViewModel(
        prepareCameraRecordingUseCase: PrepareCameraRecordingUseCase(camera),
        startCameraRecordingUseCase: StartCameraRecordingUseCase(camera),
        stopCameraRecordingUseCase: StopCameraRecordingUseCase(camera),
        releaseCameraRecordingUseCase: ReleaseCameraRecordingUseCase(camera),
        readCameraPreviewHandleUseCase: ReadCameraPreviewHandleUseCase(camera),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        jobId: '128',
        onUploaded: () async {},
        onRecordingPlaced:
            ({required String assetId, required bool isVideo}) async {},
        capturesScreenComment: true,
        onPendingCommentCreated: (id) => openedCommentId = id,
      );
      viewModel.phase = CameraRecordingPhase.stopped;
      viewModel.recording = CameraRecording(
        recordedAt: DateTime.utc(2026, 12, 10),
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

      expect(viewModel.canUpload, isFalse);
      expect(viewModel.canRetryPendingComment, isTrue);

      await viewModel.didTapRetryPendingComment();

      expect(upload.createCount, 1);
      expect(viewModel.pendingCommentId, '1');
      expect(openedCommentId, '1');
      expect(viewModel.canUpload, isTrue);
      expect(viewModel.canRetryPendingComment, isFalse);
    },
  );

  test(
    'abandoning upload keeps pending comment if written and deletes if empty',
    () async {
      final upload = _CommentUpload();
      final camera = _IdleCamera();
      var hasContent = true;
      var closedCommentId = '';
      final viewModel = CameraRecordingViewModel(
        prepareCameraRecordingUseCase: PrepareCameraRecordingUseCase(camera),
        startCameraRecordingUseCase: StartCameraRecordingUseCase(camera),
        stopCameraRecordingUseCase: StopCameraRecordingUseCase(camera),
        releaseCameraRecordingUseCase: ReleaseCameraRecordingUseCase(camera),
        readCameraPreviewHandleUseCase: ReadCameraPreviewHandleUseCase(camera),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        jobId: '128',
        onUploaded: () async {},
        onRecordingPlaced:
            ({required String assetId, required bool isVideo}) async {},
        capturesScreenComment: true,
        hasCommentContent: (_) => hasContent,
        onPendingCommentFinished: (id) => closedCommentId = id,
      );

      viewModel.pendingCommentId = '42';
      await viewModel.didAbandonUploadDialog();
      expect(upload.deletedCommentId, isEmpty);
      expect(closedCommentId, isEmpty);

      hasContent = false;
      viewModel.pendingCommentId = '43';
      await viewModel.didAbandonUploadDialog();
      expect(upload.deletedCommentId, '43');
      expect(closedCommentId, '43');
    },
  );

  test(
    'reopening an open compose overlay keeps the draft and shares the result',
    () async {
      final session = ScreenCommentSession();
      final first = session.openCommentOverlay();
      session.didChangeCommentDraft('두 클립 비교');
      final token = session.commentSessionToken;

      final second = session.openCommentOverlay();

      expect(session.isCommentOpen, isTrue);
      expect(session.commentDraftBody, '두 클립 비교');
      expect(session.commentSessionToken, token);
      session.closeCommentOverlay(didSave: true);
      expect(await first, isTrue);
      expect(await second, isTrue);
    },
  );

  test(
    'session manages floating comment overlay move, resize, and completion',
    () async {
      final session = ScreenCommentSession();
      final future = session.openCommentOverlay();
      expect(session.isCommentOpen, isTrue);
      expect(session.activeCommentId, isEmpty);

      final startX = session.commentOffsetX;
      final startWidth = session.commentWidth;
      session.didMoveComment(20, 15);
      session.didResizeComment(50, 40);
      expect(session.commentOffsetX, startX + 20);
      expect(session.commentWidth, startWidth + 50);

      session.closeCommentOverlay(didSave: true);
      expect(await future, isTrue);
      expect(session.isCommentOpen, isFalse);

      session.openCommentForRecording(commentId: '77');
      expect(session.isCommentOpen, isTrue);
      expect(session.activeCommentId, '77');
      expect(session.hasCommentContentFor('77'), isFalse);

      session.didChangeCommentDraft('녹화 중 메모');
      expect(session.hasCommentContentFor('77'), isTrue);
      expect(session.unsavedCommentDraftFor('77'), '녹화 중 메모');

      session.closeCommentForRecording('77');
      expect(session.isCommentOpen, isFalse);
    },
  );

  test(
    'save updates that comment body and delete removes only the comment',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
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

  test(
    'clipRangeCommentTarget makes a range, clamps it, and fixes reversed order',
    () {
      final inside = clipRangeCommentTarget(
        clipId: '501',
        seconds: 6.0,
        endSeconds: 8.5,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
      );
      expect(inside.kind, ScreenCommentTargetKind.clipRange);
      expect(inside.startNs, 6000000000);
      expect(inside.endNs, 8500000000);

      final reversedAndOutside = clipRangeCommentTarget(
        clipId: '501',
        seconds: 12.0,
        endSeconds: 3.0,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
      );
      expect(reversedAndOutside.startNs, 5000000000);
      expect(reversedAndOutside.endNs, 10000000000);

      final otherRange = clipRangeCommentTarget(
        clipId: '501',
        seconds: 6.0,
        endSeconds: 7.0,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
      );
      expect(inside.sameAs(otherRange), isFalse);
      expect(
        inside.sameAs(
          clipRangeCommentTarget(
            clipId: '501',
            seconds: 8.5,
            endSeconds: 6.0,
            clipStartNs: '5000000000',
            clipEndNs: '10000000000',
          ),
        ),
        isTrue,
      );
    },
  );

  test(
    'stage bbox clipRangeCommentTarget clamps timestamp and sends locator',
    () async {
      final upload = _CommentUpload();
      final locator = <String, Object?>{
        'x': 0.1,
        'y': 0.2,
        'width': 0.3,
        'height': 0.4,
      };
      final clampedBefore = clipRangeCommentTarget(
        clipId: '501',
        seconds: 1.0,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
        locator: locator,
      );
      final clampedAfter = clipRangeCommentTarget(
        clipId: '501',
        seconds: 15.0,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
        locator: locator,
      );
      final inRange = clipRangeCommentTarget(
        clipId: '501',
        seconds: 7.5,
        clipStartNs: '5000000000',
        clipEndNs: '10000000000',
        locator: locator,
      );

      expect(clampedBefore.startNs, 5000000000);
      expect(clampedBefore.endNs, 5000000000);
      expect(clampedAfter.startNs, 10000000000);
      expect(clampedAfter.endNs, 10000000000);
      expect(inRange.kind, ScreenCommentTargetKind.clipRange);
      expect(inRange.clipId, '501');
      expect(inRange.startNs, 7500000000);
      expect(inRange.endNs, 7500000000);
      expect(inRange.locator, locator);

      await CreateScreenCommentUseCase(upload).execute(
        jobId: '128',
        body: '스패터 확인',
        startedAt: DateTime.utc(2026, 12, 9),
        targets: [inRange],
      );

      expect(upload.createdTargets, hasLength(2));
      expect(upload.createdTargets.first.clipId, '501');
      expect(upload.createdTargets.first.startNs, 7500000000);
      expect(upload.createdTargets.first.endNs, 7500000000);
      expect(upload.createdTargets.first.locator, locator);
      expect(upload.createdTargets.last.kind, ScreenCommentTargetKind.job);
      expect(upload.createdTargets.last.jobId, '128');
    },
  );

  test(
    'stageCommentBoxesFromComments maps server asset.locator by clip and time',
    () {
      const comments = [
        ScreenComment(
          commentId: '10',
          body: '박스 코멘트',
          sttLabel: '',
          targets: [
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '900',
              startNs: 2000000000,
              endNs: 2000000000,
              locator: {'x': 0.25, 'y': 0.3, 'width': 0.2, 'height': 0.15},
            ),
          ],
          placements: [
            ScreenCommentPlacement(
              clipId: '501',
              trackId: '1',
              timelineStartNs: 7000000000,
              timelineEndNs: 7000000000,
            ),
          ],
        ),
        ScreenComment(
          commentId: '11',
          body: '다른 클립 박스',
          sttLabel: '',
          targets: [
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '901',
              locator: {'x': 0.1, 'y': 0.1, 'width': 0.2, 'height': 0.2},
            ),
          ],
          placements: [
            ScreenCommentPlacement(
              clipId: '999',
              trackId: '2',
              timelineStartNs: 7000000000,
              timelineEndNs: 7000000000,
            ),
          ],
        ),
      ];

      // 클립 501은 타임라인 5초에서 시작하므로 파일 2초 = 타임라인 7초.
      final clip501 = _stageClip(
        clipId: '501',
        assetId: '900',
        startNs: 5000000000,
        endNs: 15000000000,
      );
      final atSeven = stageCommentBoxesFromComments(
        comments: comments,
        clip: clip501,
        playheadSeconds: 7.5,
      );
      expect(atSeven, hasLength(1));
      expect(atSeven.single.left, 0.25);
      expect(atSeven.single.top, 0.3);
      expect(atSeven.single.width, 0.2);
      expect(atSeven.single.height, 0.15);
      expect(atSeven.single.playheadSeconds, 7.0);

      final farAway = stageCommentBoxesFromComments(
        comments: comments,
        clip: clip501,
        playheadSeconds: 12.0,
      );
      expect(farAway, isEmpty);

      // clip 501 placement가 없는 코멘트(11)는 같은 playhead여도 제외.
      final onlyClip501 = stageCommentBoxesFromComments(
        comments: comments,
        clip: clip501,
        playheadSeconds: 7.0,
      );
      expect(onlyClip501.map((b) => b.commentId), ['10']);
    },
  );

  test('stageCommentBoxesFromComments maps every locator on one comment', () {
    const comments = [
      ScreenComment(
        commentId: '12',
        body: '박스 둘',
        sttLabel: '',
        targets: [
          ScreenCommentTarget(
            kind: ScreenCommentTargetKind.asset,
            assetId: '900',
            startNs: 7000000000,
            endNs: 7000000000,
            locator: {'x': 0.1, 'y': 0.1, 'width': 0.2, 'height': 0.2},
          ),
          ScreenCommentTarget(
            kind: ScreenCommentTargetKind.asset,
            assetId: '900',
            startNs: 7000000000,
            endNs: 7000000000,
            locator: {'x': 0.6, 'y': 0.6, 'width': 0.2, 'height': 0.2},
          ),
        ],
        placements: [
          ScreenCommentPlacement(
            clipId: '501',
            trackId: '1',
            timelineStartNs: 7000000000,
            timelineEndNs: 7000000000,
          ),
        ],
      ),
    ];

    final boxes = stageCommentBoxesFromComments(
      comments: comments,
      clip: _stageClip(
        clipId: '501',
        assetId: '900',
        startNs: 0,
        endNs: 15000000000,
      ),
      playheadSeconds: 7.0,
    );
    expect(boxes, hasLength(2));
    expect(boxes[0].left, 0.1);
    expect(boxes[1].left, 0.6);
    expect(boxes.map((box) => box.commentId), ['12', '12']);
  });

  test(
    'stageCommentBoxesFromComments shows each locator only at its own time',
    () {
      // 작업 1459 코멘트 378 배치(ListComments includePlacements).
      const comments = [
        ScreenComment(
          commentId: '378',
          body: 'N개 대상',
          sttLabel: '',
          targets: [
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '25885',
              startNs: 1149000000,
              endNs: 1149000000,
              locator: {'x': 0.13, 'y': 0.27, 'width': 0.12, 'height': 0.36},
            ),
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '25885',
              startNs: 9894807434,
              endNs: 9894807434,
              locator: {'x': 0.32, 'y': 0.23, 'width': 0.2, 'height': 0.37},
            ),
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '25887',
              startNs: 9894807434,
              endNs: 9894807434,
            ),
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.asset,
              assetId: '25885',
              startNs: 9894807434,
              endNs: 9894807434,
              locator: {'x': 0.69, 'y': 0.31, 'width': 0.11, 'height': 0.35},
            ),
            ScreenCommentTarget(
              kind: ScreenCommentTargetKind.job,
              jobId: '1459',
              jobWhole: true,
            ),
          ],
          placements: [
            ScreenCommentPlacement(
              clipId: '19237',
              trackId: '5958',
              timelineStartNs: 1149000000,
              timelineEndNs: 1149000000,
            ),
            ScreenCommentPlacement(
              clipId: '19237',
              trackId: '5958',
              timelineStartNs: 9894807434,
              timelineEndNs: 9894807434,
            ),
            ScreenCommentPlacement(
              clipId: '19239',
              trackId: '5960',
              timelineStartNs: 9894807434,
              timelineEndNs: 9894807434,
            ),
            ScreenCommentPlacement(
              clipId: '19237',
              trackId: '5958',
              timelineStartNs: 9894807434,
              timelineEndNs: 9894807434,
            ),
          ],
        ),
      ];
      final depthSide = _stageClip(
        clipId: '19237',
        assetId: '25885',
        startNs: 0,
        endNs: 117000000000,
      );
      final headCam = _stageClip(
        clipId: '19239',
        assetId: '25887',
        startNs: 0,
        endNs: 117000000000,
      );

      final atFirst = stageCommentBoxesFromComments(
        comments: comments,
        clip: depthSide,
        playheadSeconds: 1.149,
      );
      expect(atFirst.map((box) => box.left), [0.13]);
      expect(atFirst.single.playheadSeconds, closeTo(1.149, 1e-6));

      final atLater = stageCommentBoxesFromComments(
        comments: comments,
        clip: depthSide,
        playheadSeconds: 9.9,
      );
      expect(atLater.map((box) => box.left), [0.32, 0.69]);

      final between = stageCommentBoxesFromComments(
        comments: comments,
        clip: depthSide,
        playheadSeconds: 5.0,
      );
      expect(between, isEmpty);

      final onHeadCam = stageCommentBoxesFromComments(
        comments: comments,
        clip: headCam,
        playheadSeconds: 9.9,
      );
      expect(onHeadCam, isEmpty);
    },
  );

  test(
    'reply updateBody and deleteComment reload replies for parentCommentId',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(jobId: '128'),
      );

      await viewModel.loadComments();
      await viewModel.createReply(parentCommentId: '1', body: '새 답글');
      expect(upload.createdJobId, isEmpty);
      expect(upload.createdParentCommentId, '1');
      expect(upload.createdBody, '새 답글');

      await viewModel.updateBody(
        commentId: '1',
        body: '고친 답글',
        parentCommentId: '1',
      );

      expect(upload.updatedCommentId, '1');
      expect(upload.updatedBody, '고친 답글');
      expect(viewModel.repliesFor('1'), hasLength(1));
      expect(viewModel.repliesFor('1').single.body, '고친 답글');

      await viewModel.deleteComment(commentId: '1', parentCommentId: '1');

      expect(upload.deletedCommentId, '1');
      expect(viewModel.repliesFor('1'), isEmpty);
    },
  );

  test('GetComment maps body, title, labels, and sources', () async {
    final repository = RemoteAssetUploadRepository(
      _CommentDataSource(
        comment_pb.Comment(
          commentId: Int64(5),
          body: '첫 줄\n둘째 줄',
          title: '제목',
          labels: [
            comment_pb.CommentLabel(
              labelValueId: Int64(11),
              path: ['상황', '정상'],
            ),
            comment_pb.CommentLabel(
              labelValueId: Int64(12),
              path: ['공정', '용접'],
            ),
          ],
          sources: [
            comment_pb.CommentSource(
              kind: comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_VIDEO,
              assetId: Int64(21),
            ),
            comment_pb.CommentSource(
              kind: comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_STT,
              assetId: Int64(31),
              fromAssetId: Int64(21),
              run: run_pb.Run(
                runId: Int64(41),
                status: run_enum.RunStatus.RUN_STATUS_SUCCEEDED,
              ),
            ),
            comment_pb.CommentSource(
              kind: comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_AUDIO,
              assetId: Int64(22),
            ),
            comment_pb.CommentSource(
              kind: comment_enum.CommentSourceKind.COMMENT_SOURCE_KIND_STT,
              fromAssetId: Int64(22),
              run: run_pb.Run(
                runId: Int64(42),
                status: run_enum.RunStatus.RUN_STATUS_RUNNING,
              ),
            ),
          ],
        ),
      ),
    );

    final comment = (await repository.getScreenComment(commentId: '5'))!;

    expect(comment.body, '첫 줄\n둘째 줄');
    expect(comment.title, '제목');
    expect(comment.displayTitle, '제목');
    expect(comment.labelValueIds, ['11', '12']);
    expect(comment.labelLeafsDisplay, '정상 · 용접');
    expect(comment.sources.map((source) => source.kind), [
      ScreenCommentSourceKind.video,
      ScreenCommentSourceKind.stt,
      ScreenCommentSourceKind.audio,
      ScreenCommentSourceKind.stt,
    ]);
    expect(comment.sttLabel, '처리 중');
    expect(comment.isSttInProgress, isTrue);
    expect(comment.videoAssetId, '21');
    expect(comment.audioAssetId, '22');
    expect(comment.subtitleAssetId, '31');
  });

  test('replacePrimaryLabelValueId swaps the first label and keeps others', () {
    expect(replacePrimaryLabelValueId(const [], 'x'), ['x']);
    expect(replacePrimaryLabelValueId(const ['a', 'b'], 'x'), ['x', 'b']);
    expect(replacePrimaryLabelValueId(const ['a', 'b'], ''), ['b']);
    expect(replacePrimaryLabelValueId(const ['a', 'b'], 'b'), ['b']);
  });

  testWidgets('ScreenCommentLabelPicker shows every label and removes one', (
    tester,
  ) async {
    List<String>? changed;
    await tester.pumpWidget(
      fluent.FluentApp(
        home: fluent.ScaffoldPage(
          content: ScreenCommentLabelPicker(
            labelOptions: const [
              (node: LabelNode(valueId: '216', name: '기공'), path: '결함 > 기공'),
              (node: LabelNode(valueId: '182', name: '정상'), path: '정상'),
              (node: LabelNode(valueId: '300', name: '균열'), path: '결함 > 균열'),
            ],
            labelValueIds: const ['216', '182'],
            labelValueIdsChangeHandler: (ids) => changed = ids,
          ),
        ),
      ),
    );

    expect(find.text('결함 > 기공'), findsOneWidget);
    expect(find.text('정상'), findsOneWidget);
    expect(find.text('결함 > 균열'), findsNothing);

    await tester.tap(find.byIcon(fluent.FluentIcons.chrome_close).first);
    await tester.pumpAndSettle();
    expect(changed, ['182']);
  });

  test('create allows video-only source and rejects reply title', () async {
    final upload = _CommentUpload();
    await CreateScreenCommentUseCase(upload).execute(
      jobId: '10',
      sourceAssetIds: const ['55'],
      startedAt: DateTime.utc(2026, 12, 24),
      context: const [
        {'screen': 'multimodal'},
      ],
    );
    expect(upload.createdSourceAssetIds, ['55']);

    expect(
      () => CreateScreenCommentUseCase(
        upload,
      ).execute(parentCommentId: '1', title: '제목', body: '답글'),
      throwsA(isA<AssetUploadException>()),
    );
  });

  test('update passes body mask unchanged', () async {
    final upload = _CommentUpload();
    await UpdateScreenCommentUseCase(
      upload,
    ).execute(commentId: '1', body: '고친 글', updateMask: const ['body']);
    expect(upload.updatedMask, ['body']);
  });

  test('updateBody omits body from mask while STT is running', () async {
    final upload = _CommentUpload();
    final viewModel = ScreenCommentListViewModel(
      listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
      createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
      updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
      deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
      args: const ScreenCommentListArgs(jobId: '128'),
    );
    await viewModel.updateBody(
      commentId: '1',
      body: '받아쓰는 중',
      labelValueIds: const ['9', '10'],
      isSttInProgress: true,
    );
    expect(upload.updatedMask, ['label_value_ids']);
  });

  test('AppRouteState parses and serializes /comments/:commentId', () {
    final list = AppRouteState.tryParse(Uri.parse('/comments'));
    expect(list?.pane, AppPane.comments);
    expect(list?.lookupDetailId, isEmpty);
    expect(list?.toLocation(), '/comments');

    final detail = AppRouteState.tryParse(Uri.parse('/comments/42'));
    expect(detail?.pane, AppPane.comments);
    expect(detail?.lookupDetailId, '42');
    expect(detail?.toLocation(), '/comments/42');
  });

  test(
    'ScreenCommentListViewModel avoids duplicate listAll ListComments calls',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(listAll: true),
      );

      await Future.wait([viewModel.loadComments(), viewModel.loadComments()]);
      expect(upload.listAllCount, 1);

      await viewModel.createReply(parentCommentId: '1', body: '답글');
      expect(upload.listAllCount, 1);

      await viewModel.updateBody(
        commentId: '2',
        body: '답글 수정',
        parentCommentId: '1',
      );
      expect(upload.listAllCount, 1);

      await viewModel.deleteComment(commentId: '2', parentCommentId: '1');
      expect(upload.listAllCount, 1);

      await viewModel.deleteComments(commentIds: const ['1', '2']);
      expect(upload.listAllCount, 2);
    },
  );

  test(
    'ScreenCommentListViewModel caches replies and refreshes single comment via GetComment',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        getScreenCommentUseCase: GetScreenCommentUseCase(upload),
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(jobId: '1460'),
      );

      await viewModel.loadComments();
      await viewModel.loadReplies(parentCommentId: '1');
      await viewModel.loadReplies(parentCommentId: '1');
      expect(upload.replyListCount, 1);

      await viewModel.loadReplies(parentCommentId: '1', force: true);
      expect(upload.replyListCount, 2);

      await viewModel.createReply(parentCommentId: '1', body: '새 답글');
      expect(upload.replyListCount, 3);
      expect(upload.getCommentCount, 1);
    },
  );

  test(
    'ScreenCommentListViewModel keeps loaded replies after reloading comments',
    () async {
      final upload = _CommentUpload();
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(jobId: '1460'),
      );

      await viewModel.loadComments();
      await viewModel.loadReplies(parentCommentId: '1');
      expect(upload.replyListCount, 1);

      await viewModel.loadComments();
      expect(viewModel.repliesFor('1'), isNotEmpty);
      expect(upload.replyListCount, 2);
    },
  );

  test(
    'commentRelationLinksFromComments extracts clip-to-clip links from targets',
    () {
      final links = commentRelationLinksFromComments([
        ScreenComment(
          commentId: '72',
          body: 'clip A ↔ clip B',
          sttLabel: '없음',
          targets: [
            ScreenCommentTarget.clipWhole(clipId: '19288'),
            ScreenCommentTarget.clipWhole(clipId: '19289'),
          ],
        ),
        ScreenComment(
          commentId: '73',
          body: '단일 대상',
          sttLabel: '없음',
          targets: [ScreenCommentTarget.clipWhole(clipId: '19288')],
        ),
        ScreenComment(
          commentId: '74',
          body: '삭제된 관계',
          sttLabel: '없음',
          deletedAt: DateTime(2026, 12, 9),
          targets: [
            ScreenCommentTarget.clipWhole(clipId: '19288'),
            ScreenCommentTarget.clipWhole(clipId: '19289'),
          ],
        ),
      ]);

      expect(links, hasLength(1));
      expect(links.single.commentId, '72');
      expect(links.single.fromClipId, '19288');
      expect(links.single.toClipId, '19289');
    },
  );

  test(
    'ScreenCommentListViewModel listAll paginates with nextPageToken and totalCount',
    () async {
      final upload = _CommentUpload()
        ..pagedItemsByToken[''] = const LookupPage<ScreenComment>(
          items: [ScreenComment(commentId: '1', body: '첫 번째', sttLabel: '없음')],
          nextPageToken: '50',
          totalCount: 2,
        )
        ..pagedItemsByToken['50'] = const LookupPage<ScreenComment>(
          items: [ScreenComment(commentId: '2', body: '두 번째', sttLabel: '없음')],
          nextPageToken: '',
          totalCount: 2,
        );
      final viewModel = ScreenCommentListViewModel(
        listScreenCommentsUseCase: ListScreenCommentsUseCase(upload),
        createScreenCommentUseCase: CreateScreenCommentUseCase(upload),
        updateScreenCommentUseCase: UpdateScreenCommentUseCase(upload),
        deleteScreenCommentUseCase: DeleteScreenCommentUseCase(upload),
        args: const ScreenCommentListArgs(listAll: true),
      );

      await viewModel.loadComments();
      expect(viewModel.totalCount, 2);
      expect(viewModel.hasMore, isTrue);
      expect(viewModel.comments.map((c) => c.commentId), ['1']);

      await viewModel.didScrollNearEnd();
      expect(viewModel.totalCount, 2);
      expect(viewModel.hasMore, isFalse);
      expect(viewModel.comments.map((c) => c.commentId), ['1', '2']);
    },
  );
}

class _CommentUpload implements AssetUploadRepository {
  int createCount = 0;
  int listAllCount = 0;
  int replyListCount = 0;
  int getCommentCount = 0;
  List<Map<String, Object?>> createdContext = const [];
  List<ScreenCommentTarget> createdTargets = const [];
  List<String> createdSourceAssetIds = const [];
  String createdTitle = '';
  String createdBody = '';
  String createdJobId = '';
  String createdParentCommentId = '';
  String createdPassId = '';
  List<String> createdLabelValueIds = const [];
  DateTime? createdStartedAt;
  String updatedCommentId = '';
  String updatedBody = '';
  List<String> updatedMask = const [];
  String deletedCommentId = '';
  int deleteCount = 0;
  List<ScreenComment> stored = const [
    ScreenComment(commentId: '1', body: '설명', sttLabel: '처리 중'),
  ];

  @override
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    List<String> sourceAssetIds = const [],
    String title = '',
    String body = '',
    DateTime? startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    String parentCommentId = '',
    List<String> labelValueIds = const [],
    String authorAccountId = '',
  }) async {
    createCount += 1;
    createdSourceAssetIds = sourceAssetIds;
    createdTitle = title;
    createdBody = body;
    createdJobId = jobId;
    createdParentCommentId = parentCommentId;
    createdPassId = passId;
    createdContext = context;
    createdTargets = targets;
    createdLabelValueIds = labelValueIds;
    createdStartedAt = startedAt;
    return ScreenComment(
      commentId: '1',
      body: body,
      sttLabel: '처리 중',
      targets: targets,
      startedAt: startedAt,
      labels: [
        for (final id in labelValueIds) ScreenCommentLabel(labelValueId: id),
      ],
    );
  }

  @override
  Future<ScreenComment?> getScreenComment({required String commentId}) async {
    getCommentCount += 1;
    for (final comment in stored) {
      if (comment.commentId == commentId) {
        return comment;
      }
    }
    return null;
  }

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
  }) async {
    final items = await listScreenComments(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
      passId: passId,
      clipId: clipId,
      onTimeline: onTimeline,
      includePlacements: includePlacements,
      includePending: includePending,
      assetStartNs: assetStartNs,
      assetEndNs: assetEndNs,
    );
    if (pagedItemsByToken.isNotEmpty) {
      return pagedItemsByToken[pageToken] ??
          const LookupPage<ScreenComment>(items: [], nextPageToken: '');
    }
    return LookupPage<ScreenComment>(
      items: items,
      nextPageToken: '',
      totalCount: items.length,
    );
  }

  final Map<String, LookupPage<ScreenComment>> pagedItemsByToken = {};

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
    if (jobId.isEmpty &&
        assetId.isEmpty &&
        commentId.isEmpty &&
        passId.isEmpty &&
        clipId.isEmpty) {
      listAllCount += 1;
    }
    if (commentId.isNotEmpty) {
      replyListCount += 1;
    }
    return stored;
  }

  @override
  Future<ScreenComment> updateScreenComment({
    required String commentId,
    String? title,
    String? body,
    List<ScreenCommentTarget>? targets,
    List<String>? labelValueIds,
    List<Map<String, Object?>>? context,
    String? authorAccountId,
    List<String> updateMask = const [],
  }) async {
    updatedCommentId = commentId;
    updatedMask = updateMask;
    final nextBody = (body ?? updatedBody).trim();
    updatedBody = nextBody;
    final next = ScreenComment(
      commentId: commentId,
      body: nextBody,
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
    String commentId = '',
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
    String commentId = '',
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
    String commentId = '',
    void Function(double)? onProgress,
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

class _CommentDataSource extends MediaTagDataSource {
  _CommentDataSource(comment_pb.Comment comment)
    : _commentService = CommentServiceClient(_CommentTransport(comment)),
      super(baseUrl: 'http://media.example/api/');

  final CommentServiceClient _commentService;

  @override
  CommentServiceClient get commentService => _commentService;
}

class _CommentTransport implements connect.Transport {
  _CommentTransport(this.comment);

  final comment_pb.Comment comment;

  @override
  Future<connect.UnaryResponse<I, O>> unary<I extends Object, O extends Object>(
    connect.Spec<I, O> spec,
    I input, [
    connect.CallOptions? options,
  ]) async {
    return connect.UnaryResponse(
      spec,
      connect.Headers(),
      comment_pb.GetCommentResponse(comment: comment) as O,
      connect.Headers(),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
