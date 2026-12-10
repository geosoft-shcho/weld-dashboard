import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../domain/entities/screen_comment.dart';
import '../../navigation/app_coordinator.dart';

/// 공통 머리 녹화·(2차)글이 쓰는 현재 화면 스냅샷.
class ScreenCommentSession extends ChangeNotifier {
  static const double _START_X = 24;
  static const double _START_Y = 24;

  Object? _owner;
  String _screen = 'collection';
  String _jobId = '';
  String _passId = '';
  bool _placesOnTimeline = false;
  bool _capturesScreenComment = true;
  List<Map<String, Object?>> Function()? _takeContext;
  List<ScreenCommentTarget> Function()? _takeTargets;
  void Function()? _onRecordingStarted;
  Future<void> Function({required String assetId, required bool isVideo})?
  _onRecordingPlaced;
  Future<void> Function()? _onUploaded;
  Future<void> Function()? _onUploadCompleted;

  bool _isRecordingOpen = false;
  bool _isMinimized = false;
  double _offsetX = _START_X;
  double _offsetY = _START_Y;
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
    void Function()? onRecordingStarted,
    Future<void> Function({required String assetId, required bool isVideo})?
    onRecordingPlaced,
    Future<void> Function()? onUploaded,
    Future<void> Function()? onUploadCompleted,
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
    _onRecordingStarted = onRecordingStarted;
    _onRecordingPlaced = onRecordingPlaced;
    _onUploaded = onUploaded;
    _onUploadCompleted = onUploadCompleted;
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
    _onRecordingStarted = null;
    _onRecordingPlaced = null;
    _onUploaded = null;
    _onUploadCompleted = null;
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
