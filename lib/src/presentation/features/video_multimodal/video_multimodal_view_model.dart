import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../domain/clip_file_position.dart';
import '../../../domain/entities/ask_answer.dart';
import '../../../domain/entities/job_timeline.dart';
import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/entities/tool_run.dart';
import '../../../domain/entities/work_attachment.dart';
import '../../../domain/entities/work_attachment_type.dart';
import '../../../domain/repositories/ask_session_store.dart';
import '../../../domain/timeline_clip_playback.dart';
import '../../../domain/timeline_time.dart';
import '../../../domain/use_cases/ask_question_use_case.dart';
import '../../../domain/use_cases/get_session_history_use_case.dart';
import '../../../domain/use_cases/create_clip_use_case.dart';
import '../../../domain/use_cases/create_screen_comment_use_case.dart';
import '../../../domain/use_cases/create_track_use_case.dart';
import '../../../domain/use_cases/delete_clip_use_case.dart';
import '../../../domain/use_cases/delete_timeline_use_case.dart';
import '../../../domain/use_cases/delete_track_use_case.dart';
import '../../../domain/use_cases/get_clip_use_case.dart';
import '../../../domain/entities/waveform_series_bundle.dart';
import '../../../domain/use_cases/get_job_timeline_use_case.dart';
import '../../../domain/use_cases/job_admin_use_case.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../../domain/entities/asset_lookup_row.dart';
import '../../../domain/use_cases/list_asset_lookup_page_use_case.dart';
import '../../../domain/use_cases/list_history_work_attachments_use_case.dart';
import '../../../domain/use_cases/list_job_passes_use_case.dart';
import '../../../domain/use_cases/list_screen_comments_use_case.dart';
import '../../../domain/use_cases/load_job_project_id_use_case.dart';
import '../../../domain/use_cases/load_audio_waveform_use_case.dart';
import '../../../domain/use_cases/load_timeseries_waveform_use_case.dart';
import '../../../domain/use_cases/tool_run_use_case.dart';
import '../../../domain/use_cases/update_clip_use_case.dart';
import '../../../domain/use_cases/update_timeline_use_case.dart';
import '../../../domain/use_cases/update_track_use_case.dart';
import 'attachment_bar_helpers.dart';
import 'clip_chart_kind.dart';
import 'clip_chart_session.dart';
import 'clip_detail_cache.dart';
import 'clip_detail_load_gate.dart';
import 'comment_board_marks.dart';
import 'label_roots_session_cache.dart';
import 'pose_board_marks.dart';
import 'video_caption.dart';
import 'video_overlay_clock.dart';
import 'video_overlay_frame.dart';
import 'video_overlay_json.dart';
import 'timeline_clip_helpers.dart';
import 'timeline_playhead_clock.dart';
import 'video_playback_rate.dart';
import 'video_subtitle_text.dart';
import 'video_multimodal_models.dart';
export 'comment_board_marks.dart'
    show
        CommentBoardMark,
        StubVideoCommentBox,
        TimeseriesCommentChartMark,
        commentBoardMarksFromComments,
        timeseriesCommentChartMarksFromBoardMarks,
        timeseriesCommentMarkTimesByChannel;
export 'video_multimodal_models.dart';

typedef RelationCommentDraft = ({
  String fromClipId,
  String toClipId,
  String body,
});

class VideoMultimodalViewModel extends ChangeNotifier {
  VideoMultimodalViewModel({
    required this._listHistoryWorkAttachmentsUseCase,
    required this._listAssetLookupPageUseCase,
    required this._getJobTimelineUseCase,
    required this._getClipUseCase,
    required this._createTrackUseCase,
    required this._updateTrackUseCase,
    required this._deleteTrackUseCase,
    required this._createClipUseCase,
    required this._updateClipUseCase,
    required this._deleteClipUseCase,
    required this._updateTimelineUseCase,
    required this._deleteTimelineUseCase,
    required this._toolRunUseCase,
    required this._labelUseCase,
    required this._askQuestionUseCase,
    required this._getSessionHistoryUseCase,
    required this._askSessionStore,
    required this._loadJobProjectIdUseCase,
    required this._loadTimeseriesWaveformUseCase,
    required this._loadAudioWaveformUseCase,
    required this._jobAdminUseCase,
    required this._listJobPassesUseCase,
    required this._listScreenCommentsUseCase,
    required this._createScreenCommentUseCase,
    required this.jobId,
    this.toolRunPoll = const Duration(seconds: 2),
  });

  static const double MIN_TIMELINE_HEIGHT = 320;
  static const double MAX_TIMELINE_HEIGHT = 720;

  /// 타임라인 세로 드래그 시 stage 최소 높이.
  /// 데스크탑 컨트롤: 패딩20×2 + 아이콘36×3 + 시간(`00:00 / 00:00`)100 — ellipsis 없이 필요한 가로.
  static const double MIN_STAGE_HEIGHT = 248;
  static const double SIDE_WIDTH = 320;
  static const double DEFAULT_PIXELS_PER_SECOND = 10;
  static const double MAX_PIXELS_PER_SECOND = 200;
  static const double CHART_ZOOM_TARGET_WIDTH = 640;
  static const double EMPTY_SPAN_SECONDS = 60;
  static const double MIN_TRACK_WIDTH = 640;
  static const double MIN_CLIP_WIDTH = 6;
  static const double MIN_REGION_SECONDS = 0.1;
  static const double DEFAULT_TIMELESS_CLIP_SECONDS = 5;
  static const int ASSETS_DEFAULT_PAGE_SIZE = 20;
  static const String ASSET_DRAG_PREFIX = 'asset:';
  static const String RELATION_TRACK_NAME = '관계';
  static const List<String> _PREFERRED_LABEL_ROOT_NAMES = [
    'context',
    'reasoning',
    'action',
    'outcome',
    'relation',
    'feedback',
  ];
  static const String RECORDING_VIDEO_TRACK_NAME = '녹화 영상';
  static const String RECORDING_AUDIO_TRACK_NAME = '녹화 음성';

  /// 서버 자동 배치: 장비 없이 올리면 `장비 · 계열`이 `- · video`/`- · audio`가 된다.
  static const String SERVER_EMPTY_EQUIPMENT_VIDEO_TRACK_NAME = '- · video';
  static const String SERVER_EMPTY_EQUIPMENT_AUDIO_TRACK_NAME = '- · audio';

  final ListHistoryWorkAttachmentsUseCase _listHistoryWorkAttachmentsUseCase;
  final ListAssetLookupPageUseCase _listAssetLookupPageUseCase;
  final GetJobTimelineUseCase _getJobTimelineUseCase;
  final GetClipUseCase _getClipUseCase;
  final CreateTrackUseCase _createTrackUseCase;
  final UpdateTrackUseCase _updateTrackUseCase;
  final DeleteTrackUseCase _deleteTrackUseCase;
  final CreateClipUseCase _createClipUseCase;
  final UpdateClipUseCase _updateClipUseCase;
  final DeleteClipUseCase _deleteClipUseCase;
  final UpdateTimelineUseCase _updateTimelineUseCase;
  final DeleteTimelineUseCase _deleteTimelineUseCase;
  final ToolRunUseCase _toolRunUseCase;
  final LabelUseCase _labelUseCase;
  final AskQuestionUseCase _askQuestionUseCase;
  final GetSessionHistoryUseCase _getSessionHistoryUseCase;
  final AskSessionStore _askSessionStore;
  final LoadJobProjectIdUseCase _loadJobProjectIdUseCase;
  final LoadTimeseriesWaveformUseCase _loadTimeseriesWaveformUseCase;
  final LoadAudioWaveformUseCase _loadAudioWaveformUseCase;
  final JobAdminUseCase _jobAdminUseCase;
  final ListJobPassesUseCase _listJobPassesUseCase;
  final ListScreenCommentsUseCase _listScreenCommentsUseCase;
  final CreateScreenCommentUseCase _createScreenCommentUseCase;
  final String jobId;
  final Duration toolRunPoll;

  final TimelinePlayheadClock _playhead = TimelinePlayheadClock();
  int _seekToken = 0;
  VideoMultimodalSide _side = VideoMultimodalSide.none;
  bool _isTrackMenuOpen = false;
  bool _isLoading = false;
  bool _isLoadingAttachments = false;
  bool _isSavingTimeline = false;
  int? _vectorSaveTrackCount;
  bool _hasError = false;
  String _errorMessage = '';
  String _noticeText = '';
  List<WorkAttachment> _attachments = const [];
  List<TemporaryAttachmentBar> _bars = const [];
  List<WorkAttachment> _assetsPageRows = const [];
  int _assetsPageIndex = 1;
  int _assetsPageSize = ASSETS_DEFAULT_PAGE_SIZE;
  int _assetsTotalCount = 0;
  final Map<int, String> _assetsPageTokenByPage = <int, String>{1: ''};
  bool _isLoadingAssetsPage = false;
  int _assetsPageLoadEpoch = 0;
  List<JobPassOption> _passes = const [];
  JobTimeline _timeline = JobTimeline.empty;
  final Set<String> _hiddenAttachmentIds = {};
  final Set<String> _hiddenTrackIds = {};
  String _selectedAttachmentId = '';
  String _selectedClipId = '';
  String _selectedTrackId = '';
  Set<String> _relationSelectedClipIds = const {};
  int _clipDetailEpoch = 0;
  bool _isClipDetailLoading = false;
  String _clipDetailMessage = '';
  ClipDetail? _clipDetail;
  final ClipDetailCache _clipDetailCache = ClipDetailCache();
  final ClipDetailLoadGate _clipDetailLoadGate = ClipDetailLoadGate();
  TimelineClip? _playbackVideoClip;

  /// 비영상 선택 시 대상 영상이 없을 때 스테이지에 남겨 둘 직전 영상.
  TimelineClip? _retainedStageVideoClip;
  bool _showsMissingTargetVideoBanner = false;
  TimelineOverlay? _selectedPoseOverlay;
  List<VideoOverlayFrame> _selectedPoseFrames = const [];
  bool _isRelationMode = false;
  bool _isCommentTargetSelectMode = false;
  String _relationAnchorClipId = '';
  RelationCommentDraft? _pendingRelationDraft;
  String _workName = '';
  String _assetsSearchQuery = '';
  String _timelineHint = '';
  CreatedClipNotice? _createdClipNotice;
  String _selectedLabelValueId = '';
  bool _isLoadingLabels = false;
  String _labelMessage = '';
  int _labelEpoch = 0;
  List<LabelNode> _labelRoots = const [];
  int _playbackToken = 0;
  String _coveringVideoClipId = '';
  InferencePanelPhase _inferencePhase = InferencePanelPhase.hidden;
  bool _isCapturingScreenComment = false;
  DateTime? _screenCommentStartedAt;
  final List<Map<String, Object?>> _screenCommentRows = [];
  int _commentListReloadCount = 0;
  bool _isInferenceMinimized = false;
  double _inferenceOffsetX = 24;
  double _inferenceOffsetY = 24;
  String _inferenceModelName = '';
  String _inferenceMessage = '';
  double _inferenceProgressPercent = 0;
  int _inferenceRemainingSeconds = 0;
  String _activeRunId = '';
  int _toolRunEpoch = 0;
  bool _isClosed = false;
  final List<AskTurn> _askTurns = [];
  String _askSessionId = '';
  String _projectId = '';
  bool _isAsking = false;
  bool _isLoadingAskHistory = false;
  int _overlayEpoch = 0;
  final Map<String, List<VideoOverlayFrame>> _framesByAssetId = {};
  final Map<String, List<VideoCaption>> _cuesByAssetId = {};
  final Map<String, Future<void>> _framesInflight = {};
  final Map<String, Future<void>> _cuesInflight = {};
  final Map<String, List<PoseBoardMark>> _poseBoardMarksByClipId = {};
  List<CommentBoardMark> _commentBoardMarks = const [];
  List<CommentRelationLink> _commentRelationLinks = const [];
  List<ScreenComment> _boardComments = const [];
  int _boardCommentsRevision = 0;
  Future<void>? _inFlightLoadCommentBoardMarks;
  String _selectedCommentId = '';
  List<Map<String, Object?>>? _pendingCommentContext;
  List<ScreenCommentTarget>? _pendingCommentTargets;
  final List<SampleLayerSummary> _sampleLayers = const [];

  /// Stage에 동시에 보여 줄 비디오 트랙(최대 [MAX_MONITORED_TRACK_COUNT]).
  final List<String> _monitoredTrackIds = [];
  String _focusedMonitorTrackId = '';

  /// 소리가 꺼진 트랙(영상·음성). 기본은 unmute.
  final Set<String> _mutedTrackIds = {};
  static const int MAX_MONITORED_TRACK_COUNT = 4;
  final ClipChartSession _chartSession = ClipChartSession();
  DateTime _lastDriftSeekAt = DateTime.fromMillisecondsSinceEpoch(0);
  static const Duration _DRIFT_SEEK_COOLDOWN = Duration(milliseconds: 500);
  double _timelineBoardHeight = MIN_TIMELINE_HEIGHT;
  double _pixelsPerSecond = DEFAULT_PIXELS_PER_SECOND;
  double _chartZoomViewportWidth = 0;
  double? _pendingZoomAnchorSeconds;

  double get pixelsPerSecond => _pixelsPerSecond;
  double? get pendingZoomAnchorSeconds => _pendingZoomAnchorSeconds;
  double get timelineBoardHeight => _timelineBoardHeight;
  double get playheadSeconds => _playhead.playheadSeconds;

  /// 타임라인 배속(기본 1). `playbackRate = timeline × clip`.
  double get timelinePlaybackRate => _playhead.timelinePlaybackRate;
  String get timelinePlaybackRateLabel => _playhead.timelinePlaybackRateLabel;
  int get seekToken => _seekToken;
  VideoMultimodalSide get side => _side;
  bool get isAssetsOpen => _side == VideoMultimodalSide.assets;
  bool get isPropertiesOpen => _side == VideoMultimodalSide.properties;
  bool get isAskOpen => _side == VideoMultimodalSide.ask;
  bool get isCommentsOpen => _side == VideoMultimodalSide.comments;
  bool get isTrackMenuOpen => _isTrackMenuOpen;
  bool get isLoading => _isLoading;
  bool get isLoadingAttachments => _isLoadingAttachments;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  String get noticeText => _noticeText;
  bool get hasNotice => _noticeText.isNotEmpty;
  List<WorkAttachment> get attachments => List.unmodifiable(_attachments);
  List<WorkAttachment> get assetsPageRows => List.unmodifiable(_assetsPageRows);
  List<JobPassOption> get passes => List.unmodifiable(_passes);
  int get assetsPageIndex => _assetsPageIndex;
  int get assetsPageSize => _assetsPageSize;
  int get assetsTotalCount => _assetsTotalCount;
  bool get isLoadingAssetsPage => _isLoadingAssetsPage;
  int get assetsPageCount {
    if (_assetsPageSize < 1) {
      return 1;
    }
    if (_assetsTotalCount <= 0) {
      return 1;
    }
    final count = (_assetsTotalCount + _assetsPageSize - 1) ~/ _assetsPageSize;
    return count < 1 ? 1 : count;
  }

  List<TimelineTrack> get timelineTracks => List.unmodifiable(_timeline.tracks);
  List<TimelineClip> get timelineClips => [
    for (final track in _timeline.tracks) ...track.clips,
  ];

  /// 추론 다이얼로그용 클립 대상. [kinds]가 비면 모든 클립.
  List<({String clipId, String label, TimelineClipKind kind})>
  inferenceClipTargets({Set<TimelineClipKind> kinds = const {}}) {
    final items = <({String clipId, String label, TimelineClipKind kind})>[];
    for (final track in _timeline.tracks) {
      for (final clip in track.clips) {
        if (clip.clipId.isEmpty) {
          continue;
        }
        if (kinds.isNotEmpty && !kinds.contains(clip.kind)) {
          continue;
        }
        final fileName = clip.fileName.trim();
        final name = fileName.isNotEmpty
            ? fileName
            : timelineClipKindLabel(clip.kind);
        items.add((
          clipId: clip.clipId,
          label: '${track.name} · $name · #${clip.clipId}',
          kind: clip.kind,
        ));
      }
    }
    return items;
  }

  List<TemporaryAttachmentBar> get visibleBars => [
    for (final bar in _bars)
      if (!_hiddenAttachmentIds.contains(bar.attachmentId)) bar,
  ];

  TimelineTrack? get selectedServerTrack {
    final clip = _timelineClip(_selectedClipId);
    final trackId = clip?.trackId ?? _selectedTrackId;
    if (trackId.isEmpty) {
      return null;
    }
    for (final track in _timeline.tracks) {
      if (track.trackId == trackId) {
        return track;
      }
    }
    return null;
  }

  WorkAttachment? get selectedAttachment {
    if (_selectedAttachmentId.isEmpty) {
      return null;
    }
    for (final attachment in _assetsPageRows) {
      if (attachment.attachmentId == _selectedAttachmentId) {
        return attachment;
      }
    }
    for (final attachment in _attachments) {
      if (attachment.attachmentId == _selectedAttachmentId) {
        return attachment;
      }
    }
    return null;
  }

  bool get canEditSelectedServerTrack => selectedServerTrack != null;

  TemporaryAttachmentBar? get selectedBar {
    for (final bar in _bars) {
      if (bar.attachmentId == _selectedAttachmentId) {
        return bar;
      }
    }
    return null;
  }

  List<VideoCaption> get activeVideoCaptions {
    final video = activeVideoBar;
    if (video == null) {
      return const [];
    }
    return captionsOnVideo(
      videoStartSeconds: video.startSeconds,
      videoEndSeconds: video.endSeconds,
      overlays: _timeline.overlays,
      cuesByAssetId: _cuesByAssetId,
    );
  }

  List<VideoOverlayFrame> get activeVideoOverlayFrames {
    final video = activeVideoBar;
    final playback = _playbackVideoClip;
    final poseOverlay = _selectedPoseOverlay;
    final selected = _timelineClip(_selectedClipId);
    if (video == null ||
        playback == null ||
        poseOverlay == null ||
        selected?.kind != TimelineClipKind.pose ||
        video.attachmentId != playback.clipId) {
      return const [];
    }
    return framesOnVideo(
      videoStartSeconds: video.startSeconds,
      videoEndSeconds: video.endSeconds,
      overlays: [poseOverlay],
      framesByAssetId: {poseOverlay.assetId: _selectedPoseFrames},
    );
  }

  /// 보드 포즈 클립 위 실데이터 막대. 없으면 빈 목록(가짜 fractions 없음).
  List<PoseBoardMark> poseBoardMarksForClip(String clipId) {
    return _poseBoardMarksByClipId[clipId] ?? const [];
  }

  List<CommentBoardMark> get commentBoardMarks => _commentBoardMarks;
  int get boardCommentsRevision => _boardCommentsRevision;

  List<CommentRelationLink> get commentRelationLinks => _commentRelationLinks;

  String get selectedCommentId => _selectedCommentId;

  /// 펼친 시계열(CSV) 차트에 올릴 코멘트(클립 상대 ms).
  List<TimeseriesCommentChartMark> get timeseriesCommentChartMarks {
    if (_chartSession.kind != ClipChartKind.timeseries) {
      return const [];
    }
    final clipId = _chartSession.clipId;
    final clip = _timelineClip(clipId);
    if (clip == null) {
      return const [];
    }
    return timeseriesCommentChartMarksFromBoardMarks(
      marks: _commentBoardMarks,
      clipId: clipId,
      clipStartSeconds: secondsFromNanoseconds(clip.startNanoseconds),
      clipEndSeconds: secondsFromNanoseconds(clip.endNanoseconds),
    );
  }

  ScreenComment? boardCommentById(String commentId) {
    if (commentId.isEmpty) {
      return null;
    }
    for (final comment in _boardComments) {
      if (comment.commentId == commentId) {
        return comment;
      }
    }
    return null;
  }

  List<StubVideoCommentBox> stageCommentBoxesForClip(String clipId) {
    final clip = _timelineClip(clipId);
    return [
      if (clip != null)
        ...stageCommentBoxesFromComments(
          comments: _boardComments,
          clip: clip,
          playheadSeconds: playheadSeconds,
          labelTextOf: _stageCommentLabelText,
        ),
      ...pendingStageCommentBoxesForClip(clipId),
    ];
  }

  List<StubVideoCommentBox> pendingStageCommentBoxesForClip(String clipId) {
    if (clipId.isEmpty) {
      return const [];
    }
    final pending = _pendingCommentTargets;
    if (pending == null || pending.isEmpty) {
      return const [];
    }
    final boxes = <StubVideoCommentBox>[];
    for (final target in pending) {
      if (target.clipId != clipId) {
        continue;
      }
      final x = target.locator['x'];
      final y = target.locator['y'];
      final width = target.locator['width'];
      final height = target.locator['height'];
      if (x is! num || y is! num || width is! num || height is! num) {
        continue;
      }
      if (width <= 0 || height <= 0) {
        continue;
      }
      boxes.add(
        StubVideoCommentBox(
          left: x.toDouble(),
          top: y.toDouble(),
          width: width.toDouble(),
          height: height.toDouble(),
          playheadSeconds: playheadSeconds,
          labelText: '대상',
        ),
      );
    }
    return boxes;
  }

  bool doesPendingCommentTargetContainClip(String clipId) {
    if (clipId.isEmpty) {
      return false;
    }
    final pending = _pendingCommentTargets;
    if (pending == null) {
      return false;
    }
    return pending.any((target) => target.clipId == clipId);
  }

  /// 등록 전 타임라인 미리보기용. 시각이 있는 대기 대상만(타임라인 초).
  List<({String clipId, double startSeconds, double endSeconds})>
  get pendingCommentTargetPreviews {
    final pending = _pendingCommentTargets;
    if (pending == null) {
      return const [];
    }
    return [
      for (final target in pending)
        if (target.startNs != null)
          (
            clipId: target.clipId,
            startSeconds: secondsFromNanoseconds('${target.startNs}'),
            endSeconds: secondsFromNanoseconds(
              '${target.endNs ?? target.startNs}',
            ),
          ),
    ];
  }

  bool doesPendingCommentTargetContainMark(CommentBoardMark mark) {
    final targets = _commentMarkTargets(mark);
    if (targets.isEmpty) {
      return false;
    }
    final pending = _pendingCommentTargets;
    if (pending == null || pending.isEmpty) {
      return false;
    }
    return targets.every(
      (target) => pending.any((existing) => existing.sameAs(target)),
    );
  }

  String _stageCommentLabelText(String labelValueId) {
    if (labelValueId.isEmpty) {
      return '라벨 없음';
    }
    final path = labelPathFrom(_labelRoots, labelValueId);
    if (path.isNotEmpty) {
      return path;
    }
    return '#$labelValueId';
  }

  bool get canAttachLabelToSelection =>
      isSelectedServerClip && _selectedLabelValueId.isNotEmpty;

  bool get canDetachLabelFromSelection {
    final clip = _timelineClip(_selectedClipId);
    return clip != null && clip.labelValueId.isNotEmpty;
  }

  TemporaryAttachmentBar? get activeVideoBar =>
      _videoBarFromClip(_activeVideoClip());

  /// legacy 1칸·mute용. 현재 활성 영상 클립의 트랙.
  String get activeVideoTrackId => _activeVideoClip()?.trackId ?? '';

  /// 비영상 클립에 대상 영상이 없을 때 스테이지 하단 안내.
  bool get showsMissingTargetVideoBanner => _showsMissingTargetVideoBanner;

  List<String> get monitoredTrackIds {
    final validTrackIds = {for (final track in timelineTracks) track.trackId};
    return [
      for (final trackId in _monitoredTrackIds)
        if (validTrackIds.contains(trackId) && trackHasVideo(trackId)) trackId,
    ];
  }

  String get focusedMonitorTrackId {
    final trackIds = monitoredTrackIds;
    if (trackIds.isEmpty) {
      return '';
    }
    if (trackIds.contains(_focusedMonitorTrackId)) {
      return _focusedMonitorTrackId;
    }
    return trackIds.first;
  }

  String get chartExpandedClipId => _chartSession.clipId;
  ClipChartKind? get expandedChartKind => _chartSession.kind;
  bool get isTimeseriesChartLoading => _chartSession.isTimeseriesLoading;
  String get timeseriesChartError => _chartSession.timeseriesError;
  WaveformSeriesBundle get timeseriesSeries => _chartSession.timeseriesSeries;
  bool get isAudioChartLoading => _chartSession.isAudioLoading;
  String get audioChartError => _chartSession.audioError;
  List<double> get audioAmplitudes => _chartSession.audioAmplitudes;

  int? get timeseriesSelectedTimeMs {
    final clip = _timelineClip(_chartSession.clipId);
    if (clip == null) {
      return null;
    }
    final start = secondsFromNanoseconds(clip.startNanoseconds);
    final end = secondsFromNanoseconds(clip.endNanoseconds);
    if (end <= start) {
      return 0;
    }
    final local = (playheadSeconds - start).clamp(0.0, end - start);
    return (local * 1000).round();
  }

  double get spanSeconds => timelineSpanSecondsFromClips(
    timelineClips,
    emptySpanSeconds: EMPTY_SPAN_SECONDS,
  );

  String get playheadLabel => formatPlayheadClock(playheadSeconds);
  String get spanLabel => formatPlayheadClock(spanSeconds);
  String get timelineName => _timeline.name;
  String get timelineDescription => _timeline.description;
  String get timelineCreatedByDisplayName => _timeline.createdByDisplayName;
  String get timelineUpdatedByDisplayName => _timeline.updatedByDisplayName;

  String get pageTitle {
    final workName = _workName.trim();
    if (workName.isNotEmpty) {
      return workName;
    }
    return jobId;
  }

  bool get isVideoPlaying => _playhead.isPlaying;
  bool get wantsPlayback => _playhead.wantsPlayback;
  int get playbackToken => _playbackToken;

  String get assetsSearchQuery => _assetsSearchQuery;
  String get timelineHint => _timelineHint;

  bool get hasTimelineHint => _timelineHint.isNotEmpty;
  String get selectedLabelValueId => _selectedLabelValueId;
  bool get isLoadingLabels => _isLoadingLabels;
  String get labelMessage => _labelMessage;
  bool get canDeleteSelection => _selectedClipId.isNotEmpty;
  bool get isSelectedServerClip => _timelineClip(_selectedClipId) != null;
  bool get isRelationMode => _isRelationMode;
  bool get isCommentTargetSelectMode => _isCommentTargetSelectMode;
  int get pendingCommentTargetCount => _pendingCommentTargets?.length ?? 0;
  String get pendingCommentTargetsKey {
    final pending = _pendingCommentTargets;
    if (pending == null || pending.isEmpty) {
      return '';
    }
    return [
      for (final target in pending)
        [
          target.kind.name,
          target.clipId,
          target.jobId,
          target.commentId,
          '${target.startNs}',
          '${target.endNs}',
          '${target.locator['x']}',
          '${target.locator['y']}',
          '${target.locator['width']}',
          '${target.locator['height']}',
        ].join(':'),
    ].join('|');
  }

  String get relationPrompt {
    if (!_isRelationMode) {
      return '';
    }
    if (_relationAnchorClipId.isEmpty) {
      return 'Relation 모드 — 첫 번째 클립을 클릭하세요';
    }
    return 'Relation 모드 — 두 번째 클립을 클릭하세요';
  }

  String get selectedClipId => _selectedClipId;
  Set<String> get relationSelectedClipIds => _relationSelectedClipIds;
  bool get isClipDetailLoading => _isClipDetailLoading;
  String get clipDetailMessage => _clipDetailMessage;
  List<ClipField> get clipDetailFields =>
      _clipDetail?.fields ?? const <ClipField>[];
  InferencePanelPhase get inferencePhase => _inferencePhase;
  bool get isInferenceVisible => _inferencePhase != InferencePanelPhase.hidden;
  int? get vectorSaveNoticeTrackCount => _vectorSaveTrackCount;
  int get commentListReloadCount => _commentListReloadCount;
  bool get isInferenceMinimized => _isInferenceMinimized;
  double get inferenceOffsetX => _inferenceOffsetX;
  double get inferenceOffsetY => _inferenceOffsetY;
  String get inferenceModelName => _inferenceModelName;
  String get inferenceMessage => _inferenceMessage;
  double get inferenceProgressValue {
    final ratio = _inferenceProgressPercent / 100;
    if (ratio < 0) {
      return 0;
    }
    if (ratio > 1) {
      return 1;
    }
    return ratio;
  }

  String get inferenceRemainingLabel {
    if (_inferenceRemainingSeconds <= 0) {
      return '알 수 없음';
    }
    return '남은 시간 $_inferenceRemainingSeconds초';
  }

  bool get canCancelInference =>
      _activeRunId.isNotEmpty &&
      (_inferencePhase == InferencePanelPhase.queued ||
          _inferencePhase == InferencePanelPhase.running);
  List<AskTurn> get askTurns => List.unmodifiable(_askTurns);
  bool get isAsking => _isAsking;
  bool get isLoadingAskHistory => _isLoadingAskHistory;
  List<LabelNode> get labelRoots {
    final sorted = List<LabelNode>.from(_labelRoots);
    sorted.sort((left, right) {
      final leftIndex = _preferredLabelRootIndex(left.name);
      final rightIndex = _preferredLabelRootIndex(right.name);
      if (leftIndex != rightIndex) {
        return leftIndex.compareTo(rightIndex);
      }
      return left.name.compareTo(right.name);
    });
    return List.unmodifiable(sorted);
  }

  TimelineClip? get selectedTimelineClip => _timelineClip(_selectedClipId);
  List<SampleLayerSummary> get sampleLayers => List.unmodifiable(_sampleLayers);

  TimelineSampleClip? get selectedClip {
    final timelineClip = _timelineClip(_selectedClipId);
    if (timelineClip == null) {
      return null;
    }
    return TimelineSampleClip(
      clipId: timelineClip.clipId,
      trackId: timelineClip.trackId,
      trackLabel: _trackName(timelineClip.trackId),
      text: clipCaption(timelineClip),
      startSeconds: secondsFromNanoseconds(timelineClip.startNanoseconds),
      endSeconds: secondsFromNanoseconds(timelineClip.endNanoseconds),
      showsAiBadge: timelineClip.showsToolMark,
      isDashed: false,
      hasLabel: timelineClip.labelValueId.isNotEmpty,
    );
  }

  double get trackWidth {
    final width = spanSeconds * pixelsPerSecond;
    if (width < MIN_TRACK_WIDTH) {
      return MIN_TRACK_WIDTH;
    }
    return width;
  }

  String get coveringAudioMediaUrl => coveringAudioClip?.playbackUrl ?? '';

  int get coveringAudioSeekMilliseconds {
    final clip = coveringAudioClip;
    if (clip == null) {
      return 0;
    }
    return fileSeekMillisecondsAt(
      clip: clipPlaybackInputFrom(clip),
      playheadSeconds: playheadSeconds,
      fallbackLocalSeconds:
          playheadSeconds - secondsFromNanoseconds(clip.startNanoseconds),
    );
  }

  double get coveringAudioPlaybackRate {
    final clip = coveringAudioClip;
    if (clip == null) {
      return timelinePlaybackRate;
    }
    return playbackRateAt(
      clip: clipPlaybackInputFrom(clip),
      playheadSeconds: playheadSeconds,
      timelinePlaybackRate: timelinePlaybackRate,
    );
  }

  /// 차트 펼침 중 보드 가로 폭으로 타임라인 줌을 맞춘다.
  void didUpdateTimelineViewportWidth(double viewportWidth) {
    if (!_chartSession.isExpanded || viewportWidth <= 0) {
      return;
    }
    if ((viewportWidth - _chartZoomViewportWidth).abs() < 1) {
      return;
    }
    _chartZoomViewportWidth = viewportWidth;
    final before = _pixelsPerSecond;
    _zoomTimelineToChartClip(viewportWidth: viewportWidth);
    if ((before - _pixelsPerSecond).abs() >= 0.01) {
      notifyListeners();
    }
  }

  /// GetTimeline까지 블로킹한 뒤 보드를 그리고, 첨·라벨·도구·오버레이는 백그라운드.
  Future<void> openTimeline({
    String initialCommentId = '',
    String initialFocusClipId = '',
  }) async {
    _isLoading = true;
    _hasError = false;
    _errorMessage = '';
    _side = VideoMultimodalSide.none;
    _overlayEpoch += 1;
    _collapseChart();
    notifyListeners();
    if (jobId.isEmpty) {
      _timeline = JobTimeline.empty;
      _attachments = const [];
      _bars = const [];
      _resetAssetsPageState();
      _clearOverlayBodies();
      _noticeText = '작업을 열지 못했습니다.';
      _isLoading = false;
      notifyListeners();
      return;
    }
    final timelineOk = await _fetchGetTimeline();
    _isLoading = false;
    notifyListeners();
    if (!timelineOk || _isClosed) {
      return;
    }
    await _loadOpenTimelineBackground();
    if (_isClosed) {
      return;
    }
    if (initialFocusClipId.isNotEmpty) {
      didSelectSampleClip(initialFocusClipId);
      return;
    }
    if (initialCommentId.isNotEmpty) {
      _selectInitialComment(initialCommentId);
    }
  }

  void _selectInitialComment(String commentId) {
    for (final mark in _commentBoardMarks) {
      if (mark.commentId == commentId) {
        didSelectCommentBoardMark(mark);
        return;
      }
    }
    final comment = boardCommentById(commentId);
    if (comment != null) {
      didSelectSideComment(comment);
      _side = VideoMultimodalSide.comments;
      notifyListeners();
      return;
    }
    _selectedCommentId = commentId;
    _side = VideoMultimodalSide.comments;
    notifyListeners();
  }

  /// 코멘트 사이드 목록에서 코멘트를 선택했을 때 타임라인 위치 이동·관계 연결선 강조를 맞춘다.
  void didSelectSideComment(ScreenComment comment) {
    if (_isClosed) {
      return;
    }
    _selectedCommentId = comment.commentId;
    final relationClipIds = {
      for (final target in comment.targets)
        if (target.clipId.isNotEmpty) target.clipId,
    };
    if (relationClipIds.length >= 2) {
      _relationSelectedClipIds = relationClipIds;
      _selectedClipId = relationClipIds.first;
      notifyListeners();
      return;
    }
    _relationSelectedClipIds = const {};
    final boardComment = boardCommentById(comment.commentId);
    final resolvedClipId = _resolveCommentClipId(comment, boardComment);
    final resolvedPlayheadNs = comment.playheadNs ?? boardComment?.playheadNs;
    final hasAssetClip = _videoClipForAsset(comment.videoAssetId) != null;
    if (resolvedClipId.isNotEmpty || hasAssetClip) {
      didPlayCommentTarget(
        clipId: resolvedClipId,
        playheadNs: resolvedPlayheadNs,
        videoAssetId: comment.videoAssetId,
      );
      return;
    }
    if (resolvedPlayheadNs != null) {
      didSeekToSeconds(secondsFromNanoseconds('$resolvedPlayheadNs'));
      return;
    }
    notifyListeners();
  }

  String _resolveCommentClipId(
    ScreenComment comment,
    ScreenComment? boardComment,
  ) {
    if (comment.playClipId.isNotEmpty) {
      return comment.playClipId;
    }
    if (boardComment != null && boardComment.playClipId.isNotEmpty) {
      return boardComment.playClipId;
    }
    for (final target in comment.targets) {
      if (target.clipId.isNotEmpty) {
        return target.clipId;
      }
      if (target.assetId.isNotEmpty) {
        for (final clip in _timeline.clips) {
          if (clip.assetId == target.assetId) {
            return clip.clipId;
          }
        }
      }
    }
    return '';
  }

  Future<bool> _fetchGetTimeline() async {
    try {
      _timeline = await _getJobTimelineUseCase.execute(jobId: jobId);
      final name = _timeline.name.trim();
      if (_workName.isEmpty && name.isNotEmpty) {
        _workName = name;
      }
      _playhead.clampToSpan(spanSeconds);
      return true;
    } on JobTimelineException catch (error) {
      _hasError = true;
      _errorMessage = error.message;
      _timeline = JobTimeline.empty;
      return false;
    } catch (error) {
      _hasError = true;
      _errorMessage = error.toString();
      _timeline = JobTimeline.empty;
      return false;
    }
  }

  Future<void> _loadOpenTimelineBackground() async {
    await Future.wait<void>([
      _loadSideAssets(),
      _ensureLabels(),
      _restoreActiveToolRunInBackground(),
      _loadJobPasses(),
      _loadCommentBoardMarks(),
    ]);
    if (!_isClosed) {
      notifyListeners();
    }
  }

  Future<void> _loadCommentBoardMarks() {
    if (jobId.isEmpty || _isClosed) {
      return Future.value();
    }
    final inFlight = _inFlightLoadCommentBoardMarks;
    if (inFlight != null) {
      return inFlight;
    }
    final future = _runLoadCommentBoardMarks();
    _inFlightLoadCommentBoardMarks = future;
    future.whenComplete(() {
      if (identical(_inFlightLoadCommentBoardMarks, future)) {
        _inFlightLoadCommentBoardMarks = null;
      }
    });
    return future;
  }

  Future<void> _runLoadCommentBoardMarks() async {
    try {
      final onTimeline = await _listScreenCommentsUseCase.execute(
        jobId: jobId,
        onTimeline: true,
        includePlacements: true,
      );
      if (_isClosed) {
        return;
      }
      _boardComments = onTimeline;
      _commentBoardMarks = commentBoardMarksFromComments(_boardComments);
      _commentRelationLinks = commentRelationLinksFromComments(_boardComments);
    } catch (_) {
      if (_isClosed) {
        return;
      }
      _boardComments = const [];
      _commentBoardMarks = const [];
      _commentRelationLinks = const [];
    }
    _boardCommentsRevision += 1;
  }

  /// 눈금자 깃발·클립 바 다이아몬드 공통 탭: 클립 선택·재생, 코멘트 사이드 연다.
  void didSelectCommentBoardMark(CommentBoardMark mark) {
    if (_isClosed) {
      return;
    }
    _selectedCommentId = mark.commentId;
    final comment = boardCommentById(mark.commentId);
    final clipId = (comment != null && comment.playClipId.isNotEmpty)
        ? comment.playClipId
        : mark.clipId;
    final videoAssetId = comment?.videoAssetId ?? '';
    final playheadNs =
        comment?.playheadNs ??
        int.tryParse(nanosecondsFromSeconds(mark.startSeconds));
    if (clipId.isNotEmpty || videoAssetId.isNotEmpty) {
      didPlayCommentTarget(
        clipId: clipId,
        playheadNs: playheadNs,
        videoAssetId: videoAssetId,
      );
    } else {
      didSeekToSeconds(mark.startSeconds);
    }
    _side = VideoMultimodalSide.comments;
    _isTrackMenuOpen = false;
    _noteScreenCommentChange();
    notifyListeners();
  }

  Future<void> _loadJobPasses() async {
    if (jobId.isEmpty || _isClosed) {
      return;
    }
    try {
      _passes = await _listJobPassesUseCase.execute(jobId: jobId);
    } catch (_) {
      _passes = const [];
    }
  }

  Future<void> ensureJobPasses() async {
    if (_passes.isNotEmpty || jobId.isEmpty || _isClosed) {
      return;
    }
    await _loadJobPasses();
    if (!_isClosed) {
      notifyListeners();
    }
  }

  Future<void> _loadSideAssets() async {
    _isLoadingAttachments = true;
    notifyListeners();
    try {
      await _loadAssetsPage(1);
    } catch (error) {
      _resetAssetsPageState();
      if (!_hasError) {
        _noticeText = error.toString();
      }
    } finally {
      _isLoadingAttachments = false;
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<void> didSelectAssetsPage(int page) async {
    if (page < 1 || page == _assetsPageIndex || _isClosed || jobId.isEmpty) {
      return;
    }
    await _loadAssetsPage(page);
  }

  Future<void> didTapResetAssets() async {
    if (jobId.isEmpty || _isClosed || _isLoadingAssetsPage) {
      return;
    }
    _assetsSearchQuery = '';
    _resetAssetsPageCache();
    notifyListeners();
    await _loadAssetsPage(1);
  }

  Future<void> didTapDetachAsset(String assetId) async {
    final id = assetId.trim();
    if (jobId.isEmpty || id.isEmpty || _isClosed) {
      return;
    }
    await _jobAdminUseCase.detachAsset(jobId: jobId, assetId: id);
    if (_isClosed) {
      return;
    }
    await _loadAssetsPage(_assetsPageIndex);
  }

  Future<AssetLookupPage> listAttachCandidates({
    required String query,
    required String kindCode,
    required bool unattachedOnly,
    required String pageToken,
  }) {
    return _listAssetLookupPageUseCase.execute(
      kindCode: kindCode,
      query: query,
      equipmentId: '',
      unattachedOnly: unattachedOnly,
      pageSize: 50,
      pageToken: pageToken,
    );
  }

  Future<void> didTapAttachAsset({
    required String assetId,
    required String passId,
  }) async {
    await didTapAttachAssets(assetIds: [assetId], passId: passId);
  }

  /// AttachAsset는 파일당 1회이므로 여러 개는 순서대로 붙인 뒤 목록을 한 번 다시 받는다.
  Future<void> didTapAttachAssets({
    required List<String> assetIds,
    required String passId,
  }) async {
    if (jobId.isEmpty || assetIds.isEmpty || _isClosed) {
      return;
    }
    for (final assetId in assetIds) {
      final id = assetId.trim();
      if (id.isEmpty || _isClosed) continue;
      await _jobAdminUseCase.attachAsset(
        jobId: jobId,
        assetId: id,
        passId: passId,
      );
    }
    if (_isClosed) {
      return;
    }
    _resetAssetsPageCache();
    await _loadAssetsPage(1);
  }

  Future<void> _loadAssetsPage(int page) async {
    if (jobId.isEmpty || _isClosed) {
      return;
    }
    final targetPage = page < 1 ? 1 : page;
    final epoch = ++_assetsPageLoadEpoch;
    _isLoadingAssetsPage = true;
    notifyListeners();
    try {
      final token = await _ensureAssetsPageToken(targetPage);
      if (epoch != _assetsPageLoadEpoch || _isClosed) {
        return;
      }
      final result = await _listAssetLookupPageUseCase.execute(
        kindCode: '',
        query: _assetsSearchQuery.trim(),
        equipmentId: '',
        unattachedOnly: false,
        jobId: jobId,
        pageSize: _assetsPageSize,
        pageToken: token,
      );
      if (epoch != _assetsPageLoadEpoch || _isClosed) {
        return;
      }
      _assetsPageIndex = targetPage;
      _assetsPageRows = [
        for (final row in result.rows) _workAttachmentFromLookupRow(row),
      ];
      _attachments = _assetsPageRows;
      _bars = [
        ...chainAttachmentBars(_attachments, WorkAttachmentType.video),
        ...chainAttachmentBars(_attachments, WorkAttachmentType.audio),
      ];
      if (result.totalCount > 0) {
        _assetsTotalCount = result.totalCount;
      } else if (result.rows.isEmpty && targetPage == 1) {
        _assetsTotalCount = 0;
      }
      if (result.nextPageToken.isNotEmpty) {
        _assetsPageTokenByPage[targetPage + 1] = result.nextPageToken;
      }
    } catch (error) {
      if (epoch != _assetsPageLoadEpoch || _isClosed) {
        return;
      }
      if (_noticeText.isEmpty) {
        _noticeText = error.toString();
      }
    } finally {
      if (epoch == _assetsPageLoadEpoch) {
        _isLoadingAssetsPage = false;
        if (!_isClosed) {
          notifyListeners();
        }
      }
    }
  }

  Future<String> _ensureAssetsPageToken(int page) async {
    final cached = _assetsPageTokenByPage[page];
    if (cached != null) {
      return cached;
    }
    var knownPage = 1;
    for (final entry in _assetsPageTokenByPage.entries) {
      if (entry.key < page && entry.key > knownPage) {
        knownPage = entry.key;
      }
    }
    var cursorPage = knownPage;
    while (cursorPage < page) {
      final token = _assetsPageTokenByPage[cursorPage];
      if (token == null) {
        break;
      }
      final result = await _listAssetLookupPageUseCase.execute(
        kindCode: '',
        query: _assetsSearchQuery.trim(),
        equipmentId: '',
        unattachedOnly: false,
        jobId: jobId,
        pageSize: _assetsPageSize,
        pageToken: token,
      );
      if (result.nextPageToken.isEmpty) {
        _assetsPageTokenByPage[cursorPage + 1] = '';
        break;
      }
      _assetsPageTokenByPage[cursorPage + 1] = result.nextPageToken;
      if (result.totalCount > 0) {
        _assetsTotalCount = result.totalCount;
      }
      cursorPage += 1;
      if (_assetsPageTokenByPage.containsKey(page)) {
        break;
      }
    }
    return _assetsPageTokenByPage[page] ?? '';
  }

  void _resetAssetsPageCache() {
    _assetsPageTokenByPage
      ..clear()
      ..[1] = '';
    _assetsPageIndex = 1;
    _assetsPageRows = const [];
    _assetsTotalCount = 0;
  }

  void _resetAssetsPageState() {
    _resetAssetsPageCache();
    _assetsPageSize = ASSETS_DEFAULT_PAGE_SIZE;
    _isLoadingAssetsPage = false;
    _assetsPageLoadEpoch += 1;
  }

  WorkAttachment _workAttachmentFromLookupRow(AssetLookupRow row) {
    return WorkAttachment(
      attachmentId: row.assetId,
      jobId: jobId,
      fileType: _fileTypeFromKindCode(row.kindCode, row.fileName),
      fileName: row.fileName,
      note: '',
      content: row.contentUrl,
      durationNs: row.durationNs?.toString() ?? '',
      clipKind: _clipKindFromKindCode(row.kindCode),
    );
  }

  WorkAttachmentType _fileTypeFromKindCode(String kindCode, String fileName) {
    switch (kindCode) {
      case 'video':
        return WorkAttachmentType.video;
      case 'audio':
        return WorkAttachmentType.audio;
      case 'image':
        return WorkAttachmentType.image;
      case 'document':
        return WorkAttachmentType.fromFileName(fileName) ??
            WorkAttachmentType.pdf;
      default:
        return WorkAttachmentType.fromFileName(fileName) ??
            WorkAttachmentType.text;
    }
  }

  TimelineClipKind? _clipKindFromKindCode(String kindCode) {
    switch (kindCode.trim().toLowerCase()) {
      case 'video':
        return TimelineClipKind.video;
      case 'audio':
        return TimelineClipKind.audio;
      case 'image':
        return TimelineClipKind.image;
      case 'document':
      case 'pdf':
        return TimelineClipKind.pdf;
      case 'timeseries':
        return TimelineClipKind.timeseries;
      case 'point_cloud':
      case 'pointcloud':
        return TimelineClipKind.pointCloud;
      case 'subtitle':
        return TimelineClipKind.subtitle;
      default:
        return null;
    }
  }

  Future<void> _restoreActiveToolRunInBackground() async {
    try {
      await _restoreActiveToolRun();
    } on ToolRunException catch (error) {
      if (_noticeText.isEmpty) {
        _noticeText = error.message;
      }
    } catch (error) {
      if (_noticeText.isEmpty) {
        _noticeText = error.toString();
      }
    }
  }

  /// 가이드 §6·§6.2: `T`는 틱만. 파일 시계는 드리프트 시 seek만. 비포커스 무시.
  void didReceiveVideoClock({
    required String mediaUrl,
    required double localSeconds,
    required bool isPlaying,
    String trackId = '',
  }) {
    if (!_playhead.wantsPlayback || _doesPrimaryCoveringNeedStepSeek()) {
      return;
    }
    final clip = _clockClipForVideo(mediaUrl: mediaUrl, trackId: trackId);
    if (clip == null) {
      return;
    }
    final expected = clipFilePositionAt(
      clip: clipPlaybackInputFrom(clip),
      playheadSeconds: playheadSeconds,
    );
    if (expected == null) {
      return;
    }
    if (!doesFileDriftBeyond(
      fileSeconds: localSeconds,
      expectedFileSeconds: expected.fileSeconds,
    )) {
      return;
    }
    final now = DateTime.now();
    if (now.difference(_lastDriftSeekAt) < _DRIFT_SEEK_COOLDOWN) {
      return;
    }
    _lastDriftSeekAt = now;
    _seekToken += 1;
    notifyListeners();
  }

  TimelineClip? _clockClipForVideo({
    required String mediaUrl,
    required String trackId,
  }) {
    if (monitoredTrackIds.isNotEmpty) {
      final focusedId = focusedMonitorTrackId;
      if (trackId.isEmpty || trackId != focusedId) {
        return null;
      }
      final clip = _coveringVideoOnTrack(focusedId, playheadSeconds);
      if (clip == null || clip.playbackUrl != mediaUrl) {
        return null;
      }
      return clip;
    }
    final playing = _activeVideoClip();
    if (playing == null || playing.playbackUrl != mediaUrl) {
      return null;
    }
    return playing;
  }

  int fileSeekMilliseconds(TemporaryAttachmentBar video) {
    final clip = _clipForBar(video);
    return fileSeekMillisecondsAt(
      clip: clip == null ? null : clipPlaybackInputFrom(clip),
      playheadSeconds: playheadSeconds,
      fallbackLocalSeconds: playheadSeconds - video.startSeconds,
    );
  }

  double playbackRateFor(TemporaryAttachmentBar video) {
    final clip = _clipForBar(video);
    return playbackRateAt(
      clip: clip == null ? null : clipPlaybackInputFrom(clip),
      playheadSeconds: playheadSeconds,
      timelinePlaybackRate: timelinePlaybackRate,
    );
  }

  int? fileContentEndMilliseconds(TemporaryAttachmentBar video) {
    final clip = _clipForBar(video);
    if (clip == null) {
      return null;
    }
    return clipFileContentEndMilliseconds(clip: clipPlaybackInputFrom(clip));
  }

  bool doesPlaybackUseStepSeek(TemporaryAttachmentBar video) {
    return doesRequireStepSeek(playbackRateFor(video));
  }

  /// `T`를 덮는 음성 클립(트랙 무관). 겹치면 clipId가 큰 쪽.
  TimelineClip? get coveringAudioClip => _coveringAudioAt(playheadSeconds);
  TimelineClip? _coveringAudioAt(double seconds) {
    final covering = <TimelineClip>[];
    for (final clip in timelineClips) {
      if (clip.kind != TimelineClipKind.audio ||
          clip.playbackUrl.isEmpty ||
          !isTrackVisible(clip.trackId) ||
          !doesClipCoverSeconds(clip, seconds)) {
        continue;
      }
      covering.add(clip);
    }
    if (covering.isEmpty) {
      return null;
    }
    covering.sort((left, right) => compareTimelineClipId(right, left));
    return covering.first;
  }

  void didTapCycleTimelinePlaybackRate() {
    _playhead.cycleTimelinePlaybackRate();
    _playbackToken += 1;
    _coveringVideoClipId = '';
    _syncPlayheadClock();
    notifyListeners();
  }

  void didSelectTimelineTrack(String trackId) {
    if (!isServerTimelineTrack(trackId)) {
      return;
    }
    _selectedTrackId = trackId;
    _selectedClipId = '';
    _selectedAttachmentId = '';
    _relationSelectedClipIds = const {};
    _dropClipDetail();
    notifyListeners();
  }

  void didSelectSampleClip(String clipId) {
    final timelineClip = _timelineClip(clipId);
    if (timelineClip == null) {
      return;
    }
    final previousVideo = _activeVideoClip();
    final retainStageVideo =
        timelineClip.kind != TimelineClipKind.video &&
        timelineClip.kind != TimelineClipKind.pose;
    _selectedClipId = clipId;
    _selectedTrackId = '';
    _relationSelectedClipIds = const {};
    _clearPoseOverlayOnly();
    if (timelineClip.kind == TimelineClipKind.pose) {
      _playbackVideoClip = null;
      _playbackToken += 1;
    } else if (retainStageVideo) {
      _retainedStageVideoClip = previousVideo;
    } else {
      _retainedStageVideoClip = null;
    }
    _showsMissingTargetVideoBanner = false;
    _side = VideoMultimodalSide.properties;
    _prepareChartIfNeeded(timelineClip);
    didSeekToSeconds(secondsFromNanoseconds(timelineClip.startNanoseconds));
    unawaited(_loadClipDetail(clipId));
  }

  /// 코멘트가 가리키는 클립을 고르고, 그 시각의 영상을 재생한다.
  /// 클립이 타임라인에 없으면 같은 영상의 클립을 찾는다.
  void didPlayCommentTarget({
    required String clipId,
    int? playheadNs,
    String videoAssetId = '',
  }) {
    final selected = _timelineClip(clipId);
    final assetClip = _videoClipForAsset(videoAssetId);
    final clip = selected ?? assetClip;
    if (clip == null) {
      _noticeText = '재생할 영상을 찾지 못했습니다.';
      notifyListeners();
      return;
    }
    _selectedClipId = clip.clipId;
    _selectedTrackId = '';
    _showsMissingTargetVideoBanner = false;
    _clearPosePlayback();
    final seconds = playheadNs == null
        ? secondsFromNanoseconds(clip.startNanoseconds)
        : secondsFromNanoseconds('$playheadNs');
    if (clip.kind != TimelineClipKind.video) {
      _retainedStageVideoClip = _coveringVideoAt(seconds) ?? assetClip;
    }
    _playhead.seekTo(
      seconds,
      spanSeconds: spanSeconds,
      resumeIfWasPlaying: false,
    );
    _playhead.play(spanSeconds: spanSeconds);
    _coveringVideoClipId = '';
    _playbackToken += 1;
    _seekToken += 1;
    _syncPlayheadClock();
    _noteScreenCommentChange();
    notifyListeners();
  }

  TimelineClip? _videoClipForAsset(String assetId) {
    if (assetId.isEmpty) {
      return null;
    }
    for (final track in _timeline.tracks) {
      for (final clip in track.clips) {
        if (clip.assetId == assetId && clip.kind == TimelineClipKind.video) {
          return clip;
        }
      }
    }
    return null;
  }

  TimelineClip? _coveringVideoAt(double seconds) {
    for (final clip in timelineClips) {
      if (clip.kind != TimelineClipKind.video ||
          clip.playbackUrl.isEmpty ||
          !doesClipCoverSeconds(clip, seconds)) {
        continue;
      }
      return clip;
    }
    return null;
  }

  Future<void> _loadClipDetail(String clipId) async {
    final epoch = ++_clipDetailEpoch;
    _clipDetailMessage = '';
    final cached = _clipDetailCache.get(clipId);
    if (cached != null) {
      _clipDetailLoadGate.clearPending();
      _clipDetail = cached;
      _isClipDetailLoading = false;
      notifyListeners();
      await _applyLoadedClipDetail(cached, epoch);
      return;
    }
    _isClipDetailLoading = true;
    _clipDetail = null;
    notifyListeners();
    if (!_clipDetailLoadGate.tryBegin(clipId)) {
      return;
    }
    try {
      await _fetchClipDetailNetwork(clipId, epoch);
      while (!_isClosed) {
        final pending = _clipDetailLoadGate.takePendingMatching(
          _selectedClipId,
        );
        if (pending == null) {
          break;
        }
        final pendingEpoch = _clipDetailEpoch;
        final pendingCached = _clipDetailCache.get(pending);
        if (pendingCached != null) {
          if (pendingEpoch != _clipDetailEpoch ||
              _isClosed ||
              pending != _selectedClipId) {
            continue;
          }
          _clipDetail = pendingCached;
          _isClipDetailLoading = false;
          notifyListeners();
          await _applyLoadedClipDetail(pendingCached, pendingEpoch);
          continue;
        }
        await _fetchClipDetailNetwork(pending, pendingEpoch);
      }
    } finally {
      _clipDetailLoadGate.end();
      final leftover = _clipDetailLoadGate.takeLeftover();
      if (leftover != null && !_isClosed) {
        unawaited(_loadClipDetail(leftover));
      }
    }
  }

  Future<void> _fetchClipDetailNetwork(String clipId, int epoch) async {
    try {
      final detail = await _clipDetailCache.getOrLoad(
        clipId,
        () => _getClipUseCase.execute(clipId: clipId),
      );
      if (epoch != _clipDetailEpoch || _isClosed) {
        return;
      }
      if (detail.clipId != _selectedClipId) {
        return;
      }
      _clipDetail = detail;
      _isClipDetailLoading = false;
      notifyListeners();
      await _applyLoadedClipDetail(detail, epoch);
    } on JobTimelineException catch (error) {
      if (epoch != _clipDetailEpoch || _isClosed) {
        return;
      }
      if (clipId != _selectedClipId) {
        return;
      }
      _clipDetailMessage = error.message;
      _isClipDetailLoading = false;
      notifyListeners();
    } catch (error) {
      if (epoch != _clipDetailEpoch || _isClosed) {
        return;
      }
      if (clipId != _selectedClipId) {
        return;
      }
      _clipDetailMessage = error.toString();
      _isClipDetailLoading = false;
      notifyListeners();
    }
  }

  Future<void> _applyLoadedClipDetail(ClipDetail detail, int epoch) async {
    final clip = _timelineClip(detail.clipId);
    final needsPoseBody = detail.isPose || clip?.kind == TimelineClipKind.pose;
    if (clip != null && needsPoseBody) {
      await _ensureOverlayBodiesForSelection(clip, detail: detail);
    } else if (clip != null) {
      unawaited(
        _ensureOverlayBodiesForSelection(clip, detail: detail).then((_) {
          if (epoch != _clipDetailEpoch || _isClosed) {
            return;
          }
          notifyListeners();
        }),
      );
    }
    if (epoch != _clipDetailEpoch || _isClosed) {
      return;
    }
    if (detail.isPose) {
      _retainedStageVideoClip = null;
      _showsMissingTargetVideoBanner = false;
      await _startPosePlayback(detail, epoch);
    } else if (detail.isVideo) {
      _retainedStageVideoClip = null;
      _showsMissingTargetVideoBanner = false;
      _startVideoRange(detail);
    } else {
      _startTargetVideoPlayback(detail);
    }
    if (epoch != _clipDetailEpoch || _isClosed) {
      return;
    }
    if (clip != null) {
      _loadChartFor(clip, detail);
    }
    notifyListeners();
  }

  void _startVideoRange(ClipDetail detail) {
    if (!detail.isVideo) {
      return;
    }
    final clip = _timelineClip(detail.clipId);
    if (clip == null || clip.playbackUrl.isEmpty) {
      return;
    }
    final startNs = detail.timelineStartNs.isEmpty
        ? clip.startNs
        : detail.timelineStartNs;
    final endNs = detail.timelineEndNs.isEmpty
        ? clip.endNs
        : detail.timelineEndNs;
    if (!isOpenNanosecondInterval(startNs, endNs)) {
      return;
    }
    // 타임라인 covering이 이미 같은 URL이면 token만 올리지 않고 시크.
    final active = _activeVideoClip();
    if (active != null && active.playbackUrl == clip.playbackUrl) {
      didSeekToSeconds(secondsFromNanoseconds(startNs), resumePlayback: true);
      return;
    }
    _bindStageVideo(clip, seekStartNs: startNs);
  }

  /// 비영상 클립의 GetClip 대상 영상(targetClip+targetAsset)을 스테이지에 올린다.
  void _startTargetVideoPlayback(ClipDetail detail) {
    final video = _targetVideoClipFromDetail(detail);
    if (video == null) {
      _showsMissingTargetVideoBanner = true;
      return;
    }
    _showsMissingTargetVideoBanner = false;
    _retainedStageVideoClip = null;
    final seekStartNs = overlaySeekStartNs(detail, video);
    _bindStageVideo(video, seekStartNs: seekStartNs);
  }

  /// 같은 playbackUrl이면 클립·token을 갈아끼우지 않고 시크만 한다.
  void _bindStageVideo(TimelineClip video, {required String seekStartNs}) {
    final currentUrl = _playbackVideoClip?.playbackUrl ?? '';
    final activeUrl = _activeVideoClip()?.playbackUrl ?? '';
    final sameUrl =
        video.playbackUrl.isNotEmpty &&
        (video.playbackUrl == currentUrl || video.playbackUrl == activeUrl);
    if (!sameUrl) {
      _playbackVideoClip = video;
      _playbackToken += 1;
    } else if (_playbackVideoClip == null ||
        _playbackVideoClip!.playbackUrl != video.playbackUrl) {
      // covering만 같고 playback 슬롯이 비었으면 슬롯만 맞춘다(token 유지).
      _playbackVideoClip = video;
    }
    didSeekToSeconds(secondsFromNanoseconds(seekStartNs), resumePlayback: true);
  }

  TimelineClip? _targetVideoClipFromDetail(ClipDetail detail) {
    if (!detail.hasTargetClip || detail.targetClipKind != 'VIDEO') {
      return null;
    }
    if (!isOpenNanosecondInterval(
      detail.targetTimelineStartNs,
      detail.targetTimelineEndNs,
    )) {
      return null;
    }
    final placed = _timelineClip(detail.targetClipId);
    final playbackUrl = placed != null && placed.playbackUrl.isNotEmpty
        ? placed.playbackUrl
        : detail.targetAssetContentUrl;
    if (playbackUrl.isEmpty) {
      return null;
    }
    if (placed == null &&
        (!detail.hasTargetAsset || !detail.isTargetAssetVideo)) {
      return null;
    }
    return TimelineClip(
      clipId: detail.targetClipId,
      trackId: placed?.trackId ?? '',
      kind: TimelineClipKind.video,
      startNs: detail.targetTimelineStartNs.isNotEmpty
          ? detail.targetTimelineStartNs
          : (placed?.startNs ?? ''),
      endNs: detail.targetTimelineEndNs.isNotEmpty
          ? detail.targetTimelineEndNs
          : (placed?.endNs ?? ''),
      assetId: placed != null && placed.assetId.isNotEmpty
          ? placed.assetId
          : detail.targetAssetId,
      fileName: placed != null && placed.fileName.isNotEmpty
          ? placed.fileName
          : detail.targetAssetFileName,
      playbackUrl: playbackUrl,
      description: '',
      showsToolBadge: false,
      sourceStartNs: placed?.sourceStartNs ?? '',
      sourceEndNs: placed?.sourceEndNs ?? '',
      assetDurationNs: placed?.assetDurationNs ?? '',
      assetStartTimeNs: placed?.assetStartTimeNs ?? '',
      waveformUrl: placed?.waveformUrl ?? '',
    );
  }

  Future<void> _startPosePlayback(ClipDetail pose, int epoch) async {
    if (!pose.hasAsset) {
      _failPose(pose, '포즈 클립이 가리키는 파일이 없습니다.');
      return;
    }
    if (!pose.hasTargetClip) {
      _failPose(pose, '포즈의 대상 영상 클립이 없습니다.');
      return;
    }
    if (pose.targetClipKind != 'VIDEO') {
      _failPose(pose, '포즈의 대상 클립이 영상이 아닙니다.');
      return;
    }
    final poseJsonUrl = _poseJsonUrl(pose);
    if (poseJsonUrl.isEmpty) {
      _failPose(pose, '포즈 좌표 파일 주소가 없습니다.');
      return;
    }
    if (!isOpenNanosecondInterval(pose.timelineStartNs, pose.timelineEndNs)) {
      _failPose(pose, '포즈 클립의 시간 구간이 올바르지 않습니다.');
      return;
    }

    final video = _targetVideoClipFromDetail(pose);
    if (video == null || video.playbackUrl.isEmpty) {
      _failPose(pose, '포즈의 대상 영상 파일이 없습니다.');
      return;
    }
    if (!isOpenNanosecondInterval(video.startNs, video.endNs)) {
      _failPose(pose, '대상 영상의 시간 구간이 올바르지 않습니다.');
      return;
    }

    final poseOverlapsVideo = doTimelineIntervalsOverlap(
      pose.timelineStartNs,
      pose.timelineEndNs,
      video.startNs,
      video.endNs,
    );
    final overlayStartNs = poseOverlapsVideo
        ? pose.timelineStartNs
        : video.startNs;
    final overlayEndNs = poseOverlapsVideo ? pose.timelineEndNs : video.endNs;
    _bindStageVideo(video, seekStartNs: overlayStartNs);

    await _ensurePoseFrames(assetId: pose.assetId, url: poseJsonUrl);
    if (epoch != _clipDetailEpoch || _isClosed) {
      return;
    }
    final frames =
        _framesByAssetId[pose.assetId] ?? const <VideoOverlayFrame>[];
    if (frames.isEmpty) {
      _failPose(pose, '포즈 좌표 파일을 읽지 못했거나 표시할 좌표가 없습니다.');
      return;
    }
    _selectedPoseOverlay = TimelineOverlay(
      assetId: pose.assetId,
      kind: TimelineOverlayKind.pose,
      contentUrl: poseJsonUrl,
      timelineStartNs: overlayStartNs,
      timelineEndNs: overlayEndNs,
      sourceStartNs: pose.sourceStartNs,
      sourceEndNs: pose.sourceEndNs,
    );
    _selectedPoseFrames = frames;
  }

  /// 타임라인 overlay·pose 클립 URL을 우선하고, 없을 때만 GetClip asset URL.
  String _poseJsonUrl(ClipDetail pose) {
    final fromOverlay = _overlayContentUrl(pose.assetId);
    if (fromOverlay != null && fromOverlay.isNotEmpty) {
      return fromOverlay;
    }
    final poseClip = _timelineClip(pose.clipId);
    if (poseClip != null && poseClip.playbackUrl.isNotEmpty) {
      return poseClip.playbackUrl;
    }
    return pose.assetContentUrl;
  }

  void _failPose(ClipDetail pose, String message) {
    _clipDetailMessage = message;
  }

  TimelineClip? _activeVideoClip() {
    final selected = _timelineClip(_selectedClipId);
    if (selected != null && selected.kind != TimelineClipKind.video) {
      final playback = _playbackVideoClip;
      if (playback != null &&
          isTrackVisible(playback.trackId) &&
          doesClipCoverSeconds(playback, playheadSeconds)) {
        return playback;
      }
      if (selected.kind == TimelineClipKind.pose) {
        return null;
      }
      final onTrack = _videoOnSelectedTrack(playheadSeconds);
      if (onTrack != null) {
        return onTrack;
      }
      final retained = _retainedStageVideoClip;
      if (retained != null && isTrackVisible(retained.trackId)) {
        return retained;
      }
      return null;
    }
    return _videoOnSelectedTrack(playheadSeconds);
  }

  TimelineClip? _videoOnSelectedTrack(double seconds) {
    return _coveringVideoOnTrack(_resolvedTrackId(seconds), seconds);
  }

  /// 고른 클립이 없으면 플레이헤드를 덮는 영상이 있는 가장 위 트랙이다.
  String _resolvedTrackId(double seconds) {
    final selected = _timelineClip(_selectedClipId);
    if (selected != null && selected.trackId.isNotEmpty) {
      return selected.trackId;
    }
    for (final track in timelineTracks) {
      if (_coveringVideoOnTrack(track.trackId, seconds) != null) {
        return track.trackId;
      }
    }
    return '';
  }

  TimelineClip? _coveringVideoOnTrack(String trackId, double seconds) {
    if (trackId.isEmpty || !isTrackVisible(trackId)) {
      return null;
    }
    final covering = <TimelineClip>[];
    for (final clip in timelineClips) {
      if (clip.trackId != trackId ||
          clip.kind != TimelineClipKind.video ||
          clip.playbackUrl.isEmpty ||
          !doesClipCoverSeconds(clip, seconds)) {
        continue;
      }
      covering.add(clip);
    }
    if (covering.isEmpty) {
      return null;
    }
    final selected = _timelineClip(_selectedClipId);
    if (selected != null &&
        covering.any((clip) => clip.clipId == selected.clipId)) {
      return selected;
    }
    covering.sort((left, right) => compareTimelineClipId(right, left));
    return covering.first;
  }

  TimelineClip? _clipForBar(TemporaryAttachmentBar video) {
    // 모니터 칸은 트랙별 클립 id를 쓴다. mediaUrl만 같다고 선택 트랙으로 바꾸지 않는다.
    final byId = _timelineClip(video.attachmentId);
    if (byId != null) {
      return byId;
    }
    final playing = _activeVideoClip();
    if (playing != null && playing.playbackUrl == video.mediaUrl) {
      return playing;
    }
    return null;
  }

  void _dropClipDetail() {
    _clipDetailEpoch += 1;
    _isClipDetailLoading = false;
    _clipDetailLoadGate.clearPending();
    _clipDetailMessage = '';
    _clipDetail = null;
    _retainedStageVideoClip = null;
    _showsMissingTargetVideoBanner = false;
    _clearPosePlayback();
  }

  void _clearPoseOverlayOnly() {
    _selectedPoseOverlay = null;
    _selectedPoseFrames = const [];
  }

  void _clearPosePlayback() {
    _clearPoseOverlayOnly();
    _playbackVideoClip = null;
    _playhead.pause();
    _playbackToken += 1;
  }

  void didTapBar(String attachmentId) {
    WorkAttachment? attachment = _attachmentById(attachmentId);
    TemporaryAttachmentBar? bar;
    for (final candidate in _bars) {
      if (candidate.attachmentId == attachmentId) {
        bar = candidate;
        break;
      }
    }
    if (attachment == null && bar == null) {
      return;
    }
    _selectedAttachmentId = attachmentId;
    if (_timelineClip(_selectedClipId) == null) {
      _selectedClipId = '';
    }
    _side = VideoMultimodalSide.properties;
    _isTrackMenuOpen = false;
    if (bar != null) {
      didSeekToSeconds(bar.startSeconds);
      return;
    }
    notifyListeners();
  }

  void didSeekToSeconds(double seconds, {bool? resumePlayback}) {
    final wasPlaying =
        resumePlayback ?? (_playhead.wantsPlayback || _playhead.isPlaying);
    _playhead.seekTo(
      seconds,
      spanSeconds: spanSeconds,
      resumeIfWasPlaying: wasPlaying,
    );
    _coveringVideoClipId = '';
    _seekToken += 1;
    _playbackToken += 1;
    _syncPlayheadClock();
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapTogglePlayback() {
    if (_playhead.wantsPlayback) {
      _playhead.pause();
      _playbackToken += 1;
      _noteScreenCommentChange();
      notifyListeners();
      return;
    }
    _playhead.play(spanSeconds: spanSeconds);
    _coveringVideoClipId = '';
    _playbackToken += 1;
    _seekToken += 1;
    _syncPlayheadClock();
    _noteScreenCommentChange();
    notifyListeners();
  }

  /// 가이드 §6: wantsPlayback이면 clock이 `T`를 민다. onTick에서 covering seek.
  void _syncPlayheadClock() {
    if (_isClosed) {
      _playhead.pause();
      return;
    }
    _playhead.syncTimer(
      spanSeconds: () => spanSeconds,
      onTick: () {
        if (_isClosed) {
          _playhead.pause();
          return;
        }
        _syncCoveringSeek();
        notifyListeners();
      },
      onEndedAtSpan: () {
        _playbackToken += 1;
        notifyListeners();
      },
    );
  }

  /// covering 클립이 바뀌면 seek. 스텝 시킹이면 매 틱 seek(가이드 §6 rate 폴백).
  void _syncCoveringSeek() {
    final clip = _primaryCoveringVideoClip();
    final coveringId = clip?.clipId ?? '';
    final coveringChanged = coveringId != _coveringVideoClipId;
    _coveringVideoClipId = coveringId;
    if (coveringChanged || _doesPrimaryCoveringNeedStepSeek()) {
      _seekToken += 1;
    }
  }

  TimelineClip? _primaryCoveringVideoClip() {
    if (monitoredTrackIds.isNotEmpty) {
      return _coveringVideoOnTrack(focusedMonitorTrackId, playheadSeconds);
    }
    return _activeVideoClip();
  }

  bool _doesPrimaryCoveringNeedStepSeek() {
    final clip = _primaryCoveringVideoClip();
    if (clip == null) {
      return false;
    }
    final bar = _videoBarFromClip(clip);
    return bar != null && doesPlaybackUseStepSeek(bar);
  }

  /// 선택한 클립에 필요한 오버레이·포즈 본문만 ReadContent로 채운다.
  Future<void> _ensureOverlayBodiesForSelection(
    TimelineClip clip, {
    ClipDetail? detail,
  }) async {
    final epoch = _overlayEpoch;
    if (detail?.isPose == true || clip.kind == TimelineClipKind.pose) {
      final assetId = detail != null && detail.assetId.isNotEmpty
          ? detail.assetId
          : clip.assetId;
      final url = detail != null
          ? _poseJsonUrl(detail)
          : (_overlayContentUrl(clip.assetId) ?? clip.playbackUrl);
      await _ensurePoseFrames(assetId: assetId, url: url);
      return;
    }
    if (clip.kind == TimelineClipKind.subtitle) {
      final url = _overlayContentUrl(clip.assetId) ?? clip.playbackUrl;
      await _ensureSubtitleCues(assetId: clip.assetId, url: url);
      return;
    }
    if (detail?.isVideo == true || clip.kind == TimelineClipKind.video) {
      final startNs = detail != null && detail.timelineStartNs.isNotEmpty
          ? detail.timelineStartNs
          : clip.startNs;
      final endNs = detail != null && detail.timelineEndNs.isNotEmpty
          ? detail.timelineEndNs
          : clip.endNs;
      await _ensureSubtitleOverlaysOverlapping(
        startNs: startNs,
        endNs: endNs,
        epoch: epoch,
      );
      return;
    }
    if (detail != null &&
        detail.hasTargetClip &&
        detail.targetClipKind == 'VIDEO') {
      await _ensureSubtitleOverlaysOverlapping(
        startNs: detail.targetTimelineStartNs,
        endNs: detail.targetTimelineEndNs,
        epoch: epoch,
      );
    }
  }

  String? _overlayContentUrl(String assetId) {
    if (assetId.isEmpty) {
      return null;
    }
    for (final overlay in _timeline.overlays) {
      if (overlay.assetId == assetId && overlay.contentUrl.isNotEmpty) {
        return overlay.contentUrl;
      }
    }
    return null;
  }

  Future<void> _ensurePoseFrames({
    required String assetId,
    required String url,
  }) async {
    if (assetId.isEmpty || url.isEmpty) {
      return;
    }
    if (_framesByAssetId.containsKey(assetId)) {
      return;
    }
    final pending = _framesInflight[assetId];
    if (pending != null) {
      await pending;
      return;
    }
    final epoch = _overlayEpoch;
    final future = () async {
      final body = await _getJobTimelineUseCase.readContent(url: url);
      if (epoch != _overlayEpoch || _isClosed) {
        return;
      }
      _framesByAssetId[assetId] = parsePoseOverlay(body);
      _rebuildPoseBoardMarks();
    }();
    _framesInflight[assetId] = future;
    try {
      await future;
    } finally {
      if (identical(_framesInflight[assetId], future)) {
        _framesInflight.remove(assetId);
      }
    }
  }

  Future<void> _ensureSubtitleCues({
    required String assetId,
    required String url,
  }) async {
    if (assetId.isEmpty || url.isEmpty) {
      return;
    }
    if (_cuesByAssetId.containsKey(assetId)) {
      return;
    }
    final pending = _cuesInflight[assetId];
    if (pending != null) {
      await pending;
      return;
    }
    final epoch = _overlayEpoch;
    final future = () async {
      final body = await _getJobTimelineUseCase.readContent(url: url);
      if (epoch != _overlayEpoch || _isClosed) {
        return;
      }
      _cuesByAssetId[assetId] = parseSubtitleCues(body);
    }();
    _cuesInflight[assetId] = future;
    try {
      await future;
    } finally {
      if (identical(_cuesInflight[assetId], future)) {
        _cuesInflight.remove(assetId);
      }
    }
  }

  void _clearOverlayBodies() {
    _framesByAssetId.clear();
    _cuesByAssetId.clear();
    _framesInflight.clear();
    _cuesInflight.clear();
    _poseBoardMarksByClipId.clear();
  }

  Future<void> _ensureSubtitleOverlaysOverlapping({
    required String startNs,
    required String endNs,
    required int epoch,
  }) async {
    if (startNs.isEmpty || endNs.isEmpty) {
      return;
    }
    final pending = <Future<void>>[];
    final queuedAssetIds = <String>{};
    for (final overlay in _timeline.overlays) {
      if (overlay.kind != TimelineOverlayKind.subtitle) {
        continue;
      }
      if (overlay.assetId.isEmpty) {
        continue;
      }
      if (!doTimelineIntervalsOverlap(
        overlay.timelineStartNs,
        overlay.timelineEndNs,
        startNs,
        endNs,
      )) {
        continue;
      }
      if (!queuedAssetIds.add(overlay.assetId)) {
        continue;
      }
      pending.add(
        _ensureSubtitleCues(assetId: overlay.assetId, url: overlay.contentUrl),
      );
    }
    if (pending.isEmpty) {
      return;
    }
    await Future.wait(pending);
    if (epoch != _overlayEpoch || _isClosed) {
      return;
    }
  }

  void _rebuildPoseBoardMarks() {
    final next = <String, List<PoseBoardMark>>{};
    for (final clip in _timeline.clips) {
      if (clip.kind != TimelineClipKind.pose) {
        continue;
      }
      final frames = _framesByAssetId[clip.assetId];
      if (frames == null || frames.isEmpty) {
        continue;
      }
      final startSeconds = secondsFromNanoseconds(clip.startNs);
      final endSeconds = secondsFromNanoseconds(clip.endNs);
      final marks = poseBoardMarksFromFrames(
        frames: frames,
        clipStartSeconds: startSeconds,
        clipEndSeconds: endSeconds,
      );
      if (marks.isEmpty) {
        continue;
      }
      next[clip.clipId] = marks;
    }
    _poseBoardMarksByClipId
      ..clear()
      ..addAll(next);
  }

  bool isTrackMonitored(String trackId) => monitoredTrackIds.contains(trackId);
  bool isMonitorSlotFocused(String trackId) => focusedMonitorTrackId == trackId;
  bool isTrackAudioMuted(String trackId) =>
      trackId.isNotEmpty && _mutedTrackIds.contains(trackId);

  /// Selector 키용. mute 토글 시 stage/보드 재빌드.
  String get mutedTrackIdsKey {
    final ids = _mutedTrackIds.toList()..sort();
    return ids.join(',');
  }

  bool get isCoveringAudioMuted {
    final trackId = coveringAudioClip?.trackId ?? '';
    return isTrackAudioMuted(trackId);
  }

  /// 라벨 소리 아이콘: 서버 트랙에 영상 또는 음성 클립이 있을 때.
  bool trackShowsAudioMuteToggle(String trackId) =>
      isServerTimelineTrack(trackId) &&
      (trackHasVideo(trackId) || trackHasAudio(trackId));

  void didTapToggleTrackAudioMute(String trackId) {
    if (trackId.isEmpty || !trackShowsAudioMuteToggle(trackId)) {
      return;
    }
    if (_mutedTrackIds.contains(trackId)) {
      _mutedTrackIds.remove(trackId);
    } else {
      _mutedTrackIds.add(trackId);
    }
    notifyListeners();
  }

  String monitorTrackLabel(String trackId) {
    final name = _trackName(trackId).trim();
    if (name.isNotEmpty) {
      return name;
    }
    return trackId;
  }

  TemporaryAttachmentBar? videoBarForTrack(String trackId) =>
      _videoBarFromClip(_coveringVideoOnTrack(trackId, playheadSeconds));
  List<VideoCaption> captionsForTrack(String trackId) {
    final video = videoBarForTrack(trackId);
    if (video == null) {
      return const [];
    }
    return captionsOnVideo(
      videoStartSeconds: video.startSeconds,
      videoEndSeconds: video.endSeconds,
      overlays: _timeline.overlays,
      cuesByAssetId: _cuesByAssetId,
    );
  }

  List<VideoOverlayFrame> overlayFramesForTrack(String trackId) {
    final video = videoBarForTrack(trackId);
    final active = activeVideoBar;
    if (video == null ||
        active == null ||
        video.attachmentId != active.attachmentId) {
      return const [];
    }
    return activeVideoOverlayFrames;
  }

  void didTapMonitorTrack(String trackId) {
    if (trackId.isEmpty || !trackHasVideo(trackId)) {
      return;
    }
    if (_monitoredTrackIds.contains(trackId)) {
      _monitoredTrackIds.remove(trackId);
      if (_focusedMonitorTrackId == trackId) {
        _setFocusedMonitorTrack(
          monitoredTrackIds.isEmpty ? '' : monitoredTrackIds.first,
        );
      }
      notifyListeners();
      return;
    }
    if (monitoredTrackIds.length >= MAX_MONITORED_TRACK_COUNT) {
      didShowNotice('모니터는 최대 $MAX_MONITORED_TRACK_COUNT개까지입니다.');
      return;
    }
    _monitoredTrackIds.add(trackId);
    _setFocusedMonitorTrack(trackId);
    notifyListeners();
  }

  bool trackHasTimeseries(String trackId) =>
      _trackHasChartKind(trackId, ClipChartKind.timeseries);
  bool trackHasAudio(String trackId) =>
      _trackHasChartKind(trackId, ClipChartKind.audio);
  bool _trackHasChartKind(String trackId, ClipChartKind chartKind) {
    for (final clip in _timeline.clips) {
      if (clip.trackId == trackId && clipChartKindOf(clip.kind) == chartKind) {
        return true;
      }
    }
    return false;
  }

  /// 트랙에 재생 URL이 있는 VIDEO 클립이 있으면 true (videocam·모니터 대상).
  bool trackHasVideo(String trackId) {
    for (final clip in _timeline.clips) {
      if (clip.trackId == trackId &&
          clip.kind == TimelineClipKind.video &&
          clip.playbackUrl.isNotEmpty) {
        return true;
      }
    }
    return false;
  }

  bool isTimeseriesChartExpanded(String clipId) =>
      clipId.isNotEmpty && clipId == _chartSession.clipId;
  void didTapToggleTimeseriesChart(String trackId) {
    _didTapToggleChart(trackId, ClipChartKind.timeseries);
  }

  void didTapToggleAudioChart(String trackId) {
    _didTapToggleChart(trackId, ClipChartKind.audio);
  }

  void _didTapToggleChart(String trackId, ClipChartKind chartKind) {
    if (trackId.isEmpty || !_trackHasChartKind(trackId, chartKind)) {
      return;
    }
    final timelineKind = chartKind.timelineKind;
    final selected = _timelineClip(_selectedClipId);
    TimelineClip? target;
    if (selected != null &&
        selected.trackId == trackId &&
        clipChartKindOf(selected.kind) == chartKind) {
      target = selected;
    } else {
      target = _coveringClipOnTrack(trackId, playheadSeconds, timelineKind);
      target ??= _firstClipOnTrack(trackId, timelineKind);
    }
    if (target == null) {
      return;
    }
    if (_chartSession.clipId == target.clipId) {
      _collapseChart();
      notifyListeners();
      return;
    }
    _prepareChart(target, chartKind);
    unawaited(_loadClipDetail(target.clipId));
  }

  void didTapTimeseriesChartTime(int timeMs) {
    _didSeekChartTime(timeMs);
  }

  void didTapAudioChartTime(int timeMs) {
    _didSeekChartTime(timeMs);
  }

  static const double TIMELINE_ZOOM_STEP = 1.1;

  /// 툴바 줌 인. 앵커는 재생 헤드.
  void didTapTimelineZoomIn() {
    didZoomTimeline(factor: TIMELINE_ZOOM_STEP, anchorSeconds: playheadSeconds);
  }

  /// 툴바 줌 아웃. 앵커는 재생 헤드.
  void didTapTimelineZoomOut() {
    didZoomTimeline(
      factor: 1 / TIMELINE_ZOOM_STEP,
      anchorSeconds: playheadSeconds,
    );
  }

  /// 타임라인 줌. `factor`>1 확대. 앵커는 보드가 스크롤에 쓴 뒤 [takePendingZoomAnchorSeconds]로 비운다.
  void didZoomTimeline({
    required double factor,
    required double anchorSeconds,
  }) {
    if (factor <= 0) {
      return;
    }
    final next = (_pixelsPerSecond * factor).clamp(
      DEFAULT_PIXELS_PER_SECOND,
      MAX_PIXELS_PER_SECOND,
    );
    if ((next - _pixelsPerSecond).abs() < 0.01) {
      return;
    }
    _pendingZoomAnchorSeconds = anchorSeconds.clamp(0.0, spanSeconds);
    _pixelsPerSecond = next;
    notifyListeners();
  }

  double? takePendingZoomAnchorSeconds() {
    final anchor = _pendingZoomAnchorSeconds;
    _pendingZoomAnchorSeconds = null;
    return anchor;
  }

  void _didSeekChartTime(int timeMs) {
    final clip = _timelineClip(_chartSession.clipId);
    if (clip == null) {
      return;
    }
    final start = secondsFromNanoseconds(clip.startNanoseconds);
    didSeekToSeconds(start + timeMs / 1000.0);
  }

  TimelineClip? _coveringClipOnTrack(
    String trackId,
    double seconds,
    TimelineClipKind kind,
  ) {
    TimelineClip? best;
    for (final clip in _timeline.clips) {
      if (clip.trackId != trackId || clip.kind != kind) {
        continue;
      }
      final start = secondsFromNanoseconds(clip.startNanoseconds);
      final end = secondsFromNanoseconds(clip.endNanoseconds);
      if (seconds < start || seconds >= end) {
        continue;
      }
      if (best == null || clip.clipId.compareTo(best.clipId) > 0) {
        best = clip;
      }
    }
    return best;
  }

  TimelineClip? _firstClipOnTrack(String trackId, TimelineClipKind kind) {
    TimelineClip? best;
    for (final clip in _timeline.clips) {
      if (clip.trackId != trackId || clip.kind != kind) {
        continue;
      }
      if (best == null ||
          secondsFromNanoseconds(clip.startNanoseconds) <
              secondsFromNanoseconds(best.startNanoseconds)) {
        best = clip;
      }
    }
    return best;
  }

  void _prepareChartIfNeeded(TimelineClip clip) {
    final chartKind = clipChartKindOf(clip.kind);
    if (chartKind == null) {
      _collapseChart();
      return;
    }
    if (_chartSession.clipId == clip.clipId) {
      return;
    }
    _prepareChart(clip, chartKind);
  }

  /// 차트 UI만 연다. GetClip은 호출하지 않는다.
  void _prepareChart(TimelineClip clip, ClipChartKind chartKind) {
    _chartSession.prepare(clipId: clip.clipId, kind: chartKind);
    _selectedClipId = clip.clipId;
    _chartZoomViewportWidth = 0;
    _zoomTimelineToChartClip();
    didSeekToSeconds(
      secondsFromNanoseconds(clip.startNanoseconds),
      resumePlayback: false,
    );
  }

  void _collapseChart() {
    _chartSession.collapse();
    _chartZoomViewportWidth = 0;
    _resetTimelineZoom();
  }

  void _zoomTimelineToChartClip({double viewportWidth = 0}) {
    final clip = _timelineClip(_chartSession.clipId);
    if (clip == null) {
      return;
    }
    final start = secondsFromNanoseconds(clip.startNanoseconds);
    final end = secondsFromNanoseconds(clip.endNanoseconds);
    final duration = end - start;
    if (duration <= 0) {
      return;
    }
    final usableWidth = viewportWidth > 48
        ? (viewportWidth - 48).clamp(160.0, viewportWidth)
        : CHART_ZOOM_TARGET_WIDTH;
    var next = usableWidth / duration;
    if (next < DEFAULT_PIXELS_PER_SECOND) {
      next = DEFAULT_PIXELS_PER_SECOND;
    }
    if (next > MAX_PIXELS_PER_SECOND) {
      next = MAX_PIXELS_PER_SECOND;
    }
    if ((next - _pixelsPerSecond).abs() < 0.01) {
      return;
    }
    _pixelsPerSecond = next;
  }

  void _resetTimelineZoom() {
    _pixelsPerSecond = DEFAULT_PIXELS_PER_SECOND;
    _pendingZoomAnchorSeconds = null;
  }

  void _loadChartFor(TimelineClip clip, ClipDetail detail) {
    final chartKind = clipChartKindOf(clip.kind);
    if (chartKind == null || _chartSession.clipId != clip.clipId) {
      return;
    }
    switch (chartKind) {
      case ClipChartKind.audio:
        unawaited(_loadAudioChart(clip, detail));
      case ClipChartKind.timeseries:
        unawaited(_loadTimeseriesChart(clip, detail));
    }
  }

  Future<void> _loadTimeseriesChart(
    TimelineClip clip,
    ClipDetail detail,
  ) async {
    final epoch = _chartSession.beginLoad();
    notifyListeners();
    if (clip.contentUrl.isEmpty) {
      if (!_chartSession.isCurrentEpoch(epoch) || _isClosed) {
        return;
      }
      _chartSession.isLoading = false;
      _chartSession.error = '파형 주소가 없습니다';
      notifyListeners();
      return;
    }
    final sourceStartNs = detail.sourceStartNs.isNotEmpty
        ? detail.sourceStartNs
        : clip.sourceStartNs;
    final sourceEndNs = detail.sourceEndNs.isNotEmpty
        ? detail.sourceEndNs
        : clip.sourceEndNs;
    try {
      final load = await _loadTimeseriesWaveformUseCase.execute(
        contentUrl: clip.contentUrl,
        channelNames: detail.channelNames,
        sourceStartNs: sourceStartNs,
        sourceEndNs: sourceEndNs,
      );
      if (!_chartSession.isCurrentEpoch(epoch) || _isClosed) {
        return;
      }
      _chartSession.timeseriesSeries = load.series;
      if (!load.series.doesHaveAnySeries) {
        _chartSession.error = '파형 데이터 없음';
      }
    } catch (error) {
      if (!_chartSession.isCurrentEpoch(epoch) || _isClosed) {
        return;
      }
      _chartSession.error = error.toString();
      _chartSession.timeseriesSeries =
          LoadTimeseriesWaveformUseCase.emptySeries;
    } finally {
      if (_chartSession.isCurrentEpoch(epoch) && !_isClosed) {
        _chartSession.isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> _loadAudioChart(TimelineClip clip, ClipDetail detail) async {
    final epoch = _chartSession.beginLoad();
    notifyListeners();
    final waveformUrl = clip.waveformUrl.isNotEmpty
        ? clip.waveformUrl
        : detail.waveformUrl;
    final sourceStartNs = detail.sourceStartNs.isNotEmpty
        ? detail.sourceStartNs
        : clip.sourceStartNs;
    final sourceEndNs = detail.sourceEndNs.isNotEmpty
        ? detail.sourceEndNs
        : clip.sourceEndNs;
    try {
      final load = await _loadAudioWaveformUseCase.execute(
        waveformUrl: waveformUrl,
        sourceStartNs: sourceStartNs,
        sourceEndNs: sourceEndNs,
      );
      if (!_chartSession.isCurrentEpoch(epoch) || _isClosed) {
        return;
      }
      _chartSession.audioAmplitudes = load.amplitudes;
      _chartSession.error = load.errorMessage;
    } catch (error) {
      if (!_chartSession.isCurrentEpoch(epoch) || _isClosed) {
        return;
      }
      _chartSession.error = error.toString();
      _chartSession.audioAmplitudes = const [];
    } finally {
      if (_chartSession.isCurrentEpoch(epoch) && !_isClosed) {
        _chartSession.isLoading = false;
        notifyListeners();
      }
    }
  }

  void didTapFocusMonitorSlot(String trackId) {
    if (!isTrackMonitored(trackId) || _focusedMonitorTrackId == trackId) {
      return;
    }
    _setFocusedMonitorTrack(trackId);
    notifyListeners();
  }

  void _setFocusedMonitorTrack(String trackId) {
    _focusedMonitorTrackId = trackId;
    _coveringVideoClipId = '';
    if (_playhead.wantsPlayback) {
      _seekToken += 1;
    }
    if (trackId.isEmpty) {
      return;
    }
  }

  TemporaryAttachmentBar? _videoBarFromClip(TimelineClip? clip) {
    if (clip == null) {
      return null;
    }
    return TemporaryAttachmentBar(
      attachmentId: clip.clipId,
      fileName: clip.fileName,
      fileTypeLabel: 'video',
      mediaUrl: clip.playbackUrl,
      note: clip.description,
      isVideo: true,
      startSeconds: secondsFromNanoseconds(clip.startNanoseconds),
      endSeconds: secondsFromNanoseconds(clip.endNanoseconds),
    );
  }

  Future<void> didSendAsk(String text) async {
    final question = text.trim();
    if (question.isEmpty || _isAsking || _isClosed) {
      return;
    }
    _askTurns.add(AskTurn(isUser: true, text: question));
    _isAsking = true;
    notifyListeners();
    try {
      if (_projectId.isEmpty) {
        await _ensureProjectId();
      }
      final answer = await _askQuestionUseCase.execute(
        projectId: _projectId,
        question: question,
        sessionId: _askSessionId,
      );
      if (_isClosed) {
        return;
      }
      if (answer.sessionId.isNotEmpty) {
        _askSessionId = answer.sessionId;
        await _askSessionStore.writeSessionId(
          jobId: jobId,
          sessionId: answer.sessionId,
        );
      }
      final answerText = answer.answer.trim();
      _askTurns.add(
        AskTurn(
          isUser: false,
          text: answerText.isEmpty ? '답변이 없습니다.' : answerText,
          citations: answer.citations,
        ),
      );
    } on AskException catch (error) {
      if (_isClosed) {
        return;
      }
      _askTurns.add(AskTurn(isUser: false, text: error.message));
    } catch (_) {
      if (_isClosed) {
        return;
      }
      _askTurns.add(const AskTurn(isUser: false, text: '질의에 답하지 못했습니다.'));
    } finally {
      _isAsking = false;
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<void> _ensureProjectId() async {
    if (jobId.isEmpty || _projectId.isNotEmpty) {
      return;
    }
    try {
      final projectId = await _loadJobProjectIdUseCase.execute(jobId: jobId);
      if (!_isClosed && projectId.isNotEmpty) {
        _projectId = projectId;
      }
    } catch (error) {
      return;
    }
  }

  void didTapCitation(AskCitation citation) {
    _selectCitationClip(citation);
    if (_citationVideo(citation) == null) {
      _noticeText = '이 근거 영상을 열 수 없습니다.';
      notifyListeners();
      return;
    }
    _noticeText = '';
    _playbackToken += 1;
    didSeekToSeconds(citation.startSeconds, resumePlayback: true);
  }

  final Map<String, String> _citationParentCommentIds = {};

  String _citationCommentKey(AskCitation citation) {
    return '${citation.segmentId}|${citation.startSeconds}|'
        '${citation.endSeconds}|${citation.text.trim()}';
  }

  Future<String?> didSubmitCitationComment({
    required AskCitation citation,
    required String comment,
    List<String> labelValueIds = const [],
    String authorAccountId = '',
  }) async {
    final text = comment.trim();
    if (text.isEmpty) {
      return null;
    }
    final key = _citationCommentKey(citation);
    try {
      var parentCommentId = _citationParentCommentIds[key] ?? '';
      if (parentCommentId.isEmpty) {
        final startNs = nanosecondsFromSeconds(citation.startSeconds);
        final endNs = nanosecondsFromSeconds(citation.endSeconds);
        final startNsInt = int.tryParse(startNs);
        final endNsInt = int.tryParse(endNs);
        final citationBody = citation.text.trim().isEmpty
            ? '근거 (${citation.startSeconds.toStringAsFixed(1)}s–'
                  '${citation.endSeconds.toStringAsFixed(1)}s)'
            : citation.text.trim();
        final targets = <ScreenCommentTarget>[
          if (jobId.isNotEmpty &&
              startNsInt != null &&
              isClosedNanosecondInterval(startNs, endNs))
            ScreenCommentTarget.timelinePoint(
              jobId: jobId,
              startNs: startNsInt,
              endNs: endNsInt ?? startNsInt,
            ),
        ];
        final createdParent = await _createScreenCommentUseCase.execute(
          jobId: jobId,
          body: citationBody,
          startedAt: DateTime.now(),
          targets: targets,
          labelValueIds: labelValueIds,
        );
        if (_isClosed) {
          return null;
        }
        parentCommentId = createdParent.commentId;
        if (parentCommentId.isEmpty) {
          _timelineHint = '근거 코멘트를 만들지 못했습니다.';
          notifyListeners();
          return null;
        }
        _citationParentCommentIds[key] = parentCommentId;
        _boardComments = [
          createdParent,
          for (final existing in _boardComments)
            if (existing.commentId != createdParent.commentId) existing,
        ];
        _commentBoardMarks = commentBoardMarksFromComments(_boardComments);
        _commentRelationLinks = commentRelationLinksFromComments(
          _boardComments,
        );
      }

      await _createScreenCommentUseCase.execute(
        body: text,
        startedAt: DateTime.now(),
        parentCommentId: parentCommentId,
        authorAccountId: authorAccountId,
      );
      if (_isClosed) {
        return null;
      }
      _commentListReloadCount += 1;
      _timelineHint = '';
      _noticeText = '근거 코멘트를 등록했습니다.';
      notifyListeners();
      return parentCommentId;
    } catch (error) {
      if (_isClosed) {
        return null;
      }
      _timelineHint = error.toString();
      notifyListeners();
      return null;
    }
  }

  void _selectCitationClip(AskCitation citation) {
    if (citation.segmentId.isEmpty) {
      return;
    }
    final named = _timelineClip(citation.segmentId);
    if (named == null) {
      return;
    }
    _selectedClipId = named.clipId;
  }

  TimelineClip? _citationVideo(AskCitation citation) {
    final named = _timelineClip(citation.segmentId);
    if (named != null &&
        named.kind == TimelineClipKind.video &&
        named.playbackUrl.isNotEmpty &&
        doesClipCoverSeconds(named, citation.startSeconds)) {
      return named;
    }
    return _videoClipAt(citation.startSeconds);
  }

  Future<void> didTapToggleAsk() async {
    final willOpen = _side != VideoMultimodalSide.ask;
    _toggleSide(VideoMultimodalSide.ask);
    if (willOpen) {
      await _restoreAskSessionId();
      await _loadAskHistory();
    }
  }

  Future<void> _restoreAskSessionId() async {
    if (_askSessionId.isNotEmpty || jobId.isEmpty || _isClosed) {
      return;
    }
    final saved = await _askSessionStore.readSessionId(jobId: jobId);
    if (_isClosed || saved.isEmpty) {
      return;
    }
    _askSessionId = saved;
  }

  Future<void> _loadAskHistory() async {
    if (_askSessionId.isEmpty ||
        _isLoadingAskHistory ||
        _isAsking ||
        _isClosed) {
      return;
    }
    _isLoadingAskHistory = true;
    notifyListeners();
    try {
      final history = await _getSessionHistoryUseCase.execute(
        sessionId: _askSessionId,
      );
      if (_isClosed) {
        return;
      }
      if (history.sessionId.isNotEmpty) {
        _askSessionId = history.sessionId;
        await _askSessionStore.writeSessionId(
          jobId: jobId,
          sessionId: history.sessionId,
        );
      }
      _askTurns
        ..clear()
        ..addAll([
          for (final message in history.messages)
            AskTurn(
              isUser: message.isUser,
              text: message.text.trim().isEmpty && !message.isUser
                  ? '답변이 없습니다.'
                  : message.text,
              citations: message.citations,
            ),
        ]);
    } on AskException {
      await _clearAskSession();
    } catch (_) {
      await _clearAskSession();
    } finally {
      _isLoadingAskHistory = false;
      if (!_isClosed) {
        notifyListeners();
      }
    }
  }

  Future<void> _clearAskSession() async {
    _askSessionId = '';
    if (jobId.isNotEmpty) {
      await _askSessionStore.clearSessionId(jobId: jobId);
    }
  }

  String labelForClip(TimelineClip clip) {
    if (clip.labelValueId.isNotEmpty) {
      final name = _labelName(clip.labelValueId);
      if (name.isNotEmpty) {
        return name;
      }
      return clip.labelValueId;
    }
    final note = clip.description.trim();
    if (note.isNotEmpty) {
      return note;
    }
    final fileName = clip.fileName.trim();
    if (fileName.isNotEmpty) {
      return fileName;
    }
    return timelineClipKindLabel(clip.kind);
  }

  void didSelectLabelValue(String valueId) {
    _selectedLabelValueId = valueId;
    _timelineHint = '';
    notifyListeners();
  }

  Future<void> didAttachLabelToSelectedClip() {
    if (!canAttachLabelToSelection) {
      return Future.value();
    }
    return updateTimelineClip(
      clipId: _selectedClipId,
      labelValueId: _selectedLabelValueId,
    );
  }

  Future<void> didDetachLabelFromSelectedClip() {
    if (!canDetachLabelFromSelection) {
      return Future.value();
    }
    return updateTimelineClip(clipId: _selectedClipId, labelValueId: '0');
  }

  String _labelName(String valueId) => labelNameFrom(_labelRoots, valueId);
  Future<bool> didAddLabelValue({
    required String name,
    String parentValueId = '',
  }) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return false;
    }
    try {
      final node = await _labelUseCase.createValue(
        name: trimmed,
        parentValueId: parentValueId,
      );
      if (_isClosed) {
        return false;
      }
      _labelRoots = insertLabelNode(_labelRoots, node);
      LabelRootsSessionCache.put(_labelRoots);
      _labelMessage = '';
      notifyListeners();
      return true;
    } on LabelException catch (error) {
      if (_isClosed) {
        return false;
      }
      _labelMessage = error.message;
      notifyListeners();
      return false;
    }
  }

  Future<void> didRenameLabelValue({
    required String valueId,
    required String name,
  }) async {
    final trimmed = name.trim();
    if (valueId.isEmpty || trimmed.isEmpty) {
      return;
    }
    try {
      final node = await _labelUseCase.renameValue(
        valueId: valueId,
        name: trimmed,
      );
      if (_isClosed) {
        return;
      }
      _labelRoots = renameLabelNode(_labelRoots, node.valueId, node.name);
      LabelRootsSessionCache.put(_labelRoots);
      _labelMessage = '';
      notifyListeners();
    } on LabelException catch (error) {
      if (_isClosed) {
        return;
      }
      _labelMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> didDeprecateLabelValue({required String valueId}) async {
    if (valueId.isEmpty) {
      return;
    }
    try {
      await _labelUseCase.deprecateValue(valueId: valueId);
      if (_isClosed) {
        return;
      }
      _labelRoots = removeLabelNode(_labelRoots, valueId);
      LabelRootsSessionCache.put(_labelRoots);
      if (_selectedLabelValueId == valueId) {
        _selectedLabelValueId = '';
      }
      _labelMessage = '';
      notifyListeners();
    } on LabelException catch (error) {
      if (_isClosed) {
        return;
      }
      _labelMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> loadLabelSections() => _ensureLabels();
  Future<void> _ensureLabels() async {
    final epoch = ++_labelEpoch;
    final cached = LabelRootsSessionCache.roots;
    if (cached != null) {
      if (epoch != _labelEpoch || _isClosed) {
        return;
      }
      _labelRoots = List<LabelNode>.from(cached);
      _isLoadingLabels = false;
      _labelMessage = '';
      notifyListeners();
      return;
    }
    _isLoadingLabels = true;
    _labelMessage = '';
    notifyListeners();
    try {
      final roots = await _labelUseCase.listLabels();
      if (epoch != _labelEpoch || _isClosed) {
        return;
      }
      _labelRoots = roots;
      LabelRootsSessionCache.put(roots);
    } on LabelException catch (error) {
      if (epoch != _labelEpoch || _isClosed) {
        return;
      }
      _labelMessage = error.message;
    } catch (error) {
      if (epoch != _labelEpoch || _isClosed) {
        return;
      }
      _labelMessage = error.toString();
    } finally {
      if (epoch == _labelEpoch && !_isClosed) {
        _isLoadingLabels = false;
        notifyListeners();
      }
    }
  }

  Future<List<InferenceTool>> loadInferenceTools() {
    return _toolRunUseCase.listEnabledTools();
  }

  Future<void> didStartInference({
    required String toolId,
    required String toolName,
    required String clipId,
    bool isSpeechToText = false,
  }) async {
    final epoch = ++_toolRunEpoch;
    _activeRunId = '';
    _inferenceModelName = toolName;
    _inferenceMessage = '';
    _inferenceProgressPercent = 0;
    _inferenceRemainingSeconds = 0;
    _isInferenceMinimized = false;
    if (clipId.isEmpty) {
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = '클립 대상을 고르세요.';
      notifyListeners();
      return;
    }
    final clip = _timelineClip(clipId);
    if (clip == null) {
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = '클립 대상을 찾지 못했습니다.';
      notifyListeners();
      return;
    }
    _selectedClipId = clipId;
    if (isSpeechToText && clip.kind != TimelineClipKind.audio) {
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = 'STT는 음성 클립을 대상으로 실행하세요. 음성 클립을 고른 뒤 다시 실행하세요.';
      notifyListeners();
      return;
    }
    if (isSpeechToText && isDepthVideoFileName(clip.fileName)) {
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = '깊이 영상에는 소리가 없어 STT를 실행할 수 없습니다.';
      notifyListeners();
      return;
    }
    _inferencePhase = InferencePanelPhase.queued;
    notifyListeners();
    try {
      final run = await _toolRunUseCase.start(
        toolId: toolId,
        jobId: jobId,
        clipId: clipId,
        assetId: '',
      );
      if (epoch != _toolRunEpoch || _isClosed) {
        return;
      }
      if (run.runId.isEmpty) {
        _inferencePhase = InferencePanelPhase.failed;
        _inferenceMessage = '실행을 만들지 못했습니다.';
        notifyListeners();
        return;
      }
      _activeRunId = run.runId;
      _inferencePhase = InferencePanelPhase.queued;
      _inferenceMessage = '';
      notifyListeners();
      unawaited(_followToolRun(epoch));
    } on ToolRunException catch (error) {
      if (epoch != _toolRunEpoch || _isClosed) {
        return;
      }
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = error.message;
      notifyListeners();
    }
  }

  Future<void> didCancelInference() async {
    final runId = _activeRunId;
    if (runId.isEmpty) {
      return;
    }
    final epoch = ++_toolRunEpoch;
    try {
      final run = await _toolRunUseCase.cancel(runId: runId);
      if (epoch != _toolRunEpoch || _isClosed) {
        return;
      }
      if (run.isInProgress) {
        _rememberOpenRun(run);
        unawaited(_followToolRun(epoch));
        return;
      }
      await _finishToolRun(run, epoch);
    } on ToolRunException catch (error) {
      if (epoch != _toolRunEpoch || _isClosed) {
        return;
      }
      _inferencePhase = InferencePanelPhase.failed;
      _inferenceMessage = error.message;
      notifyListeners();
    }
  }

  void didBeginScreenCommentCapture() {
    _isCapturingScreenComment = true;
    _screenCommentStartedAt = DateTime.now();
    _screenCommentRows
      ..clear()
      ..add(_listOnlyScreenCommentRow());
  }

  /// 상단 녹화·글: 화면·작업만. range/selected가 있으면 서버가 타임라인 대상으로 호환한다.
  List<Map<String, Object?>> takeScreenCommentContext() {
    final pending = _pendingCommentContext;
    if (pending != null && pending.isNotEmpty) {
      return [for (final row in pending) Map<String, Object?>.from(row)];
    }
    return [_listOnlyScreenCommentRow()];
  }

  List<ScreenCommentTarget> takeScreenCommentTargets() {
    final pending = _pendingCommentTargets;
    if (pending != null) {
      return [for (final target in pending) target];
    }
    return const [];
  }

  void didTapToggleCommentTargetSelectMode() {
    if (_isClosed) {
      return;
    }
    if (_isRelationMode) {
      _isRelationMode = false;
      _relationAnchorClipId = '';
      _pendingRelationDraft = null;
    }
    _isCommentTargetSelectMode = !_isCommentTargetSelectMode;
    if (_isCommentTargetSelectMode) {
      _pendingCommentTargets ??= <ScreenCommentTarget>[];
      _timelineHint = '대상 선택 — 클립·시점·마크·새 박스를 고른 뒤 코멘트 등록';
    } else if (_timelineHint.startsWith('대상 선택')) {
      _timelineHint = '';
    }
    notifyListeners();
  }

  void didTogglePendingClipTarget(String clipId) {
    if (!_isCommentTargetSelectMode || clipId.isEmpty) {
      return;
    }
    _togglePendingCommentTarget(
      _pointCommentTarget(clipId: clipId, seconds: playheadSeconds),
    );
  }

  void didTogglePendingPointTarget({
    required String clipId,
    required double seconds,
  }) {
    if (!_isCommentTargetSelectMode) {
      return;
    }
    _togglePendingCommentTarget(
      _pointCommentTarget(clipId: clipId, seconds: seconds),
    );
  }

  void didTogglePendingRangeTarget({
    required String clipId,
    required double startSeconds,
    required double endSeconds,
  }) {
    if (!_isCommentTargetSelectMode || clipId.isEmpty) {
      return;
    }
    _togglePendingCommentTarget(
      _pointCommentTarget(
        clipId: clipId,
        seconds: startSeconds,
        endSeconds: endSeconds,
      ),
    );
  }

  void didTogglePendingMarkTargets(CommentBoardMark mark) {
    if (!_isCommentTargetSelectMode) {
      return;
    }
    final targets = _commentMarkTargets(mark);
    if (targets.isEmpty) {
      return;
    }
    final pending = [...?_pendingCommentTargets];
    final alreadySelected = targets.every(
      (target) => pending.any((existing) => existing.sameAs(target)),
    );
    if (alreadySelected) {
      pending.removeWhere(
        (existing) => targets.any((target) => existing.sameAs(target)),
      );
    } else {
      for (final target in targets) {
        if (pending.any((existing) => existing.sameAs(target))) {
          continue;
        }
        pending.add(target);
      }
    }
    _pendingCommentTargets = pending;
    notifyListeners();
  }

  void didAddPendingStageBoxTarget({
    required String clipId,
    required StubVideoCommentBox box,
  }) {
    if (!_isCommentTargetSelectMode) {
      return;
    }
    if (clipId.isNotEmpty) {
      _selectedClipId = clipId;
    }
    didSeekToSeconds(box.playheadSeconds);
    _togglePendingCommentTarget(
      _clipRangeCommentTarget(
        clipId: clipId,
        seconds: box.playheadSeconds,
        locator: <String, Object?>{
          'x': box.left,
          'y': box.top,
          'width': box.width,
          'height': box.height,
        },
      ),
      removeIfPresent: false,
    );
  }

  void didRemovePendingCommentTarget(ScreenCommentTarget target) {
    final pending = [...?_pendingCommentTargets];
    pending.removeWhere((existing) => existing.sameAs(target));
    _pendingCommentTargets = pending;
    notifyListeners();
  }

  bool prepareSelectedCommentTargetsForRegister() {
    final pending = _pendingCommentTargets;
    if (pending == null || pending.isEmpty) {
      _timelineHint = '등록할 대상을 고르세요.';
      notifyListeners();
      return false;
    }
    _pendingCommentContext = [
      _pointCommentRow(
        tMs: 0,
        clipId: pending.first.clipId,
        seconds: playheadSeconds,
      ),
    ];
    if (_timelineHint.startsWith('대상 선택') || _timelineHint == '등록할 대상을 고르세요.') {
      _timelineHint = '';
    }
    notifyListeners();
    return true;
  }

  void _togglePendingCommentTarget(
    ScreenCommentTarget target, {
    bool removeIfPresent = true,
  }) {
    final pending = [...?_pendingCommentTargets];
    final index = pending.indexWhere((existing) => existing.sameAs(target));
    if (index >= 0) {
      if (removeIfPresent) {
        pending.removeAt(index);
      }
    } else {
      pending.add(target);
    }
    _pendingCommentTargets = pending;
    notifyListeners();
  }

  List<ScreenCommentTarget> _commentMarkTargets(CommentBoardMark mark) {
    final comment = boardCommentById(mark.commentId);
    final targets = <ScreenCommentTarget>[
      if (comment != null)
        for (final target in comment.targets)
          if (target.kind != ScreenCommentTargetKind.job &&
              target.kind != ScreenCommentTargetKind.passId)
            target,
    ];
    if (targets.isNotEmpty) {
      return targets;
    }
    return [
      _pointCommentTarget(clipId: mark.clipId, seconds: mark.startSeconds),
    ];
  }

  /// 타임라인 클립 지점·Stage 시각만 코멘트용 context를 한 줄로 준비한다.
  void preparePointCommentContext({
    required String clipId,
    required double seconds,
  }) {
    if (clipId.isNotEmpty) {
      _selectedClipId = clipId;
    }
    didSeekToSeconds(seconds);
    _pendingCommentContext = [
      _pointCommentRow(tMs: 0, clipId: clipId, seconds: seconds),
    ];
    _pendingCommentTargets = [
      _pointCommentTarget(clipId: clipId, seconds: seconds),
    ];
    _isCommentTargetSelectMode = true;
  }

  /// 타임라인 클립 우클릭 드래그 구간을 코멘트용 context·대상으로 준비한다.
  void prepareRangeCommentContext({
    required String clipId,
    required double startSeconds,
    required double endSeconds,
  }) {
    final target = _pointCommentTarget(
      clipId: clipId,
      seconds: startSeconds,
      endSeconds: endSeconds,
    );
    if (clipId.isNotEmpty) {
      _selectedClipId = clipId;
    }
    didSeekToSeconds(startSeconds < endSeconds ? startSeconds : endSeconds);
    _pendingCommentContext = [
      _pointCommentRow(
        tMs: 0,
        clipId: clipId,
        seconds: startSeconds,
        endSeconds: endSeconds,
      ),
    ];
    _pendingCommentTargets = [target];
    _isCommentTargetSelectMode = true;
  }

  /// 시계열 차트 우클릭: 클립·시각·차트 채널(선)을 context에 넣는다.
  void prepareTimeseriesChartCommentContext({
    required String clipId,
    required double seconds,
    required String channelName,
    required String valueUnit,
    double? value,
  }) {
    if (clipId.isNotEmpty) {
      _selectedClipId = clipId;
    }
    didSeekToSeconds(seconds);
    final row = _pointCommentRow(tMs: 0, clipId: clipId, seconds: seconds);
    final view = Map<String, Object?>.from(
      (row['view'] is Map)
          ? Map<String, Object?>.from(row['view'] as Map)
          : const <String, Object?>{},
    );
    final chart = <String, Object?>{
      'kind': 'timeseries',
      'channel': channelName,
      'unit': valueUnit,
    };
    if (value != null) {
      chart['value'] = value;
    }
    view['chart'] = chart;
    row['view'] = view;
    _pendingCommentContext = [row];
    _pendingCommentTargets = [
      _clipRangeCommentTarget(
        clipId: clipId,
        seconds: seconds,
        locator: const <String, Object?>{},
      ),
    ];
    _isCommentTargetSelectMode = true;
  }

  /// Stage 영상 박스: 클립 구간 시점과 0~1 locator.
  void prepareStageBoxCommentContext({
    required String clipId,
    required double seconds,
    required StubVideoCommentBox box,
  }) {
    if (clipId.isNotEmpty) {
      _selectedClipId = clipId;
    }
    didSeekToSeconds(seconds);
    _pendingCommentContext = [
      _pointCommentRow(tMs: 0, clipId: clipId, seconds: seconds),
    ];
    _pendingCommentTargets = [
      _clipRangeCommentTarget(
        clipId: clipId,
        seconds: seconds,
        locator: <String, Object?>{
          'x': box.left,
          'y': box.top,
          'width': box.width,
          'height': box.height,
        },
      ),
    ];
    _isCommentTargetSelectMode = true;
  }

  void clearPendingCommentContext() {
    _pendingCommentContext = null;
    _pendingCommentTargets = null;
    _isCommentTargetSelectMode = false;
    if (_timelineHint.startsWith('대상 선택') || _timelineHint == '등록할 대상을 고르세요.') {
      _timelineHint = '';
    }
    if (!_isClosed) {
      notifyListeners();
    }
  }

  ScreenCommentTarget _pointCommentTarget({
    required String clipId,
    required double seconds,
    double? endSeconds,
  }) {
    if (clipId.isEmpty) {
      final ns = int.tryParse(nanosecondsFromSeconds(seconds)) ?? 0;
      return ScreenCommentTarget.timelinePoint(jobId: jobId, startNs: ns);
    }
    final clip = _timelineClip(clipId);
    if (clip != null && _clipWholeForScreenComment(clip)) {
      return ScreenCommentTarget.clipWhole(clipId: clipId);
    }
    return _clipRangeCommentTarget(
      clipId: clipId,
      seconds: seconds,
      endSeconds: endSeconds,
      locator: const <String, Object?>{},
    );
  }

  ScreenCommentTarget _clipRangeCommentTarget({
    required String clipId,
    required double seconds,
    double? endSeconds,
    required Map<String, Object?> locator,
  }) {
    final clip = _timelineClip(clipId);
    return clipRangeCommentTarget(
      clipId: clipId,
      seconds: seconds,
      endSeconds: endSeconds,
      clipStartNs: clip?.startNs ?? '',
      clipEndNs: clip?.endNs ?? '',
      locator: locator,
    );
  }

  bool _clipWholeForScreenComment(TimelineClip clip) {
    if (clip.assetId.trim().isEmpty) {
      return true;
    }
    switch (clip.kind) {
      case TimelineClipKind.subtitle:
      case TimelineClipKind.relation:
      case TimelineClipKind.region:
        return true;
      default:
        return false;
    }
  }

  /// 글 코멘트 등록 후 사이드 목록·눈금자 깃발 마커를 갱신한다.
  Future<void> didFinishScreenComment() async {
    if (_isClosed) {
      return;
    }
    clearPendingCommentContext();
    _commentListReloadCount += 1;
    notifyListeners();
    await _loadCommentBoardMarks();
    if (!_isClosed) {
      notifyListeners();
    }
  }

  Map<String, Object?> _pointCommentRow({
    required int tMs,
    required String clipId,
    required double seconds,
    double? endSeconds,
  }) {
    var startNs = int.tryParse(nanosecondsFromSeconds(seconds)) ?? 0;
    var endNs = endSeconds == null
        ? startNs
        : int.tryParse(nanosecondsFromSeconds(endSeconds)) ?? startNs;
    if (endNs < startNs) {
      (startNs, endNs) = (endNs, startNs);
    }
    final row = <String, Object?>{
      't_ms': tMs,
      'screen': 'multimodal',
      'range': {'start_ns': startNs, 'end_ns': endNs},
    };
    final job = int.tryParse(jobId);
    if (job != null) {
      row['job_id'] = job;
    }
    final selectedId = int.tryParse(clipId);
    if (selectedId != null) {
      row['selected'] = [
        {'clip_id': selectedId},
      ];
    }
    final tracks = <int>[];
    for (final trackId in monitoredTrackIds) {
      final value = int.tryParse(trackId);
      if (value != null) {
        tracks.add(value);
      }
    }
    final view = <String, Object?>{
      'playing': wantsPlayback,
      'speed': timelinePlaybackRate,
    };
    if (tracks.isNotEmpty) {
      view['tracks'] = tracks;
    }
    row['view'] = view;
    return row;
  }

  void _noteScreenCommentChange() {
    if (!_isCapturingScreenComment || _screenCommentStartedAt == null) {
      return;
    }
    final elapsed = DateTime.now().difference(_screenCommentStartedAt!);
    final tMs = elapsed.inMilliseconds < 0 ? 0 : elapsed.inMilliseconds;
    final row = _screenCommentRow(tMs);
    final previous = _screenCommentRows.last;
    if (_screenCommentSignature(previous) == _screenCommentSignature(row)) {
      return;
    }
    _screenCommentRows.add(row);
  }

  String _screenCommentSignature(Map<String, Object?> row) {
    return '${row['range']}|${row['selected']}|${row['view']}';
  }

  /// 상단 녹화·글 CreateComment용. 타임라인 힌트(range/selected/view) 없음.
  Map<String, Object?> _listOnlyScreenCommentRow({int tMs = 0}) {
    final row = <String, Object?>{'t_ms': tMs, 'screen': 'multimodal'};
    final job = int.tryParse(jobId);
    if (job != null && job != 0) {
      row['job_id'] = job;
    }
    return row;
  }

  Map<String, Object?> _screenCommentRow(int tMs) {
    final nanoseconds = nanosecondsFromSeconds(playheadSeconds);
    final point = int.tryParse(nanoseconds) ?? 0;
    final row = <String, Object?>{
      't_ms': tMs,
      'screen': 'multimodal',
      'range': {'start_ns': point, 'end_ns': point},
    };
    final job = int.tryParse(jobId);
    if (job != null) {
      row['job_id'] = job;
    }
    final clip = _timelineClip(_selectedClipId);
    final clipId = int.tryParse(clip?.clipId ?? '');
    if (clipId != null) {
      row['selected'] = [
        {'clip_id': clipId},
      ];
    }
    final tracks = <int>[];
    for (final trackId in monitoredTrackIds) {
      final value = int.tryParse(trackId);
      if (value != null) {
        tracks.add(value);
      }
    }
    final view = <String, Object?>{
      'playing': wantsPlayback,
      'speed': timelinePlaybackRate,
    };
    if (tracks.isNotEmpty) {
      view['tracks'] = tracks;
    }
    final panel = switch (_side) {
      VideoMultimodalSide.assets => 'assets',
      VideoMultimodalSide.properties => 'properties',
      VideoMultimodalSide.ask => 'ask',
      VideoMultimodalSide.comments => 'comments',
      VideoMultimodalSide.none => null,
    };
    if (panel != null) {
      view['panel'] = panel;
    }
    row['view'] = view;
    return row;
  }

  void didCloseInference() {
    _toolRunEpoch += 1;
    _activeRunId = '';
    _inferenceMessage = '';
    _inferencePhase = InferencePanelPhase.hidden;
    notifyListeners();
  }

  void didMoveInference(double dx, double dy) {
    _inferenceOffsetX = (_inferenceOffsetX + dx).clamp(0, 1200);
    _inferenceOffsetY = (_inferenceOffsetY + dy).clamp(0, 800);
    notifyListeners();
  }

  void didToggleInferenceMinimized() {
    _isInferenceMinimized = !_isInferenceMinimized;
    notifyListeners();
  }

  void didTapSelectTool() {
    if (_isCommentTargetSelectMode) {
      _isCommentTargetSelectMode = false;
      if (_timelineHint.startsWith('대상 선택')) {
        _timelineHint = '';
      }
      notifyListeners();
      return;
    }
    if (_isRelationMode) {
      _isRelationMode = false;
      _relationAnchorClipId = '';
      _clearNotice();
      notifyListeners();
      return;
    }
    if (_selectedClipId.isEmpty) {
      return;
    }
    _selectedClipId = '';
    _relationSelectedClipIds = const {};
    _dropClipDetail();
    _clearNotice();
    notifyListeners();
  }

  Future<void> _restoreActiveToolRun() async {
    if (jobId.isEmpty || _inferencePhase != InferencePanelPhase.hidden) {
      return;
    }
    late final List<ToolRunSnapshot> runs;
    try {
      runs = await _toolRunUseCase.listJobRuns(jobId: jobId);
    } catch (error) {
      rethrow;
    }
    if (_inferencePhase != InferencePanelPhase.hidden) {
      return;
    }
    ToolRunSnapshot? active;
    for (final run in runs) {
      if (run.isInProgress) {
        active = run;
      }
    }
    if (active == null) {
      return;
    }
    var toolName = '도구 실행';
    try {
      final tools = await _toolRunUseCase.listEnabledTools(
        includeDisabled: true,
      );
      for (final tool in tools) {
        if (tool.toolId == active.toolId && tool.name.isNotEmpty) {
          toolName = tool.name;
          break;
        }
      }
    } on ToolRunException {
      toolName = '도구 실행';
    }
    if (_isClosed || _inferencePhase != InferencePanelPhase.hidden) {
      return;
    }
    _inferenceModelName = toolName;
    _rememberOpenRun(active);
    unawaited(_followToolRun(_toolRunEpoch));
  }

  void _rememberOpenRun(ToolRunSnapshot run) {
    _activeRunId = run.runId;
    _inferenceMessage = run.status == ToolRunStatus.queued
        ? run.queueWaitLabel
        : '';
    _inferenceProgressPercent = run.progressPercent;
    _inferenceRemainingSeconds = run.estimatedRemainingSeconds;
    _inferencePhase = run.status == ToolRunStatus.running
        ? InferencePanelPhase.running
        : InferencePanelPhase.queued;
    notifyListeners();
  }

  Future<void> _followToolRun(int epoch) async {
    var didRetry = false;
    while (epoch == _toolRunEpoch && !_isClosed) {
      final runId = _activeRunId;
      if (runId.isEmpty) {
        return;
      }
      try {
        final run = await _toolRunUseCase.getRun(runId: runId);
        didRetry = false;
        if (epoch != _toolRunEpoch || _isClosed) {
          return;
        }
        if (run.isInProgress) {
          _rememberOpenRun(run);
          await Future<void>.delayed(toolRunPoll);
          continue;
        }
        await _finishToolRun(run, epoch);
        return;
      } on ToolRunException catch (error) {
        if (epoch != _toolRunEpoch || _isClosed) {
          return;
        }
        if (!didRetry) {
          didRetry = true;
          await Future<void>.delayed(toolRunPoll);
          continue;
        }
        _inferencePhase = InferencePanelPhase.failed;
        _inferenceMessage = error.message;
        notifyListeners();
        return;
      }
    }
  }

  Future<void> _finishToolRun(ToolRunSnapshot run, int epoch) async {
    if (epoch != _toolRunEpoch || _isClosed) {
      return;
    }
    switch (run.status) {
      case ToolRunStatus.queued:
      case ToolRunStatus.running:
        _rememberOpenRun(run);
      case ToolRunStatus.succeeded:
        await _replaceTimelineFromServer(clearHint: true);
        if (epoch != _toolRunEpoch || _isClosed) {
          return;
        }
        _commentListReloadCount += 1;
        await _loadCommentBoardMarks();
        if (epoch != _toolRunEpoch || _isClosed) {
          return;
        }
        _activeRunId = '';
        _inferenceMessage = '';
        _inferencePhase = InferencePanelPhase.hidden;
        notifyListeners();
      case ToolRunStatus.failed:
        _inferencePhase = InferencePanelPhase.failed;
        _inferenceMessage = run.errorMessage.isEmpty
            ? '도구 실행에 실패했습니다.'
            : run.errorMessage;
        notifyListeners();
      case ToolRunStatus.canceled:
        _activeRunId = '';
        _inferenceMessage = '';
        _inferencePhase = InferencePanelPhase.hidden;
        notifyListeners();
    }
  }

  void didClearTimelineHint() {
    if (_timelineHint.isEmpty) {
      return;
    }
    _timelineHint = '';
    notifyListeners();
  }

  Future<String?> _ensureTrackId(
    String name, {
    bool announceVectorSave = true,
  }) async {
    final existing = _trackIdByName(name);
    if (existing != null) {
      return existing;
    }
    final didCreate = await createTimelineTrack(
      name: name,
      announceVectorSave: announceVectorSave,
    );
    if (!didCreate) {
      return null;
    }
    return _trackIdByName(name);
  }

  /// 업로드마다 별도 녹화 트랙. 같은 asset이면 기존 녹화 트랙을 재사용한다.
  Future<String?> _ensureRecordingTrackId({
    required String assetId,
    required bool isVideo,
  }) async {
    final existingClip = _findAssetClip(assetId);
    if (existingClip != null &&
        _isRecordingTrackName(
          _trackName(existingClip.trackId),
          isVideo: isVideo,
        )) {
      return existingClip.trackId;
    }
    final wanted = _nextRecordingTrackName(isVideo: isVideo);
    if (!_hasRecordingTrack(isVideo: isVideo)) {
      final placeholder = isVideo
          ? SERVER_EMPTY_EQUIPMENT_VIDEO_TRACK_NAME
          : SERVER_EMPTY_EQUIPMENT_AUDIO_TRACK_NAME;
      final placeholderId = _trackIdByName(placeholder);
      if (placeholderId != null) {
        final didRename = await _commitServerWrite(
          () =>
              _updateTrackUseCase.execute(trackId: placeholderId, name: wanted),
          changedTrackCount: 1,
          announceVectorSave: false,
        );
        if (!didRename) {
          return null;
        }
        return _trackIdByName(wanted) ?? placeholderId;
      }
    }
    return _ensureTrackId(wanted, announceVectorSave: false);
  }

  String _nextRecordingTrackName({required bool isVideo}) {
    final base = isVideo
        ? RECORDING_VIDEO_TRACK_NAME
        : RECORDING_AUDIO_TRACK_NAME;
    if (_trackIdByName(base) == null) {
      return base;
    }
    var index = 2;
    while (_trackIdByName('$base $index') != null) {
      index += 1;
    }
    return '$base $index';
  }

  bool _hasRecordingTrack({required bool isVideo}) {
    for (final track in _timeline.tracks) {
      if (_isRecordingTrackName(track.name, isVideo: isVideo)) {
        return true;
      }
    }
    return false;
  }

  bool _isRecordingTrackName(String name, {required bool isVideo}) {
    final trimmed = name.trim();
    final base = isVideo
        ? RECORDING_VIDEO_TRACK_NAME
        : RECORDING_AUDIO_TRACK_NAME;
    return trimmed == base || trimmed.startsWith('$base ');
  }

  String? _trackIdByName(String name) {
    for (final track in _timeline.tracks) {
      if (track.name.trim() == name && track.trackId.isNotEmpty) {
        return track.trackId;
      }
    }
    return null;
  }

  Future<void> didTapDeleteSelection() async {
    if (_selectedClipId.isEmpty) {
      return;
    }
    final clipId = _selectedClipId;
    if (_timelineClip(clipId) == null) {
      _selectedClipId = '';
      _dropClipDetail();
      notifyListeners();
      return;
    }
    final didSave = await _commitServerWrite(
      () => _deleteClipUseCase.execute(clipId: clipId),
      changedTrackCount: _changedClipTrackCount(clipId),
    );
    if (didSave) {
      _selectedClipId = '';
      _dropClipDetail();
      notifyListeners();
    }
  }

  Future<bool> createTimelineTrack({
    required String name,
    int? order,
    bool? isVisible,
    bool announceVectorSave = true,
  }) {
    return _commitServerWrite(
      () => _createTrackUseCase.execute(
        jobId: jobId,
        name: name,
        order: order,
        isVisible: isVisible,
      ),
      changedTrackCount: 1,
      announceVectorSave: announceVectorSave,
    );
  }

  Future<void> updateTimelineTrack({
    required String trackId,
    String? name,
    int? order,
    bool? isVisible,
  }) {
    return _commitServerWrite(
      () => _updateTrackUseCase.execute(
        trackId: trackId,
        name: name,
        order: order,
        isVisible: isVisible,
      ),
      changedTrackCount: 1,
    );
  }

  Future<void> deleteTimelineTrack(String trackId) {
    return _commitServerWrite(
      () => _deleteTrackUseCase.execute(trackId: trackId),
      changedTrackCount: 1,
    );
  }

  Future<bool> createTimelineClip({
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
    String sourceLimitNs = '',
    String sourceClipId = '',
    bool announceVectorSave = true,
  }) {
    return _commitServerWrite(
      () => _createClipUseCase.execute(
        trackId: trackId,
        kind: kind,
        startNs: startNs,
        endNs: endNs,
        assetId: assetId,
        labelValueId: '',
        description: description,
        fromClipId: fromClipId,
        toClipId: toClipId,
        sourceStartNs: sourceStartNs,
        sourceEndNs: sourceEndNs,
        sourceLimitNs: sourceLimitNs,
        sourceClipId: sourceClipId,
      ),
      changedTrackCount: 1,
      announceVectorSave: announceVectorSave,
    );
  }

  Future<bool> updateTimelineClip({
    required String clipId,
    String? trackId,
    String? startNs,
    String? endNs,
    String? assetId,
    String? labelValueId,
    String? description,
    bool? isReviewed,
    bool announceVectorSave = true,
  }) {
    final clip = _timelineClip(clipId);
    if (clip == null) {
      return Future.value(false);
    }
    final nextTrackId = trackId == null || trackId == clip.trackId
        ? null
        : trackId;
    final nextStart = startNs == null || startNs == clip.startNs
        ? null
        : startNs;
    final nextEnd = endNs == null || endNs == clip.endNs ? null : endNs;
    final nextAssetId = assetId == null || assetId == clip.assetId
        ? null
        : assetId;
    final nextDescription =
        description == null || description == clip.description
        ? null
        : description;
    if (nextTrackId == null &&
        nextStart == null &&
        nextEnd == null &&
        nextAssetId == null &&
        labelValueId == null &&
        nextDescription == null &&
        isReviewed == null) {
      return Future.value(true);
    }
    final resolvedStart = nextStart ?? clip.startNs;
    final resolvedEnd = nextEnd ?? clip.endNs;
    if ((nextStart != null || nextEnd != null) &&
        !isOpenNanosecondInterval(resolvedStart, resolvedEnd)) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return Future.value(false);
    }
    return _commitServerWrite(
      () => _updateClipUseCase.execute(
        clipId: clipId,
        trackId: nextTrackId,
        startNs: nextStart,
        endNs: nextEnd,
        assetId: nextAssetId,
        labelValueId: labelValueId,
        description: nextDescription,
        isReviewed: isReviewed,
      ),
      changedTrackCount: _changedClipTrackCount(
        clipId,
        nextTrackId: nextTrackId,
      ),
      announceVectorSave: announceVectorSave,
    );
  }

  Future<String?> didSaveTimeline({
    required String name,
    required String description,
  }) async {
    final nextName = name.trim();
    if (nextName.isEmpty) {
      return '타임라인 이름을 입력하세요.';
    }
    final nextDescription = description.trim();
    final changedName = nextName == _timeline.name ? null : nextName;
    final changedDescription = nextDescription == _timeline.description
        ? null
        : nextDescription;
    if (changedName == null && changedDescription == null) {
      return null;
    }
    final didSave = await _commitServerWrite(
      () => _updateTimelineUseCase.execute(
        jobId: jobId,
        name: changedName,
        description: changedDescription,
      ),
      changedTrackCount: _changedTimelineTrackCount(),
    );
    if (didSave) {
      return null;
    }
    return _writeFailureMessage('타임라인을 저장하지 못했습니다.');
  }

  Future<String?> didDeleteTimeline() async {
    final didDelete = await _commitServerWrite(
      () => _deleteTimelineUseCase.execute(jobId: jobId),
      changedTrackCount: _changedTimelineTrackCount(),
    );
    if (!didDelete) {
      return _writeFailureMessage('타임라인을 지우지 못했습니다.');
    }
    _selectedClipId = '';
    _selectedTrackId = '';
    _relationSelectedClipIds = const {};
    _dropClipDetail();
    _relationAnchorClipId = '';
    _isRelationMode = false;
    notifyListeners();
    return null;
  }

  String _writeFailureMessage(String fallback) {
    return _timelineHint.isEmpty ? fallback : _timelineHint;
  }

  Future<void> didSubmitNewTimelineTrack(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      _timelineHint = '트랙 이름을 입력하세요.';
      notifyListeners();
      return;
    }
    await createTimelineTrack(name: trimmed);
  }

  Future<void> didSubmitTimelineTrackName(String name) {
    final track = selectedServerTrack;
    if (track == null) {
      return Future.value();
    }
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      _timelineHint = '트랙 이름을 입력하세요.';
      notifyListeners();
      return Future.value();
    }
    if (trimmed == track.name.trim()) {
      return Future.value();
    }
    return updateTimelineTrack(trackId: track.trackId, name: trimmed);
  }

  Future<void> didTapDeleteSelectedTimelineTrack() async {
    final track = selectedServerTrack;
    if (track == null) {
      return;
    }
    final didSave = await _commitServerWrite(
      () => _deleteTrackUseCase.execute(trackId: track.trackId),
      changedTrackCount: 1,
    );
    if (didSave) {
      _selectedClipId = '';
      _selectedTrackId = '';
      _dropClipDetail();
      notifyListeners();
    }
  }

  Future<void> didPlaceUploadedRecording({
    required String assetId,
    required bool isVideo,
  }) async {
    if (assetId.isEmpty) {
      return;
    }
    final didReload = await _replaceTimelineFromServer(clearHint: false);
    if (!didReload) {
      throw JobTimelineException(
        _timelineHint.isEmpty ? '타임라인을 불러오지 못했습니다.' : _timelineHint,
      );
    }
    if (_isClosed) {
      return;
    }
    final trackId = await _ensureRecordingTrackId(
      assetId: assetId,
      isVideo: isVideo,
    );
    if (trackId == null) {
      throw JobTimelineException(
        _timelineHint.isEmpty ? '녹화 트랙을 만들 수 없습니다.' : _timelineHint,
      );
    }
    try {
      _attachments = await _listHistoryWorkAttachmentsUseCase.execute(
        jobId: jobId,
      );
    } catch (_) {
      // 첨부 길이를 모르면 5초 클립으로 놓는다.
    }
    if (_isClosed) {
      return;
    }
    final range = _recordingClipRangeAtPlayhead(assetId);
    final existing = _findAssetClip(assetId);
    if (existing != null && existing.trackId == trackId) {
      if (existing.startNs == range.startNs && existing.endNs == range.endNs) {
        _selectPlacedRecordingClip(assetId, isVideo: isVideo);
        return;
      }
      final didMove = await updateTimelineClip(
        clipId: existing.clipId,
        startNs: range.startNs,
        endNs: range.endNs,
        announceVectorSave: false,
      );
      if (!didMove) {
        throw JobTimelineException(
          _timelineHint.isEmpty ? '녹화 클립 위치를 맞추지 못했습니다.' : _timelineHint,
        );
      }
      _selectPlacedRecordingClip(assetId, isVideo: isVideo);
      return;
    }
    if (existing != null) {
      final didMove = await updateTimelineClip(
        clipId: existing.clipId,
        trackId: trackId,
        startNs: range.startNs,
        endNs: range.endNs,
        announceVectorSave: false,
      );
      if (!didMove) {
        throw JobTimelineException(
          _timelineHint.isEmpty ? '녹화 트랙으로 옮기지 못했습니다.' : _timelineHint,
        );
      }
      _selectPlacedRecordingClip(assetId, isVideo: isVideo);
      return;
    }
    final didSave = await createTimelineClip(
      trackId: trackId,
      kind: isVideo ? TimelineClipKind.video : TimelineClipKind.audio,
      startNs: range.startNs,
      endNs: range.endNs,
      assetId: assetId,
      sourceStartNs: range.sourceStartNs,
      sourceEndNs: range.sourceEndNs,
      sourceLimitNs: range.sourceLimitNs,
      announceVectorSave: false,
    );
    if (!didSave) {
      throw JobTimelineException(
        _timelineHint.isEmpty ? '녹화 클립을 만들지 못했습니다.' : _timelineHint,
      );
    }
    _selectPlacedRecordingClip(assetId, isVideo: isVideo);
  }

  /// 녹화 업로드 완료 후 타임라인·Assets만 갱신. 전체 로딩 오버레이는 쓰지 않는다.
  Future<void> refreshAfterRecordingUpload() async {
    if (_isClosed || jobId.isEmpty) {
      return;
    }
    _commentListReloadCount += 1;
    notifyListeners();
    await _replaceTimelineFromServer(clearHint: false);
    if (_isClosed) {
      return;
    }
    await Future.wait<void>([_loadSideAssets(), _loadCommentBoardMarks()]);
    if (!_isClosed) {
      notifyListeners();
    }
  }

  void _selectPlacedRecordingClip(String assetId, {required bool isVideo}) {
    if (isVideo || _isClosed) {
      return;
    }
    final clip = _findAssetClip(assetId);
    if (clip == null || clip.clipId.isEmpty) {
      return;
    }
    _selectedClipId = clip.clipId;
    notifyListeners();
  }

  ({
    String startNs,
    String endNs,
    String sourceStartNs,
    String sourceEndNs,
    String sourceLimitNs,
  })
  _recordingClipRangeAtPlayhead(String assetId) {
    final attachment = _attachmentById(assetId);
    final durationNs = attachment?.durationNs.trim() ?? '';
    final hasDuration = durationNs.isNotEmpty && durationNs != '0';
    final span = spanSeconds;
    final startSeconds = playheadSeconds < 0
        ? 0.0
        : playheadSeconds.clamp(0.0, span);
    final startNs = nanosecondsFromSeconds(startSeconds);
    final String endNs;
    final String sourceStartNs;
    final String sourceEndNs;
    if (hasDuration) {
      endNs = addNanoseconds(startNs, durationNs);
      sourceStartNs = '0';
      sourceEndNs = durationNs;
      if (!sourceIntervalFitsAsset(
        sourceStartNs: sourceStartNs,
        sourceEndNs: sourceEndNs,
        assetDurationNs: durationNs,
      )) {
        throw const JobTimelineException('소스 구간이 올바르지 않습니다.');
      }
    } else {
      endNs = nanosecondsFromSeconds(
        startSeconds + DEFAULT_TIMELESS_CLIP_SECONDS,
      );
      sourceStartNs = '';
      sourceEndNs = '';
    }
    if (!isOpenNanosecondInterval(startNs, endNs)) {
      throw const JobTimelineException('구간이 너무 짧습니다.');
    }
    return (
      startNs: startNs,
      endNs: endNs,
      sourceStartNs: sourceStartNs,
      sourceEndNs: sourceEndNs,
      sourceLimitNs: hasDuration ? durationNs : '',
    );
  }

  TimelineClip? _findAssetClip(String assetId) {
    for (final track in _timeline.tracks) {
      for (final clip in track.clips) {
        if (clip.assetId == assetId) {
          return clip;
        }
      }
    }
    return null;
  }

  Future<void> didCreateTimelineClipOnTrack({
    required String trackId,
    required WorkAttachment attachment,
    required double startSeconds,
  }) async {
    if (!isServerTimelineTrack(trackId) || attachment.attachmentId.isEmpty) {
      return;
    }
    if (startSeconds < 0) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return;
    }
    final startNs = nanosecondsFromSeconds(startSeconds);
    final durationNs = attachment.durationNs.trim();
    final hasDuration = durationNs.isNotEmpty && durationNs != '0';
    final String endNs;
    final String sourceStartNs;
    final String sourceEndNs;
    if (hasDuration) {
      endNs = addNanoseconds(startNs, durationNs);
      sourceStartNs = '0';
      sourceEndNs = durationNs;
      if (!sourceIntervalFitsAsset(
        sourceStartNs: sourceStartNs,
        sourceEndNs: sourceEndNs,
        assetDurationNs: durationNs,
      )) {
        _timelineHint = '소스 구간이 올바르지 않습니다.';
        notifyListeners();
        return;
      }
    } else {
      endNs = nanosecondsFromSeconds(
        startSeconds + DEFAULT_TIMELESS_CLIP_SECONDS,
      );
      sourceStartNs = '';
      sourceEndNs = '';
    }
    if (!isOpenNanosecondInterval(startNs, endNs)) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return;
    }
    final kind = _clipKindForAttachment(attachment);
    final didSave = await createTimelineClip(
      trackId: trackId,
      kind: kind,
      startNs: startNs,
      endNs: endNs,
      assetId: attachment.attachmentId,
      sourceStartNs: sourceStartNs,
      sourceEndNs: sourceEndNs,
      sourceLimitNs: hasDuration ? durationNs : '',
    );
    if (didSave) {
      _createdClipNotice = _noticeForCreatedClip(
        kind: kind,
        detail: attachment.fileName,
      );
    }
  }

  Future<void> didDropAsset({
    required String dragData,
    required String trackId,
    required double startSeconds,
  }) {
    _createdClipNotice = null;
    if (dragData.startsWith('media:')) {
      didRejectMediaDrop();
      return Future.value();
    }
    final attachmentId = _attachmentIdFromDragData(dragData);
    if (isServerTimelineTrack(trackId)) {
      if (attachmentId == null) {
        return Future.value();
      }
      final attachment = _attachmentById(attachmentId);
      if (attachment == null) {
        return Future.value();
      }
      return didCreateTimelineClipOnTrack(
        trackId: trackId,
        attachment: attachment,
        startSeconds: startSeconds,
      );
    }
    return Future.value();
  }

  void didTapToggleRelationMode() {
    _isRelationMode = !_isRelationMode;
    _relationAnchorClipId = '';
    _pendingRelationDraft = null;
    if (_isRelationMode) {
      _isCommentTargetSelectMode = false;
      if (_timelineHint.startsWith('대상 선택')) {
        _timelineHint = '';
      }
    }
    _noticeText = '';
    notifyListeners();
  }

  void didTapCancelRelationMode() {
    if (!_isRelationMode && _pendingRelationDraft == null) {
      return;
    }
    _isRelationMode = false;
    _relationAnchorClipId = '';
    _pendingRelationDraft = null;
    notifyListeners();
  }

  RelationCommentDraft? takePendingRelationDraft() {
    final draft = _pendingRelationDraft;
    _pendingRelationDraft = null;
    return draft;
  }

  Future<bool> didTapClipForRelation(String clipId) async {
    _createdClipNotice = null;
    if (!_isRelationMode || clipId.isEmpty) {
      return false;
    }
    final clip = _timelineClip(clipId);
    if (clip == null) {
      return false;
    }
    if (_relationAnchorClipId.isEmpty) {
      _relationAnchorClipId = clipId;
      _selectedClipId = clipId;
      notifyListeners();
      return true;
    }
    if (_relationAnchorClipId == clipId) {
      return true;
    }
    final anchor = _timelineClip(_relationAnchorClipId);
    if (anchor == null) {
      return false;
    }
    final startNs = _earlierNanoseconds(anchor.startNs, clip.startNs);
    final endNs = _laterNanoseconds(anchor.endNs, clip.endNs);
    if (startNs == null ||
        endNs == null ||
        !isOpenNanosecondInterval(startNs, endNs)) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return true;
    }
    _pendingRelationDraft = (
      fromClipId: anchor.clipId,
      toClipId: clip.clipId,
      body: '${labelForClip(anchor)} ↔ ${labelForClip(clip)}',
    );
    notifyListeners();
    return true;
  }

  Future<void> didConfirmRelationComment({
    required RelationCommentDraft draft,
    required String body,
    List<String> labelValueIds = const [],
    String authorAccountId = '',
  }) async {
    final trimmedBody = body.trim();
    if (trimmedBody.isEmpty ||
        draft.fromClipId.isEmpty ||
        draft.toClipId.isEmpty) {
      return;
    }
    try {
      final created = await _createScreenCommentUseCase.execute(
        jobId: jobId,
        targets: [
          ScreenCommentTarget.clipWhole(clipId: draft.fromClipId),
          ScreenCommentTarget.clipWhole(clipId: draft.toClipId),
        ],
        body: trimmedBody,
        startedAt: DateTime.now(),
        labelValueIds: labelValueIds,
        authorAccountId: authorAccountId,
      );
      _boardComments = [
        created,
        for (final existing in _boardComments)
          if (existing.commentId != created.commentId) existing,
      ];
      _commentBoardMarks = commentBoardMarksFromComments(_boardComments);
      _commentRelationLinks = commentRelationLinksFromComments(_boardComments);
      _selectedCommentId = created.commentId;
      final relationClipIds = {
        for (final target in created.targets)
          if (target.clipId.isNotEmpty) target.clipId,
      };
      _relationSelectedClipIds = relationClipIds.length >= 2
          ? relationClipIds
          : const {};
      _isRelationMode = false;
      _relationAnchorClipId = '';
      _pendingRelationDraft = null;
      _commentListReloadCount += 1;
      _noticeText = '관계 코멘트를 등록했습니다.';
      notifyListeners();
    } catch (_) {
      _timelineHint = '관계 코멘트를 만들지 못했습니다.';
      notifyListeners();
    }
  }

  String? _earlierNanoseconds(String left, String right) {
    final leftValue = BigInt.tryParse(left);
    final rightValue = BigInt.tryParse(right);
    if (leftValue == null || rightValue == null) {
      return null;
    }
    return leftValue <= rightValue ? left : right;
  }

  String? _laterNanoseconds(String left, String right) {
    final leftValue = BigInt.tryParse(left);
    final rightValue = BigInt.tryParse(right);
    if (leftValue == null || rightValue == null) {
      return null;
    }
    return leftValue >= rightValue ? left : right;
  }

  WorkAttachment? _attachmentById(String attachmentId) {
    if (attachmentId.isEmpty) {
      return null;
    }
    for (final attachment in _assetsPageRows) {
      if (attachment.attachmentId == attachmentId) {
        return attachment;
      }
    }
    for (final attachment in _attachments) {
      if (attachment.attachmentId == attachmentId) {
        return attachment;
      }
    }
    return null;
  }

  String? _attachmentIdFromDragData(String dragData) {
    if (!dragData.startsWith(ASSET_DRAG_PREFIX)) {
      return null;
    }
    final attachmentId = dragData.substring(ASSET_DRAG_PREFIX.length).trim();
    if (attachmentId.isEmpty) {
      return null;
    }
    return attachmentId;
  }

  CreatedClipNotice _noticeForCreatedClip({
    required TimelineClipKind kind,
    required String detail,
  }) {
    final kindLabel = timelineClipKindLabel(kind);
    final trimmed = detail.trim();
    return CreatedClipNotice(
      kindLabel: kindLabel,
      body: trimmed.isEmpty ? kindLabel : trimmed,
    );
  }

  TimelineClipKind _clipKindForAttachment(WorkAttachment attachment) {
    final clipKind = attachment.clipKind;
    if (clipKind != null) {
      return clipKind;
    }
    switch (attachment.fileType) {
      case WorkAttachmentType.video:
        return TimelineClipKind.video;
      case WorkAttachmentType.audio:
        return TimelineClipKind.audio;
      case WorkAttachmentType.image:
        return TimelineClipKind.image;
      case WorkAttachmentType.pdf:
        return TimelineClipKind.pdf;
      case WorkAttachmentType.text:
        return TimelineClipKind.file;
    }
  }

  Future<void> didCommitClipRange(
    String clipId,
    double startSeconds,
    double endSeconds,
  ) async {
    final clip = _timelineClip(clipId);
    if (clip == null) {
      return;
    }
    final start = startSeconds < endSeconds ? startSeconds : endSeconds;
    final end = startSeconds < endSeconds ? endSeconds : startSeconds;
    final startNs = nanosecondsFromSeconds(start);
    final endNs = nanosecondsFromSeconds(end);
    if (!isOpenNanosecondInterval(startNs, endNs)) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return;
    }
    await updateTimelineClip(clipId: clipId, startNs: startNs, endNs: endNs);
  }

  void didDismissVectorSaveNotice() {
    if (_vectorSaveTrackCount == null) {
      return;
    }
    _vectorSaveTrackCount = null;
    notifyListeners();
  }

  int _changedTimelineTrackCount() {
    final count = _timeline.tracks.length;
    if (count < 1) {
      return 1;
    }
    return count;
  }

  int _changedClipTrackCount(String clipId, {String? nextTrackId}) {
    final clip = _timelineClip(clipId);
    if (clip == null) {
      return 1;
    }
    if (nextTrackId == null || nextTrackId == clip.trackId) {
      return 1;
    }
    return 2;
  }

  Future<bool> _commitServerWrite(
    Future<void> Function() write, {
    required int changedTrackCount,
    bool announceVectorSave = true,
  }) async {
    if (_isSavingTimeline || jobId.isEmpty) {
      return false;
    }
    _isSavingTimeline = true;
    var didSave = false;
    try {
      try {
        await write();
      } on JobTimelineException catch (error) {
        await _applyWriteFailure(error);
        return false;
      } catch (error) {
        _timelineHint = error.toString();
        return false;
      }
      didSave = await _replaceTimelineFromServer(clearHint: true);
      if (didSave && announceVectorSave) {
        _vectorSaveTrackCount = changedTrackCount < 1 ? 1 : changedTrackCount;
      }
      return didSave;
    } finally {
      _isSavingTimeline = false;
      notifyListeners();
    }
  }

  Future<void> _applyWriteFailure(JobTimelineException error) async {
    switch (error.failure) {
      case JobTimelineFailure.aborted:
        final didRefresh = await _replaceTimelineFromServer(clearHint: false);
        if (didRefresh) {
          _timelineHint = error.message.isEmpty
              ? '타임라인 상태가 바뀌어 다시 불러왔습니다.'
              : '타임라인 상태가 바뀌어 다시 불러왔습니다. ${error.message}';
        }
      case JobTimelineFailure.notFound:
        final didRefresh = await _replaceTimelineFromServer(clearHint: false);
        if (didRefresh) {
          _timelineHint = error.message.isEmpty
              ? '대상을 찾지 못해 타임라인을 다시 불러왔습니다.'
              : error.message;
        }
      case JobTimelineFailure.failedPrecondition:
      case JobTimelineFailure.invalidArgument:
      case JobTimelineFailure.unknown:
        _timelineHint = error.message;
    }
  }

  Future<bool> _replaceTimelineFromServer({required bool clearHint}) async {
    try {
      _timeline = await _getJobTimelineUseCase.execute(jobId: jobId);
      _clipDetailCache.clear();
      _overlayEpoch += 1;
      _clearOverlayBodies();
      _playhead.clampToSpan(spanSeconds);
      if (clearHint) {
        _timelineHint = '';
      }
      return true;
    } on JobTimelineException catch (error) {
      _timelineHint = error.message;
      return false;
    } catch (error) {
      _timelineHint = error.toString();
      return false;
    }
  }

  void didCommitBarRange(
    String attachmentId,
    double startSeconds,
    double endSeconds,
  ) {
    final index = _bars.indexWhere((bar) => bar.attachmentId == attachmentId);
    if (index < 0) {
      return;
    }
    final start = startSeconds < endSeconds ? startSeconds : endSeconds;
    final end = startSeconds < endSeconds ? endSeconds : startSeconds;
    if (end - start < MIN_REGION_SECONDS) {
      _timelineHint = '구간이 너무 짧습니다.';
      notifyListeners();
      return;
    }
    final next = [..._bars];
    next[index] = next[index].copyWith(
      startSeconds: start < 0 ? 0 : start,
      endSeconds: end,
    );
    if (next[index].endSeconds - next[index].startSeconds <
        MIN_REGION_SECONDS) {
      next[index] = next[index].copyWith(
        endSeconds: next[index].startSeconds + MIN_REGION_SECONDS,
      );
    }
    _bars = next;
    _timelineHint = '';
    notifyListeners();
  }

  void didRejectMediaDrop() {
    _timelineHint = '영상·오디오는 타임라인에 떨어뜨릴 수 없습니다.';
    notifyListeners();
  }

  bool isServerTimelineTrack(String trackId) {
    for (final track in _timeline.tracks) {
      if (track.trackId == trackId) {
        return true;
      }
    }
    return false;
  }

  TimelineClip? _videoClipAt(double seconds) {
    TimelineClip? chosen;
    var chosenStart = 0.0;
    for (final clip in timelineClips) {
      if (clip.kind != TimelineClipKind.video || clip.playbackUrl.isEmpty) {
        continue;
      }
      final start = secondsFromNanoseconds(clip.startNanoseconds);
      final end = secondsFromNanoseconds(clip.endNanoseconds);
      if (seconds < start || seconds >= end) {
        continue;
      }
      if (chosen == null || start < chosenStart) {
        chosen = clip;
        chosenStart = start;
      }
    }
    return chosen;
  }

  TimelineClip? _timelineClip(String clipId) {
    for (final clip in timelineClips) {
      if (clip.clipId == clipId) {
        return clip;
      }
    }
    return null;
  }

  String _trackName(String trackId) {
    for (final track in _timeline.tracks) {
      if (track.trackId == trackId && track.name.trim().isNotEmpty) {
        return track.name.trim();
      }
    }
    return '트랙';
  }

  int _preferredLabelRootIndex(String name) {
    final key = name.trim().toLowerCase();
    final index = _PREFERRED_LABEL_ROOT_NAMES.indexOf(key);
    return index < 0 ? _PREFERRED_LABEL_ROOT_NAMES.length : index;
  }

  String clipCaption(TimelineClip clip) {
    final text = labelForClip(clip);
    if (clip.labelValueId.isEmpty) {
      return text;
    }
    return '#$text';
  }

  void didReceiveWorkName(String workName) {
    _workName = workName.trim();
    notifyListeners();
  }

  bool isTrackVisible(String trackId) => !_hiddenTrackIds.contains(trackId);

  bool get areAllTracksEnabled {
    for (final track in timelineTracks) {
      if (!isTrackVisible(track.trackId)) {
        return false;
      }
    }
    return timelineTracks.isNotEmpty;
  }

  CreatedClipNotice? takeCreatedClipNotice() {
    final notice = _createdClipNotice;
    _createdClipNotice = null;
    return notice;
  }

  void didTapToggleLane(String attachmentId) {
    if (_hiddenAttachmentIds.contains(attachmentId)) {
      _hiddenAttachmentIds.remove(attachmentId);
    } else {
      _hiddenAttachmentIds.add(attachmentId);
    }
    _playhead.clampToSpan(spanSeconds);
    notifyListeners();
  }

  bool isBarHidden(String attachmentId) {
    return _hiddenAttachmentIds.contains(attachmentId);
  }

  void didChangeAssetsSearch(String query) {
    final next = query;
    if (next == _assetsSearchQuery) {
      return;
    }
    _assetsSearchQuery = next;
    _resetAssetsPageCache();
    notifyListeners();
    _loadAssetsPage(1);
  }

  void didTapRefresh() {
    openTimeline();
  }

  void didTapToggleAssets() {
    final willOpen = _side != VideoMultimodalSide.assets;
    _toggleSide(VideoMultimodalSide.assets);
    if (willOpen &&
        _assetsPageRows.isEmpty &&
        !_isLoadingAssetsPage &&
        jobId.isNotEmpty) {
      unawaited(_loadAssetsPage(1));
    }
  }

  void didTapToggleProperties() {
    _toggleSide(VideoMultimodalSide.properties);
  }

  void didTapToggleComments() {
    _toggleSide(VideoMultimodalSide.comments);
  }

  /// 보드 상단 핸들을 위로 끌면 커지고, 아래로 끌면 줄어든다.
  void didDragTimelineBoardHeight(double deltaDy, {required double maxHeight}) {
    final limit = maxHeight.clamp(MIN_TIMELINE_HEIGHT, MAX_TIMELINE_HEIGHT);
    _timelineBoardHeight = (_timelineBoardHeight - deltaDy).clamp(
      MIN_TIMELINE_HEIGHT,
      limit,
    );
    notifyListeners();
  }

  void didShowNotice(String text) {
    _noticeText = text;
    notifyListeners();
  }

  void didTapPendingAction(String actionLabel) {
    _noticeText = '$actionLabel은 이 화면에서 아직 연결하지 않았습니다.';
    notifyListeners();
  }

  void _toggleSide(VideoMultimodalSide next) {
    _side = _side == next ? VideoMultimodalSide.none : next;
    _isTrackMenuOpen = false;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapCloseSide() {
    if (_side == VideoMultimodalSide.none) {
      return;
    }
    _side = VideoMultimodalSide.none;
    _noteScreenCommentChange();
    notifyListeners();
  }

  void didTapToggleTrackVisibility(String trackId) {
    if (_hiddenTrackIds.contains(trackId)) {
      _hiddenTrackIds.remove(trackId);
    } else {
      _hiddenTrackIds.add(trackId);
    }
    _coveringVideoClipId = '';
    notifyListeners();
  }

  void didTapEnableAllTracks() {
    if (_hiddenTrackIds.isEmpty) {
      return;
    }
    _hiddenTrackIds.clear();
    _coveringVideoClipId = '';
    notifyListeners();
  }

  void didTapDisableAllTracks() {
    final trackIds = [for (final track in timelineTracks) track.trackId];
    if (trackIds.isEmpty) {
      return;
    }
    var changed = false;
    for (final trackId in trackIds) {
      if (_hiddenTrackIds.add(trackId)) {
        changed = true;
      }
    }
    if (!changed) {
      return;
    }
    _coveringVideoClipId = '';
    notifyListeners();
  }

  void didTapToggleAllTracks() {
    if (areAllTracksEnabled) {
      didTapDisableAllTracks();
      return;
    }
    didTapEnableAllTracks();
  }

  void didTapToggleTrackMenu() {
    _isTrackMenuOpen = !_isTrackMenuOpen;
    notifyListeners();
  }

  void didDismissNotice() {
    if (_noticeText.isEmpty) {
      return;
    }
    _clearNotice();
    notifyListeners();
  }

  void _clearNotice() {
    _noticeText = '';
  }

  @override
  void dispose() {
    _isClosed = true;
    _clipDetailLoadGate.clearPending();
    _playhead.dispose();
    _clipDetailEpoch += 1;
    _toolRunEpoch += 1;
    _labelEpoch += 1;
    _overlayEpoch += 1;
    super.dispose();
  }
}
