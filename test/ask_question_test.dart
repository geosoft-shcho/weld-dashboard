import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:weld_dashboard/src/data/datasources/generated/mediatag/rag/v1/rag.pb.dart'
    as rag_pb;
import 'package:weld_dashboard/src/data/repositories/ask_requests.dart';
import 'package:weld_dashboard/src/domain/entities/ask_answer.dart';
import 'package:weld_dashboard/src/domain/entities/job_timeline.dart';
import 'package:weld_dashboard/src/domain/entities/label_vocab.dart';
import 'package:weld_dashboard/src/domain/entities/lookup_page.dart';
import 'package:weld_dashboard/src/domain/entities/screen_comment.dart';
import 'package:weld_dashboard/src/domain/entities/tool_run.dart';
import 'package:weld_dashboard/src/domain/entities/work_detail_catalog.dart';
import 'package:weld_dashboard/src/domain/entities/work_attachment.dart';
import 'package:weld_dashboard/src/domain/repositories/ask_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_upload_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/job_timeline_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/label_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/tool_run_repository.dart';
import 'package:weld_dashboard/src/domain/repositories/work_detail_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/ask_question_use_case.dart';
import 'package:weld_dashboard/src/domain/repositories/ask_session_store.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_screen_comment_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_session_history_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/create_track_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/delete_track_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/get_job_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/label_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_history_work_attachments_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_asset_lookup_page_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/list_job_passes_use_case.dart';
import 'package:weld_dashboard/src/domain/repositories/asset_lookup_repository.dart';
import 'package:weld_dashboard/src/domain/entities/asset_lookup_row.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_job_project_id_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_audio_waveform_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/load_timeseries_waveform_use_case.dart';
import 'package:weld_dashboard/src/domain/entities/job_detail.dart';
import 'package:weld_dashboard/src/domain/repositories/job_admin_repository.dart';
import 'package:weld_dashboard/src/domain/use_cases/job_admin_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/tool_run_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_clip_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_timeline_use_case.dart';
import 'package:weld_dashboard/src/domain/use_cases/update_track_use_case.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/label_roots_session_cache.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/video_multimodal_view_model.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/widgets/multimodal_side_panel.dart';
import 'package:weld_dashboard/src/presentation/features/video_multimodal/widgets/timeline_board_helpers.dart';
import 'support/idle_list_screen_comments.dart';

void main() {
  test('ask request sends project, question, and a later session', () {
    final first = buildAskQuestionRequest(projectId: '42', question: '용접 장면');
    expect(first.projectId, '42');
    expect(first.question, '용접 장면');
    expect(first.sessionId, isEmpty);
    expect(first.topK, 0);
    expect(first.mediaId, isEmpty);

    final next = buildAskQuestionRequest(
      projectId: '42',
      question: '다음은',
      sessionId: 's1',
    );
    expect(next.sessionId, 's1');
  });

  test('ask answer keeps the reply text and citation times', () {
    final answer = askAnswerFrom(
      rag_pb.AskQuestionResponse(
        answer: '15초에 있습니다.',
        sessionId: 's1',
        citations: [
          rag_pb.Citation(startSec: 15.52, endSec: 23.44),
          rag_pb.Citation(startSec: 30, endSec: 31),
        ],
      ),
    );
    expect(answer.answer, '15초에 있습니다.');
    expect(answer.sessionId, 's1');
    expect(answer.citations, hasLength(2));
    expect(answer.citations.first.startSeconds, 15.52);
    expect(answer.citations.first.endSeconds, 23.44);
  });

  test('session history maps user and assistant turns', () {
    final history = askSessionHistoryFrom(
      rag_pb.GetSessionHistoryResponse(
        sessionId: 's1',
        projectId: '42',
        messages: [
          rag_pb.ChatMessage(role: 'user', content: '용접 장면'),
          rag_pb.ChatMessage(
            role: 'assistant',
            content: '15초에 있습니다.',
            citations: [rag_pb.Citation(startSec: 15.5, endSec: 20)],
          ),
          rag_pb.ChatMessage(role: 'system', content: '무시'),
        ],
      ),
    );
    expect(history.sessionId, 's1');
    expect(history.messages, hasLength(2));
    expect(history.messages.first.isUser, isTrue);
    expect(history.messages.first.text, '용접 장면');
    expect(history.messages.last.isUser, isFalse);
    expect(history.messages.last.text, '15초에 있습니다.');
    expect(history.messages.last.citations.single.startSeconds, 15.5);
  });

  test('ask answer keeps the citation time and segment', () {
    final response = rag_pb.AskQuestionResponse()
      ..mergeFromProto3Json({
        'answer': '캡 구간입니다.',
        'projectId': '7',
        'citations': [
          {
            'startSec': 1946,
            'endSec': 2894.1,
            'text': '캡(cap) 용접 구간 · 01호기 DGT-ERB-01',
            'score': 0.3428,
            'layerId': 'tag',
            'segmentId': 'clip__1218',
          },
        ],
      });
    final answer = askAnswerFrom(response);
    final citation = answer.citations.single;
    expect(citation.startSeconds, 1946);
    expect(citation.endSeconds, 2894.1);
    expect(citation.text, '캡(cap) 용접 구간 · 01호기 DGT-ERB-01');
    expect(citation.segmentId, 'clip__1218');
  });

  test('empty question and missing project skip the server', () async {
    final asks = _ScriptedAsk();
    final useCase = AskQuestionUseCase(asks);
    expect(
      () => useCase.execute(projectId: '42', question: '  '),
      throwsA(
        isA<AskException>().having(
          (error) => error.message,
          'message',
          '질문을 입력하세요.',
        ),
      ),
    );
    expect(
      () => useCase.execute(projectId: '', question: '용접 장면'),
      throwsA(
        isA<AskException>().having(
          (error) => error.message,
          'message',
          '공사 번호를 찾지 못했습니다.',
        ),
      ),
    );
    expect(asks.calls, isEmpty);
  });

  test('a question shows the answer and reuses the session', () async {
    final asks = _ScriptedAsk();
    final viewModel = _viewModel(asks, projectId: '42');

    await viewModel.didSendAsk('   ');
    expect(viewModel.askTurns, isEmpty);

    await viewModel.didSendAsk('  용접 장면  ');
    expect(asks.calls.single.projectId, '42');
    expect(asks.calls.single.question, '용접 장면');
    expect(asks.calls.single.sessionId, isEmpty);
    expect(viewModel.askTurns.first.text, '용접 장면');
    expect(viewModel.askTurns.last.text, '15초에 있습니다.');
    expect(viewModel.askTurns.last.citations.single.startSeconds, 15.52);
    expect(viewModel.askTurns.last.citations.single.endSeconds, 23.44);
    expect(viewModel.isAsking, isFalse);

    asks.next = const AskAnswer(answer: '그 다음입니다.', sessionId: 's2');
    await viewModel.didSendAsk('다음은');
    expect(asks.calls.last.sessionId, 's1');
    expect(viewModel.askTurns.last.text, '그 다음입니다.');
  });

  test('a failed question keeps the session and shows the message', () async {
    final asks = _ScriptedAsk();
    final viewModel = _viewModel(asks, projectId: '42');
    await viewModel.didSendAsk('용접 장면');

    asks.error = const AskException('검색에 실패했습니다.');
    await viewModel.didSendAsk('다시');
    expect(viewModel.askTurns.last.text, '검색에 실패했습니다.');
    expect(viewModel.askTurns.last.citations, isEmpty);

    asks.error = null;
    asks.next = const AskAnswer(answer: '이어서 답합니다.', sessionId: 's1');
    await viewModel.didSendAsk('이어서');
    expect(asks.calls.last.sessionId, 's1');
  });

  test('opening ask reloads the session history', () async {
    final asks = _ScriptedAsk();
    final viewModel = _viewModel(asks, projectId: '42');
    await viewModel.didSendAsk('용접 장면');
    expect(viewModel.askTurns, hasLength(2));

    asks.history = const AskSessionHistory(
      sessionId: 's1',
      messages: [
        AskHistoryMessage(isUser: true, text: '지난 질문'),
        AskHistoryMessage(
          isUser: false,
          text: '지난 답변',
          citations: [AskCitation(startSeconds: 10, endSeconds: 12)],
        ),
      ],
    );
    await viewModel.didTapToggleAsk();
    expect(asks.historyCalls, ['s1']);
    expect(viewModel.askTurns, hasLength(2));
    expect(viewModel.askTurns.first.text, '지난 질문');
    expect(viewModel.askTurns.last.text, '지난 답변');
    expect(viewModel.askTurns.last.citations.single.startSeconds, 10);
    expect(viewModel.isLoadingAskHistory, isFalse);
  });

  test('ask response session id is stored by job', () async {
    final asks = _ScriptedAsk();
    final store = _MemoryAskSessionStore();
    final viewModel = _viewModel(asks, projectId: '42', askSessionStore: store);
    await viewModel.didSendAsk('용접 장면');
    expect(store.values['128'], 's1');
  });

  test('a stored session is restored and history is loaded', () async {
    final asks = _ScriptedAsk();
    final store = _MemoryAskSessionStore()..values['128'] = 's1';
    asks.history = const AskSessionHistory(
      sessionId: 's1',
      messages: [
        AskHistoryMessage(isUser: true, text: '저장된 질문'),
        AskHistoryMessage(isUser: false, text: '저장된 답변'),
      ],
    );
    final viewModel = _viewModel(asks, projectId: '42', askSessionStore: store);
    await viewModel.didTapToggleAsk();
    expect(asks.historyCalls, ['s1']);
    expect(viewModel.askTurns.first.text, '저장된 질문');
    expect(viewModel.askTurns.last.text, '저장된 답변');
  });

  test('failed history clears the stored session', () async {
    final asks = _ScriptedAsk();
    final store = _MemoryAskSessionStore()..values['128'] = 's1';
    asks.error = const AskException('세션이 없습니다.');
    final viewModel = _viewModel(asks, projectId: '42', askSessionStore: store);
    await viewModel.didTapToggleAsk();
    expect(store.values.containsKey('128'), isFalse);
    expect(viewModel.askTurns, isEmpty);
  });

  test('a missing project id does not call AskQuestion', () async {
    final asks = _ScriptedAsk();
    final viewModel = _viewModel(asks, projectId: '');
    await viewModel.didSendAsk('용접 장면');
    expect(asks.calls, isEmpty);
    expect(viewModel.askTurns.last.text, '공사 번호를 찾지 못했습니다.');
  });

  test('a citation seeks the video that covers its start', () async {
    const mediaUrl = 'http://media.example/video.mp4';
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timeline: _timelineWith([
        _clip(
          clipId: 'clip__1218',
          kind: TimelineClipKind.subtitle,
          playbackUrl: '',
        ),
        _clip(clipId: 'video-1', playbackUrl: mediaUrl),
      ]),
    );
    await viewModel.openTimeline();
    viewModel.didTapToggleAsk();

    viewModel.didTapCitation(
      const AskCitation(
        startSeconds: 1946,
        endSeconds: 2894.1,
        text: '캡(cap) 용접 구간 · 01호기 DGT-ERB-01',
        segmentId: 'clip__1218',
      ),
    );
    expect(viewModel.playheadSeconds, 1946);
    expect(viewModel.wantsPlayback, isTrue);
    expect(viewModel.noticeText, isEmpty);
    expect(viewModel.selectedClipId, 'clip__1218');
    expect(viewModel.isAskOpen, isTrue);
    expect(viewModel.isPropertiesOpen, isFalse);
    expect(viewModel.activeVideoBar?.mediaUrl, mediaUrl);
    expect(viewModel.activeVideoBar?.startSeconds, 0);

    viewModel.didSeekToSeconds(4);
    expect(viewModel.playheadSeconds, 4);
    expect(viewModel.activeVideoBar?.mediaUrl, mediaUrl);
  });

  test('a citation plays the video clip named by its segment', () async {
    const mediaUrl = 'http://media.example/named.mp4';
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timeline: _timelineWith([
        _clip(clipId: 'clip__1218', playbackUrl: mediaUrl),
        _clip(
          clipId: 'earlier',
          playbackUrl: 'http://media.example/earlier.mp4',
          endSeconds: 1000,
        ),
      ]),
    );
    await viewModel.openTimeline();

    viewModel.didTapCitation(
      const AskCitation(
        startSeconds: 1946,
        endSeconds: 2894.1,
        segmentId: 'clip__1218',
      ),
    );
    expect(viewModel.playheadSeconds, 1946);
    expect(viewModel.activeVideoBar?.mediaUrl, mediaUrl);
    expect(viewModel.selectedClipId, 'clip__1218');
  });

  test('a citation without a matching segment keeps the selection', () async {
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timeline: _timelineWith([
        _clip(clipId: 'video-1', playbackUrl: 'http://media.example/video.mp4'),
      ]),
    );
    await viewModel.openTimeline();
    viewModel.didSelectSampleClip('video-1');
    expect(viewModel.selectedClipId, 'video-1');
    expect(viewModel.isPropertiesOpen, isTrue);

    viewModel.didTapCitation(
      const AskCitation(
        startSeconds: 1946,
        endSeconds: 2894.1,
        segmentId: 'clip__missing',
      ),
    );
    expect(viewModel.selectedClipId, 'video-1');
    expect(viewModel.isPropertiesOpen, isTrue);
    expect(viewModel.playheadSeconds, 1946);
  });

  test('a matching tag stays selected when no video covers the time', () async {
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timeline: _timelineWith([
        _clip(
          clipId: 'clip__1218',
          kind: TimelineClipKind.subtitle,
          playbackUrl: '',
          endSeconds: 100,
        ),
      ]),
    );
    await viewModel.openTimeline();
    viewModel.didTapToggleAsk();
    viewModel.didTapCitation(
      const AskCitation(
        startSeconds: 1946,
        endSeconds: 2894.1,
        segmentId: 'clip__1218',
      ),
    );
    expect(viewModel.selectedClipId, 'clip__1218');
    expect(viewModel.isAskOpen, isTrue);
    expect(viewModel.playheadSeconds, 0);
    expect(viewModel.noticeText, '이 근거 영상을 열 수 없습니다.');
  });

  test('a citation without a video does not change playback', () async {
    final viewModel = _viewModel(_ScriptedAsk(), projectId: '42');
    await viewModel.openTimeline();
    viewModel.didTapCitation(
      const AskCitation(
        startSeconds: 1946,
        endSeconds: 2894.1,
        segmentId: 'clip__1218',
      ),
    );
    expect(viewModel.playheadSeconds, 0);
    expect(viewModel.noticeText, '이 근거 영상을 열 수 없습니다.');
    expect(viewModel.wantsPlayback, isFalse);
    expect(viewModel.selectedClipId, isEmpty);
  });

  testWidgets('the ask field and send button share a height', (tester) async {
    final viewModel = _viewModel(_ScriptedAsk(), projectId: '42');
    addTearDown(viewModel.dispose);
    await viewModel.openTimeline();
    await viewModel.didTapToggleAsk();

    await tester.pumpWidget(
      MaterialApp(
        home: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            return MultimodalSidePanel(viewModel: viewModel, onClose: () {});
          },
        ),
      ),
    );
    await tester.pump();

    final field = tester.getSize(find.byType(TextField));
    final button = tester.getSize(find.widgetWithText(TextButton, '전송'));
    expect(button.height, field.height);
  });

  testWidgets('assistant answer shows a citations block labeled 근거', (
    tester,
  ) async {
    final asks = _ScriptedAsk();
    final viewModel = _viewModel(asks, projectId: '42');
    addTearDown(viewModel.dispose);
    await viewModel.openTimeline();
    await viewModel.didTapToggleAsk();
    await viewModel.didSendAsk('용접 장면');

    await tester.pumpWidget(
      MaterialApp(
        home: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            return MultimodalSidePanel(viewModel: viewModel, onClose: () {});
          },
        ),
      ),
    );
    await tester.pump();

    expect(find.text('답변'), findsOneWidget);
    expect(find.text('15초에 있습니다.'), findsOneWidget);
    expect(find.text('근거'), findsOneWidget);
  });

  testWidgets('assistant answer without citations hides the 근거 block', (
    tester,
  ) async {
    final asks = _ScriptedAsk()
      ..next = const AskAnswer(answer: '답만 있습니다.', sessionId: 's1');
    final viewModel = _viewModel(asks, projectId: '42');
    addTearDown(viewModel.dispose);
    await viewModel.openTimeline();
    await viewModel.didTapToggleAsk();
    await viewModel.didSendAsk('질문');

    await tester.pumpWidget(
      MaterialApp(
        home: ListenableBuilder(
          listenable: viewModel,
          builder: (context, _) {
            return MultimodalSidePanel(viewModel: viewModel, onClose: () {});
          },
        ),
      ),
    );
    await tester.pump();

    expect(find.text('답변'), findsOneWidget);
    expect(find.text('답만 있습니다.'), findsOneWidget);
    expect(find.text('근거'), findsNothing);
  });

  testWidgets(
    'citation card shows label dropdown and registers comment as parent + reply',
    (tester) async {
      final comments = _RecordingCommentRepository();
      final labels = _RecordingLabels(const [
        LabelNode(valueId: '88', name: '좋아요'),
      ]);
      final asks = _ScriptedAsk()
        ..next = const AskAnswer(
          answer: '답변입니다.',
          sessionId: 's1',
          citations: [
            AskCitation(startSeconds: 10, endSeconds: 15, text: '근거 내용'),
          ],
        );
      final viewModel = _viewModel(
        asks,
        projectId: '42',
        labelRepository: labels,
        createScreenCommentUseCase: CreateScreenCommentUseCase(comments),
      );
      addTearDown(viewModel.dispose);
      await viewModel.openTimeline();
      await viewModel.didTapToggleAsk();
      await viewModel.didSendAsk('질문');

      await tester.pumpWidget(
        MaterialApp(
          home: ListenableBuilder(
            listenable: viewModel,
            builder: (context, _) {
              return MultimodalSidePanel(viewModel: viewModel, onClose: () {});
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
      await tester.enterText(find.byType(TextField).first, '검토 의견');
      await tester.tap(find.widgetWithText(TextButton, '답글'));
      await tester.pumpAndSettle();

      expect(comments.created, hasLength(2));
      expect(comments.created.first.body, '근거 내용');
      expect(comments.created.first.parentCommentId, isEmpty);
      expect(comments.created.last.body, '검토 의견');
      expect(comments.created.last.parentCommentId, 'c-1');
      expect(find.text('코멘트 #c-1에 등록했습니다.'), findsOneWidget);
    },
  );

  test(
    'citation comment creates parent with label once and reuses it for replies',
    () async {
      final comments = _RecordingCommentRepository();
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        createScreenCommentUseCase: CreateScreenCommentUseCase(comments),
      );
      const citation = AskCitation(
        startSeconds: 15.52,
        endSeconds: 23.44,
        text: '용접 장면',
      );

      final firstParent = await viewModel.didSubmitCitationComment(
        citation: citation,
        comment: '첫 번째 댓글',
        labelValueId: '88',
      );
      final secondParent = await viewModel.didSubmitCitationComment(
        citation: citation,
        comment: '두 번째 댓글',
        labelValueId: '88',
      );

      expect(firstParent, 'c-1');
      expect(secondParent, 'c-1');
      expect(comments.created, hasLength(3));
      expect(comments.created[0].body, '용접 장면');
      expect(comments.created[0].labelValueId, '88');
      expect(comments.created[0].targets, hasLength(1));
      expect(comments.created[1].parentCommentId, 'c-1');
      expect(comments.created[1].body, '첫 번째 댓글');
      expect(comments.created[2].parentCommentId, 'c-1');
      expect(comments.created[2].body, '두 번째 댓글');
    },
  );

  test('an empty citation comment does not call CreateComment', () async {
    final comments = _RecordingCommentRepository();
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      createScreenCommentUseCase: CreateScreenCommentUseCase(comments),
    );

    expect(
      await viewModel.didSubmitCitationComment(
        citation: const AskCitation(startSeconds: 1, endSeconds: 2),
        comment: '   ',
      ),
      isNull,
    );
    expect(comments.created, isEmpty);
  });

  test('an uploaded video without a clip gets a recording track', () async {
    final timeline = _RecordingTimeline(
      const JobTimeline(jobId: '128', name: '작업', tracks: []),
    );
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timelineRepository: timeline,
    );

    await viewModel.didPlaceUploadedRecording(assetId: '55', isVideo: true);

    expect(timeline.trackNames, ['녹화 영상']);
    expect(timeline.clips, hasLength(1));
    expect(timeline.clips.single.kind, TimelineClipKind.video);
    expect(timeline.clips.single.assetId, '55');
    expect(timeline.clips.single.startNs, '0');
    expect(timeline.clips.single.endNs, '5000000000');
    expect(viewModel.vectorSaveNoticeTrackCount, isNull);
  });

  test(
    'refreshAfterRecordingUpload does not enter full-page loading',
    () async {
      final timeline = _RecordingTimeline(
        const JobTimeline(jobId: '128', name: '작업', tracks: []),
      );
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        timelineRepository: timeline,
      );

      final refresh = viewModel.refreshAfterRecordingUpload();
      expect(viewModel.isLoading, isFalse);
      await refresh;
      expect(viewModel.isLoading, isFalse);
    },
  );

  test('an uploaded audio without a clip gets a recording track', () async {
    final timeline = _RecordingTimeline(
      const JobTimeline(jobId: '128', name: '작업', tracks: []),
    );
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timelineRepository: timeline,
    );

    await viewModel.didPlaceUploadedRecording(assetId: '77', isVideo: false);

    expect(timeline.trackNames, ['녹화 음성']);
    expect(timeline.clips, hasLength(1));
    expect(timeline.clips.single.kind, TimelineClipKind.audio);
    expect(timeline.clips.single.assetId, '77');
  });

  test('a second uploaded video gets a separate recording track', () async {
    final timeline = _RecordingTimeline(
      JobTimeline(
        jobId: '128',
        name: '작업',
        tracks: [
          TimelineTrack(
            trackId: 'track-1',
            name: '녹화 영상',
            order: 0,
            clips: [
              _clip(
                clipId: 'clip-1',
                assetId: '55',
                startNs: '0',
                endNs: '5000000000',
              ),
            ],
          ),
        ],
      ),
    );
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timelineRepository: timeline,
    );

    await viewModel.didPlaceUploadedRecording(assetId: '66', isVideo: true);

    expect(timeline.trackNames, ['녹화 영상 2']);
    expect(timeline.clips, hasLength(1));
    expect(timeline.clips.single.assetId, '66');
    expect(timeline.current.tracks.map((track) => track.name), [
      '녹화 영상',
      '녹화 영상 2',
    ]);
  });

  test(
    'an uploaded asset on another track moves to the recording track at playhead',
    () async {
      final timeline = _RecordingTimeline(
        JobTimeline(
          jobId: '128',
          name: '작업',
          tracks: [
            TimelineTrack(
              trackId: 'track-1',
              name: 'video',
              order: 0,
              clips: [_clip(clipId: 'clip-1', assetId: '55')],
            ),
          ],
        ),
      );
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        timelineRepository: timeline,
      );
      viewModel.didSeekToSeconds(12);

      await viewModel.didPlaceUploadedRecording(assetId: '55', isVideo: true);

      expect(timeline.trackNames, ['녹화 영상']);
      expect(timeline.clips, isEmpty);
      expect(timeline.movedClipIds, ['clip-1']);
      final recording = timeline.current.tracks.singleWhere(
        (track) => track.name == '녹화 영상',
      );
      expect(recording.clips.single.assetId, '55');
      expect(recording.clips.single.startNs, '12000000000');
      expect(recording.clips.single.endNs, '17000000000');
      expect(
        timeline.current.tracks
            .firstWhere((track) => track.trackId == 'track-1')
            .clips,
        isEmpty,
      );
    },
  );

  test(
    'server empty-equipment video track is renamed to the recording track',
    () async {
      final timeline = _RecordingTimeline(
        JobTimeline(
          jobId: '128',
          name: '작업',
          tracks: [
            TimelineTrack(
              trackId: 'track-1',
              name: '- · video',
              order: 0,
              clips: [
                _clip(
                  clipId: 'clip-1',
                  assetId: '55',
                  startNs: '1000000000',
                  endNs: '6000000000',
                ),
              ],
            ),
          ],
        ),
      );
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        timelineRepository: timeline,
      );
      viewModel.didSeekToSeconds(3);

      await viewModel.didPlaceUploadedRecording(assetId: '55', isVideo: true);

      expect(timeline.trackNames, isEmpty);
      expect(timeline.renamedTracks, {'track-1': '녹화 영상'});
      expect(timeline.current.tracks.single.name, '녹화 영상');
      expect(timeline.current.tracks.single.clips.single.startNs, '3000000000');
      expect(timeline.current.tracks.single.clips.single.endNs, '8000000000');
    },
  );

  test(
    'an uploaded asset already on the recording track at playhead is not moved',
    () async {
      final timeline = _RecordingTimeline(
        JobTimeline(
          jobId: '128',
          name: '작업',
          tracks: [
            TimelineTrack(
              trackId: 'track-1',
              name: '녹화 영상',
              order: 0,
              clips: [
                _clip(
                  clipId: 'clip-1',
                  assetId: '55',
                  startNs: '0',
                  endNs: '5000000000',
                ),
              ],
            ),
          ],
        ),
      );
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        timelineRepository: timeline,
      );

      await viewModel.didPlaceUploadedRecording(assetId: '55', isVideo: true);

      expect(timeline.trackNames, isEmpty);
      expect(timeline.clips, isEmpty);
      expect(timeline.movedClipIds, isEmpty);
    },
  );

  test(
    'an uploaded asset already on the recording track moves to playhead',
    () async {
      final timeline = _RecordingTimeline(
        JobTimeline(
          jobId: '128',
          name: '작업',
          tracks: [
            TimelineTrack(
              trackId: 'track-1',
              name: '녹화 영상',
              order: 0,
              clips: [
                _clip(
                  clipId: 'clip-1',
                  assetId: '55',
                  startNs: '0',
                  endNs: '5000000000',
                ),
              ],
            ),
          ],
        ),
      );
      final viewModel = _viewModel(
        _ScriptedAsk(),
        projectId: '42',
        timelineRepository: timeline,
      );
      viewModel.didSeekToSeconds(8);

      await viewModel.didPlaceUploadedRecording(assetId: '55', isVideo: true);

      expect(timeline.trackNames, isEmpty);
      expect(timeline.clips, isEmpty);
      expect(timeline.movedClipIds, isEmpty);
      expect(timeline.current.tracks.single.clips.single.startNs, '8000000000');
      expect(timeline.current.tracks.single.clips.single.endNs, '13000000000');
    },
  );

  test('screen comment capture starts at t_ms 0 on multimodal', () {
    final viewModel = _viewModel(
      _ScriptedAsk(),
      projectId: '42',
      timelineRepository: _RecordingTimeline(
        const JobTimeline(jobId: '128', name: '작업', tracks: []),
      ),
    );

    viewModel.didBeginScreenCommentCapture();
    final row = viewModel.takeScreenCommentContext().single;

    expect(row['t_ms'], 0);
    expect(row['screen'], 'multimodal');
    expect(row['job_id'], 128);
  });

  test('an object row outside the list scrolls to that row', () {
    expect(
      revealOffsetForObjectRow(
        rowIndex: 4,
        rowExtent: 28,
        pixels: 0,
        viewport: 56,
        maxScrollExtent: 200,
      ),
      112,
    );
    expect(
      revealOffsetForObjectRow(
        rowIndex: 0,
        rowExtent: 28,
        pixels: 0,
        viewport: 56,
        maxScrollExtent: 200,
      ),
      isNull,
    );
  });
}

JobTimeline _timelineWith(List<TimelineClip> clips) {
  return JobTimeline(
    jobId: '128',
    name: '작업',
    tracks: [
      TimelineTrack(trackId: 'track-1', name: '영상', order: 0, clips: clips),
    ],
  );
}

TimelineClip _clip({
  required String clipId,
  String playbackUrl = 'http://media.example/video.mp4',
  TimelineClipKind kind = TimelineClipKind.video,
  double endSeconds = 4000,
  String assetId = '1',
  String? startNs,
  String? endNs,
}) {
  return TimelineClip(
    clipId: clipId,
    trackId: 'track-1',
    kind: kind,
    startNs: startNs ?? '0',
    endNs: endNs ?? '${(endSeconds * 1000000000).round()}',
    assetId: assetId,
    fileName: 'video.mp4',
    playbackUrl: playbackUrl,
    description: '',
    showsToolBadge: false,
  );
}

VideoMultimodalViewModel _viewModel(
  _ScriptedAsk asks, {
  required String projectId,
  JobTimeline timeline = JobTimeline.empty,
  JobTimelineRepository? timelineRepository,
  LabelRepository? labelRepository,
  AskSessionStore? askSessionStore,
  CreateScreenCommentUseCase? createScreenCommentUseCase,
}) {
  final repository = timelineRepository ?? _IdleTimeline(timeline);
  final workDetail = _ProjectWorkDetail(projectId);
  LabelRootsSessionCache.clear();
  return VideoMultimodalViewModel(
    listHistoryWorkAttachmentsUseCase: ListHistoryWorkAttachmentsUseCase(
      workDetail,
    ),
    listAssetLookupPageUseCase: ListAssetLookupPageUseCase(
      _IdleAssetLookupRepository(),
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
    labelUseCase: LabelUseCase(labelRepository ?? _IdleLabelRepository()),
    askQuestionUseCase: AskQuestionUseCase(asks),
    getSessionHistoryUseCase: GetSessionHistoryUseCase(asks),
    askSessionStore: askSessionStore ?? _MemoryAskSessionStore(),
    loadJobProjectIdUseCase: LoadJobProjectIdUseCase(workDetail),
    loadTimeseriesWaveformUseCase: LoadTimeseriesWaveformUseCase(
      GetJobTimelineUseCase(repository),
    ),
    loadAudioWaveformUseCase: LoadAudioWaveformUseCase(
      GetJobTimelineUseCase(repository),
    ),
    jobAdminUseCase: JobAdminUseCase(_UnusedJobAdminRepository()),
    listJobPassesUseCase: ListJobPassesUseCase(_IdleAssetLookupRepository()),
    listScreenCommentsUseCase: idleListScreenCommentsUseCase(),
    createScreenCommentUseCase:
        createScreenCommentUseCase ?? idleCreateScreenCommentUseCase(),
    jobId: '128',
  );
}

class _RecordingCommentRepository implements AssetUploadRepository {
  final List<
    ({
      String jobId,
      String body,
      String parentCommentId,
      String labelValueId,
      List<ScreenCommentTarget> targets,
    })
  >
  created = [];

  @override
  Future<ScreenComment> createScreenComment({
    String jobId = '',
    String passId = '',
    String audioAssetId = '',
    String videoAssetId = '',
    String body = '',
    required DateTime startedAt,
    List<Map<String, Object?>> context = const [],
    List<ScreenCommentTarget> targets = const [],
    List<ScreenCommentNote> notes = const [],
    String parentCommentId = '',
    String labelValueId = '',
    String authorAccountId = '',
  }) async {
    created.add((
      jobId: jobId,
      body: body,
      parentCommentId: parentCommentId,
      labelValueId: labelValueId,
      targets: targets,
    ));
    return ScreenComment(
      commentId: 'c-${created.length}',
      jobId: jobId,
      body: body,
      sttLabel: '',
      labelValueId: labelValueId,
      parentCommentId: parentCommentId,
      targets: targets,
      startedAt: startedAt,
      createdAt: startedAt,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ScriptedAsk implements AskRepository {
  final List<({String projectId, String question, String sessionId})> calls =
      [];
  final List<String> historyCalls = [];
  AskAnswer next = const AskAnswer(
    answer: '15초에 있습니다.',
    sessionId: 's1',
    citations: [AskCitation(startSeconds: 15.52, endSeconds: 23.44)],
  );
  AskSessionHistory history = const AskSessionHistory(sessionId: 's1');
  AskException? error;

  @override
  Future<AskAnswer> askQuestion({
    required String projectId,
    required String question,
    String sessionId = '',
  }) async {
    calls.add((projectId: projectId, question: question, sessionId: sessionId));
    final failure = error;
    if (failure != null) {
      throw failure;
    }
    return next;
  }

  @override
  Future<AskSessionHistory> getSessionHistory({
    required String sessionId,
  }) async {
    historyCalls.add(sessionId);
    final failure = error;
    if (failure != null) {
      throw failure;
    }
    return history;
  }
}

class _ProjectWorkDetail implements WorkDetailRepository {
  _ProjectWorkDetail(this.projectId);

  final String projectId;

  @override
  Future<String> loadProjectId({required String jobId}) async {
    return projectId;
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

class _IdleTimeline implements JobTimelineRepository {
  _IdleTimeline(this.timeline);

  final JobTimeline timeline;

  @override
  Future<JobTimeline> getTimeline({required String jobId}) async {
    return timeline;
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
  Future<String> readContent({required String url}) async {
    return '';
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

class _SavedClip {
  const _SavedClip({
    required this.trackId,
    required this.kind,
    required this.assetId,
    required this.labelValueId,
    required this.startNs,
    required this.endNs,
    required this.description,
  });

  final String trackId;
  final TimelineClipKind kind;
  final String assetId;
  final String labelValueId;
  final String startNs;
  final String endNs;
  final String description;
}

class _RecordingTimeline extends _IdleTimeline {
  _RecordingTimeline(JobTimeline timeline) : super(timeline) {
    current = timeline;
  }

  late JobTimeline current;
  final trackNames = <String>[];
  final clips = <_SavedClip>[];
  final movedClipIds = <String>[];
  final renamedTracks = <String, String>{};

  @override
  Future<JobTimeline> getTimeline({required String jobId}) async {
    return current;
  }

  @override
  Future<void> createTrack({
    required String jobId,
    required String name,
    int? order,
    bool? isVisible,
  }) async {
    trackNames.add(name);
    current = JobTimeline(
      jobId: current.jobId,
      name: current.name,
      tracks: [
        ...current.tracks,
        TimelineTrack(
          trackId: 'created-${trackNames.length}',
          name: name,
          order: current.tracks.length,
          clips: const [],
        ),
      ],
    );
  }

  @override
  Future<void> updateTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) async {
    if (name != null) {
      renamedTracks[trackId] = name;
    }
    current = JobTimeline(
      jobId: current.jobId,
      name: current.name,
      tracks: [
        for (final track in current.tracks)
          TimelineTrack(
            trackId: track.trackId,
            name: track.trackId == trackId && name != null ? name : track.name,
            order: order ?? track.order,
            isVisible: isVisible ?? track.isVisible,
            clips: track.clips,
          ),
      ],
      description: current.description,
      overlays: current.overlays,
    );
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
    clips.add(
      _SavedClip(
        trackId: trackId,
        kind: kind,
        assetId: assetId,
        labelValueId: labelValueId,
        startNs: startNs,
        endNs: endNs,
        description: description,
      ),
    );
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
    TimelineClip? found;
    for (final track in current.tracks) {
      for (final clip in track.clips) {
        if (clip.clipId == clipId) {
          found = clip;
          break;
        }
      }
      if (found != null) {
        break;
      }
    }
    if (found == null) {
      return;
    }
    final nextTrackId = trackId ?? found.trackId;
    final moved = TimelineClip(
      clipId: found.clipId,
      trackId: nextTrackId,
      kind: found.kind,
      startNs: startNs ?? found.startNs,
      endNs: endNs ?? found.endNs,
      assetId: assetId ?? found.assetId,
      fileName: found.fileName,
      playbackUrl: found.playbackUrl,
      description: description ?? found.description,
      showsToolBadge: found.showsToolBadge,
      labelValueId: labelValueId ?? found.labelValueId,
      sourceStartNs: found.sourceStartNs,
      sourceEndNs: found.sourceEndNs,
      assetDurationNs: found.assetDurationNs,
      assetStartTimeNs: found.assetStartTimeNs,
    );
    if (nextTrackId != found.trackId) {
      movedClipIds.add(clipId);
    }
    current = JobTimeline(
      jobId: current.jobId,
      name: current.name,
      tracks: [
        for (final track in current.tracks)
          TimelineTrack(
            trackId: track.trackId,
            name: track.name,
            order: track.order,
            isVisible: track.isVisible,
            clips: [
              for (final clip in track.clips)
                if (clip.clipId != clipId) clip,
              if (track.trackId == nextTrackId) moved,
            ],
          ),
      ],
      description: current.description,
      overlays: current.overlays,
    );
  }
}

class _RecordingLabels implements LabelRepository {
  _RecordingLabels([List<LabelNode> nodes = const []]) {
    this.nodes.addAll(nodes);
  }

  final nodes = <LabelNode>[];
  final created = <String>[];

  @override
  Future<List<LabelNode>> listLabels({bool includeDeprecated = false}) async {
    return List.of(nodes);
  }

  @override
  Future<LookupPage<LabelNode>> listLabelsPage({
    bool includeDeprecated = false,
    String query = '',
    int pageSize = 50,
    String pageToken = '',
  }) async {
    return LookupPage<LabelNode>(
      items: List.of(nodes),
      nextPageToken: '',
      totalCount: nodes.length,
    );
  }

  @override
  Future<LabelNode> createValue({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  }) async {
    created.add(name);
    final node = LabelNode(
      valueId: 'label-${created.length}',
      name: name,
      parentValueId: parentValueId,
    );
    nodes.add(node);
    return node;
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
