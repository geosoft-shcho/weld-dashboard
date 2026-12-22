import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../domain/entities/screen_comment.dart';
import '../../navigation/app_coordinator.dart';

/// 공통 머리 녹화·(2차)글이 쓰는 현재 화면 스냅샷.
class ScreenCommentSession extends ChangeNotifier {
  static const double _START_X = 24;
  static const double _START_Y = 24;
  static const double RECORDING_DEFAULT_WIDTH = 340;
  static const double RECORDING_MIN_WIDTH = 300;
  static const double RECORDING_MAX_WIDTH = 640;
  static const double RECORDING_DEFAULT_PREVIEW_HEIGHT = 180;
  static const double RECORDING_MIN_PREVIEW_HEIGHT = 120;
  static const double RECORDING_MAX_PREVIEW_HEIGHT = 480;
  static const double COMMENT_DEFAULT_WIDTH = 420;
  static const double COMMENT_MIN_WIDTH = 320;
  static const double COMMENT_MAX_WIDTH = 860;
  static const double COMMENT_DEFAULT_HEIGHT = 340;
  static const double COMMENT_MIN_HEIGHT = 240;
  static const double COMMENT_MAX_HEIGHT = 720;

  Object? _owner;
  String _screen = 'collection';
  String _jobId = '';
  String _passId = '';
  bool _placesOnTimeline = false;
  bool _capturesScreenComment = true;
  List<Map<String, Object?>> Function()? _takeContext;
  List<ScreenCommentTarget> Function()? _takeTargets;
  bool Function()? _canSelectCommentTargets;
  bool Function()? _isCommentTargetSelectMode;
  void Function()? _onToggleCommentTargetSelect;
  void Function(ScreenCommentTarget target)? _onRemoveCommentTarget;
  void Function()? _onCommentComposeClosed;
  void Function()? _onRecordingStarted;
  Future<void> Function({required String assetId, required bool isVideo})?
  _onRecordingPlaced;
  Future<void> Function()? _onUploaded;
  Future<void> Function()? _onUploadCompleted;
  void Function()? _onCommentListReloaded;

  bool _isRecordingOpen = false;
  bool _isMinimized = false;
  double _offsetX = _START_X;
  double _offsetY = _START_Y;
  double _recordingWidth = RECORDING_DEFAULT_WIDTH;
  double _recordingPreviewHeight = RECORDING_DEFAULT_PREVIEW_HEIGHT;

  bool _isCommentOpen = false;
  bool _isCommentMinimized = false;
  double _commentOffsetX = _START_X + RECORDING_DEFAULT_WIDTH + 16;
  double _commentOffsetY = _START_Y;
  double _commentWidth = COMMENT_DEFAULT_WIDTH;
  double _commentHeight = COMMENT_DEFAULT_HEIGHT;
  String _activeCommentId = '';
  String _commentDraftBody = '';
  bool _hasSavedActiveComment = false;
  int _commentSessionToken = 0;
  Completer<bool>? _commentCompleter;

  int _listReloadToken = 0;

  String get screen => _screen;
  String get jobId => _jobId;
  String get passId => _passId;
  bool get placesOnTimeline => _placesOnTimeline;
  bool get capturesScreenComment => _capturesScreenComment;
  bool get isRecordingOpen => _isRecordingOpen;
  bool get isMinimized => _isMinimized;
  double get offsetX => _offsetX;
  double get offsetY => _offsetY;
  double get recordingWidth => _recordingWidth;
  double get recordingPreviewHeight => _recordingPreviewHeight;
  bool get isCommentOpen => _isCommentOpen;
  bool get isCommentMinimized => _isCommentMinimized;
  double get commentOffsetX => _commentOffsetX;
  double get commentOffsetY => _commentOffsetY;
  double get commentWidth => _commentWidth;
  double get commentHeight => _commentHeight;
  String get activeCommentId => _activeCommentId;
  String get commentDraftBody => _commentDraftBody;
  bool get hasSavedActiveComment => _hasSavedActiveComment;
  int get commentSessionToken => _commentSessionToken;
  int get listReloadToken => _listReloadToken;

  void bind({
    required Object owner,
    required String screen,
    String jobId = '',
    String passId = '',
    bool placesOnTimeline = false,
    bool capturesScreenComment = true,
    List<Map<String, Object?>> Function()? takeContext,
    List<ScreenCommentTarget> Function()? takeTargets,
    bool Function()? canSelectCommentTargets,
    bool Function()? isCommentTargetSelectMode,
    void Function()? onToggleCommentTargetSelect,
    void Function(ScreenCommentTarget target)? onRemoveCommentTarget,
    void Function()? onCommentComposeClosed,
    void Function()? onRecordingStarted,
    Future<void> Function({required String assetId, required bool isVideo})?
    onRecordingPlaced,
    Future<void> Function()? onUploaded,
    Future<void> Function()? onUploadCompleted,
    void Function()? onCommentListReloaded,
  }) {
    final didChange =
        !identical(_owner, owner) ||
        _screen != screen ||
        _jobId != jobId ||
        _passId != passId ||
        _placesOnTimeline != placesOnTimeline ||
        _capturesScreenComment != capturesScreenComment;
    _owner = owner;
    _screen = screen;
    _jobId = jobId;
    _passId = passId;
    _placesOnTimeline = placesOnTimeline;
    _capturesScreenComment = capturesScreenComment;
    _takeContext = takeContext;
    _takeTargets = takeTargets;
    _canSelectCommentTargets = canSelectCommentTargets;
    _isCommentTargetSelectMode = isCommentTargetSelectMode;
    _onToggleCommentTargetSelect = onToggleCommentTargetSelect;
    _onRemoveCommentTarget = onRemoveCommentTarget;
    _onCommentComposeClosed = onCommentComposeClosed;
    _onRecordingStarted = onRecordingStarted;
    _onRecordingPlaced = onRecordingPlaced;
    _onUploaded = onUploaded;
    _onUploadCompleted = onUploadCompleted;
    _onCommentListReloaded = onCommentListReloaded;
    if (didChange) {
      _notifyAfterBuild();
    }
  }

  void unbind(Object owner) {
    if (!identical(_owner, owner)) {
      return;
    }
    _owner = null;
    _takeContext = null;
    _takeTargets = null;
    _canSelectCommentTargets = null;
    _isCommentTargetSelectMode = null;
    _onToggleCommentTargetSelect = null;
    _onRemoveCommentTarget = null;
    _onCommentComposeClosed = null;
    _onRecordingStarted = null;
    _onRecordingPlaced = null;
    _onUploaded = null;
    _onUploadCompleted = null;
    _onCommentListReloaded = null;
    _placesOnTimeline = false;
    _notifyAfterBuild();
  }

  /// binder mount/update는 빌드 중에 호출되므로, 구독 화면 rebuild를 다음 턴으로 미룬다.
  void _notifyAfterBuild() {
    scheduleMicrotask(() {
      notifyListeners();
    });
  }

  /// binder가 없을 때 내비 상태로 screen·job·pass를 맞춘다.
  void didSyncFromCoordinator(AppCoordinator coordinator) {
    if (_owner != null) {
      return;
    }
    final nextScreen = commentScreenFor(coordinator);
    final nextJob = _jobIdFor(coordinator);
    final nextPass = _passIdFor(coordinator);
    if (nextScreen == _screen && nextJob == _jobId && nextPass == _passId) {
      return;
    }
    _screen = nextScreen;
    _jobId = nextJob;
    _passId = nextPass;
    notifyListeners();
  }

  List<Map<String, Object?>> takeContext() {
    final custom = _takeContext?.call();
    if (custom != null && custom.isNotEmpty) {
      return custom;
    }
    return [defaultContextRow(screen: _screen, jobId: _jobId, passId: _passId)];
  }

  List<ScreenCommentTarget> takeTargets() {
    final custom = _takeTargets?.call();
    if (custom != null) {
      return custom;
    }
    return const [];
  }

  bool get canSelectCommentTargets => _canSelectCommentTargets?.call() ?? false;

  bool get isCommentTargetSelectMode =>
      _isCommentTargetSelectMode?.call() ?? false;

  void didTapToggleCommentTargetSelect() {
    _onToggleCommentTargetSelect?.call();
    notifyListeners();
  }

  void didRemoveCommentTarget(ScreenCommentTarget target) {
    _onRemoveCommentTarget?.call(target);
    notifyListeners();
  }

  void didChangeCommentTargets() {
    notifyListeners();
  }

  void didBeginRecording() {
    _onRecordingStarted?.call();
  }

  Future<void> placeRecording({
    required String assetId,
    required bool isVideo,
  }) async {
    if (!_placesOnTimeline) {
      return;
    }
    final placed = _onRecordingPlaced;
    if (placed == null) {
      return;
    }
    await placed(assetId: assetId, isVideo: isVideo);
  }

  Future<void> refreshAfterUpload() async {
    await _onUploaded?.call();
    _listReloadToken += 1;
    notifyListeners();
  }

  Future<void> didUploadCompleted() async {
    await _onUploadCompleted?.call();
  }

  void didReloadCommentList() {
    _listReloadToken += 1;
    notifyListeners();
    _onCommentListReloaded?.call();
  }

  void didTapRecord({AppCoordinator? coordinator}) {
    if (_isRecordingOpen) {
      return;
    }
    if (coordinator != null) {
      didSyncFromCoordinator(coordinator);
    }
    _isRecordingOpen = true;
    _isMinimized = false;
    _offsetX = _START_X;
    _offsetY = _START_Y;
    notifyListeners();
  }

  void didCloseRecording() {
    if (!_isRecordingOpen) {
      return;
    }
    _isRecordingOpen = false;
    _isMinimized = false;
    notifyListeners();
  }

  void didToggleMinimized() {
    _isMinimized = !_isMinimized;
    notifyListeners();
  }

  void didMove(double dx, double dy) {
    _offsetX = (_offsetX + dx).clamp(0, 1200);
    _offsetY = (_offsetY + dy).clamp(0, 800);
    notifyListeners();
  }

  void didResizeRecording(double dx, double dy) {
    _recordingWidth = (_recordingWidth + dx).clamp(
      RECORDING_MIN_WIDTH,
      RECORDING_MAX_WIDTH,
    );
    _recordingPreviewHeight = (_recordingPreviewHeight + dy).clamp(
      RECORDING_MIN_PREVIEW_HEIGHT,
      RECORDING_MAX_PREVIEW_HEIGHT,
    );
    notifyListeners();
  }

  Future<bool> openCommentOverlay({AppCoordinator? coordinator}) {
    final prev = _commentCompleter;
    if (prev != null && !prev.isCompleted) {
      if (_isCommentOpen && _activeCommentId.isEmpty) {
        _isCommentMinimized = false;
        notifyListeners();
        return prev.future;
      }
      prev.complete(false);
    }
    if (coordinator != null) {
      didSyncFromCoordinator(coordinator);
    }
    final completer = Completer<bool>();
    _commentCompleter = completer;
    _activeCommentId = '';
    _commentDraftBody = '';
    _hasSavedActiveComment = false;
    _isCommentOpen = true;
    _isCommentMinimized = false;
    _commentSessionToken += 1;
    notifyListeners();
    return completer.future;
  }

  void openCommentForRecording({required String commentId}) {
    final prev = _commentCompleter;
    if (prev != null && !prev.isCompleted) {
      prev.complete(false);
    }
    _commentCompleter = null;
    _activeCommentId = commentId;
    _commentDraftBody = '';
    _hasSavedActiveComment = false;
    _isCommentOpen = true;
    _isCommentMinimized = false;
    _commentOffsetX = (_offsetX + _recordingWidth + 16).clamp(0, 1200);
    _commentOffsetY = _offsetY.clamp(0, 800);
    _commentSessionToken += 1;
    notifyListeners();
  }

  void closeCommentOverlay({bool didSave = false}) {
    if (!_isCommentOpen && _commentCompleter == null) {
      return;
    }
    final wasCompose = _activeCommentId.isEmpty;
    _isCommentOpen = false;
    _isCommentMinimized = false;
    _activeCommentId = '';
    _commentDraftBody = '';
    _hasSavedActiveComment = false;
    final completer = _commentCompleter;
    _commentCompleter = null;
    if (completer != null && !completer.isCompleted) {
      completer.complete(didSave);
    }
    if (wasCompose) {
      _onCommentComposeClosed?.call();
    }
    // dispose/unmount(lockState) 중 동기 notify는 tree locked assertion을 낸다.
    _notifyAfterBuild();
  }

  void closeCommentForRecording(String commentId) {
    if (commentId.isEmpty || _activeCommentId != commentId) {
      return;
    }
    closeCommentOverlay(didSave: _hasSavedActiveComment);
  }

  bool hasCommentContentFor(String commentId) {
    if (commentId.isEmpty || _activeCommentId != commentId) {
      return false;
    }
    return _hasSavedActiveComment || _commentDraftBody.trim().isNotEmpty;
  }

  String unsavedCommentDraftFor(String commentId) {
    if (commentId.isEmpty || _activeCommentId != commentId) {
      return '';
    }
    return _commentDraftBody.trim();
  }

  void didChangeCommentDraft(String text) {
    _commentDraftBody = text;
  }

  void markActiveCommentSaved({bool close = false}) {
    _hasSavedActiveComment = true;
    if (close) {
      closeCommentOverlay(didSave: true);
      return;
    }
    notifyListeners();
  }

  void didToggleCommentMinimized() {
    _isCommentMinimized = !_isCommentMinimized;
    notifyListeners();
  }

  void didMoveComment(double dx, double dy) {
    _commentOffsetX = (_commentOffsetX + dx).clamp(0, 1200);
    _commentOffsetY = (_commentOffsetY + dy).clamp(0, 800);
    notifyListeners();
  }

  void didResizeComment(double dx, double dy) {
    _commentWidth = (_commentWidth + dx).clamp(
      COMMENT_MIN_WIDTH,
      COMMENT_MAX_WIDTH,
    );
    _commentHeight = (_commentHeight + dy).clamp(
      COMMENT_MIN_HEIGHT,
      COMMENT_MAX_HEIGHT,
    );
    notifyListeners();
  }
}

Map<String, Object?> defaultContextRow({
  required String screen,
  String jobId = '',
  String passId = '',
  int tMs = 0,
}) {
  final row = <String, Object?>{'t_ms': tMs, 'screen': screen};
  final job = int.tryParse(jobId);
  if (job != null && job != 0) {
    row['job_id'] = job;
  }
  final pass = int.tryParse(passId);
  if (pass != null && pass != 0) {
    row['pass_id'] = pass;
  }
  return row;
}

String commentScreenFor(AppCoordinator coordinator) {
  switch (coordinator.selectedPaneIndex) {
    case AppCoordinator.PASS_PROFILE_PANE_INDEX:
      return 'pass';
    case AppCoordinator.QUALITY_ISSUE_PANE_INDEX:
      return 'quality';
    case AppCoordinator.PROJECT_LOOKUP_PANE_INDEX:
      return 'project';
    case AppCoordinator.WORKER_LOOKUP_PANE_INDEX:
      return 'worker';
    case AppCoordinator.EQUIPMENT_LOOKUP_PANE_INDEX:
      return 'equipment';
    case AppCoordinator.ASSET_LOOKUP_PANE_INDEX:
      return 'asset';
    case AppCoordinator.COMMENTS_PANE_INDEX:
      return 'comments';
    case AppCoordinator.WORK_HISTORY_PANE_INDEX:
      switch (coordinator.workHistoryStack) {
        case WorkHistoryStack.videoMultimodal:
          return 'multimodal';
        case WorkHistoryStack.passProfile:
          return 'pass';
        case WorkHistoryStack.qualityIssue:
          return 'quality';
        case WorkHistoryStack.detail:
        case WorkHistoryStack.list:
          return 'job';
      }
    case AppCoordinator.COLLECTION_PANE_INDEX:
    default:
      return 'collection';
  }
}

String _jobIdFor(AppCoordinator coordinator) {
  switch (coordinator.selectedPaneIndex) {
    case AppCoordinator.PASS_PROFILE_PANE_INDEX:
      return coordinator.panePassJobId;
    case AppCoordinator.QUALITY_ISSUE_PANE_INDEX:
      return coordinator.paneQualityJobId;
    case AppCoordinator.WORK_HISTORY_PANE_INDEX:
      switch (coordinator.workHistoryStack) {
        case WorkHistoryStack.list:
          return '';
        case WorkHistoryStack.detail:
        case WorkHistoryStack.videoMultimodal:
        case WorkHistoryStack.passProfile:
        case WorkHistoryStack.qualityIssue:
          return coordinator.jobId;
      }
    default:
      return '';
  }
}

String _passIdFor(AppCoordinator coordinator) {
  switch (coordinator.selectedPaneIndex) {
    case AppCoordinator.PASS_PROFILE_PANE_INDEX:
      return coordinator.panePassPassId;
    case AppCoordinator.QUALITY_ISSUE_PANE_INDEX:
      return coordinator.paneQualityPassId;
    case AppCoordinator.WORK_HISTORY_PANE_INDEX:
      switch (coordinator.workHistoryStack) {
        case WorkHistoryStack.list:
        case WorkHistoryStack.detail:
          return '';
        case WorkHistoryStack.videoMultimodal:
        case WorkHistoryStack.passProfile:
        case WorkHistoryStack.qualityIssue:
          return coordinator.passId;
      }
    default:
      return '';
  }
}
