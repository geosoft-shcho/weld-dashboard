import 'package:fluent_ui/fluent_ui.dart';

import '../../domain/entities/latest_pass_profile_target.dart';
import '../../domain/entities/latest_quality_issue_target.dart';
import 'app_navigation_port.dart';
import 'app_route_state.dart';

enum WorkHistoryStack {
  list,
  detail,
  videoMultimodal,
  passProfile,
  qualityIssue,
}

enum _RouteWriteMode { go, push, replace, pop, none }

class AppCoordinator extends ChangeNotifier {
  /// shell_screen 메뉴 순서. 묶음 이름과 구분선은 번호에 넣지 않는다.
  static const int COLLECTION_PANE_INDEX = 0;
  static const int PASS_PROFILE_PANE_INDEX = 1;
  static const int QUALITY_ISSUE_PANE_INDEX = 2;
  static const int PROJECT_LOOKUP_PANE_INDEX = 3;
  static const int WORKER_LOOKUP_PANE_INDEX = 4;
  static const int WORK_HISTORY_PANE_INDEX = 5;
  static const int EQUIPMENT_LOOKUP_PANE_INDEX = 6;
  static const int ASSET_LOOKUP_PANE_INDEX = 7;
  static const int COMMENTS_PANE_INDEX = 8;
  static const int LABELS_PANE_INDEX = 9;
  static const int ACCOUNTS_PANE_INDEX = 10;
  static const int ROLES_PANE_INDEX = 11;
  static const int SERVICE_TOKENS_PANE_INDEX = 12;

  AppNavigationPort? _navigation;
  bool _isApplyingRoute = false;
  bool Function()? _canAccessVideoMultimodal;
  bool Function()? _canAccessAccountManage;

  int _selectedPaneIndex = 0;
  WorkHistoryStack _workHistoryStack = WorkHistoryStack.list;
  final List<WorkHistoryStack> _stackHistory = [];
  String _historyCommonKey = '';
  String _jobId = '';
  String _passId = '';
  String _linkId = '';
  String _pendingHistoryEquipmentId = '';
  String _pendingHistoryWorkerId = '';
  String _pendingHistoryProjectNo = '';
  String _pendingHistoryUnitNo = '';
  String _pendingHistoryItemCode = '';
  String _lookupDetailId = '';

  LatestPassProfileTarget? _latestPassProfile;
  LatestQualityIssueTarget? _latestQualityIssue;

  String _panePassCommonKey = '';
  String _panePassJobId = '';
  String _panePassPassId = '';
  String _paneQualityCommonKey = '';
  String _paneQualityJobId = '';
  String _paneQualityPassId = '';
  String _paneQualityLinkId = '';
  DateTime _lastDataUpdatedAt = DateTime.now();
  DateTime _dashboardSelectedDate = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
  );

  int get selectedPaneIndex => _selectedPaneIndex;
  WorkHistoryStack get workHistoryStack => _workHistoryStack;
  String get historyCommonKey => _historyCommonKey;
  String get jobId => _jobId;
  String get passId => _passId;
  String get linkId => _linkId;
  String get pendingHistoryEquipmentId => _pendingHistoryEquipmentId;
  String get pendingHistoryWorkerId => _pendingHistoryWorkerId;
  String get pendingHistoryProjectNo => _pendingHistoryProjectNo;
  String get pendingHistoryUnitNo => _pendingHistoryUnitNo;
  String get pendingHistoryItemCode => _pendingHistoryItemCode;
  String get lookupDetailId => _lookupDetailId;
  bool get canPopWorkHistoryStack => _stackHistory.isNotEmpty;
  WorkHistoryStack? get previousWorkHistoryStack =>
      _stackHistory.isEmpty ? null : _stackHistory.last;

  LatestPassProfileTarget? get latestPassProfile => _latestPassProfile;
  LatestQualityIssueTarget? get latestQualityIssue => _latestQualityIssue;
  bool get canOpenLatestPassProfile => _latestPassProfile != null;
  bool get canOpenLatestQualityIssue => _latestQualityIssue != null;

  String get panePassCommonKey => _panePassCommonKey;
  String get panePassJobId => _panePassJobId;
  String get panePassPassId => _panePassPassId;
  String get paneQualityCommonKey => _paneQualityCommonKey;
  String get paneQualityJobId => _paneQualityJobId;
  String get paneQualityPassId => _paneQualityPassId;
  String get paneQualityLinkId => _paneQualityLinkId;
  DateTime get lastDataUpdatedAt => _lastDataUpdatedAt;
  /// 대시보드 커맨드바에서 고른 일자. 최신 패스·품질 조회에 쓴다.
  DateTime get dashboardSelectedDate => _dashboardSelectedDate;
  /// 권한 콜백 미연결 시 기본 거부 (제한 계정 권한이 풀리지 않게).
  bool get canAccessVideoMultimodal =>
      _canAccessVideoMultimodal?.call() ?? false;
  bool get canAccessAccountManage =>
      _canAccessAccountManage?.call() ?? false;

  void attachAuthPermission({
    required bool Function() canAccessVideoMultimodal,
    required bool Function() canAccessAccountManage,
  }) {
    _canAccessVideoMultimodal = canAccessVideoMultimodal;
    _canAccessAccountManage = canAccessAccountManage;
  }

  /// 제한 계정 등 권한 없을 때 멀티모달 스택에 남아 있으면 상세로 되돌린다.
  void didDenyVideoMultimodalIfNeeded() {
    if (canAccessVideoMultimodal) {
      return;
    }
    if (_workHistoryStack != WorkHistoryStack.videoMultimodal) {
      return;
    }
    _popWorkHistoryStack();
    notifyListeners();
    _publishLocation(_RouteWriteMode.replace);
  }

  /// account.manage 없으면 계정 관리 pane에서 수집으로 되돌린다.
  void didDenyAccountManageIfNeeded() {
    if (canAccessAccountManage) {
      return;
    }
    if (_selectedPaneIndex != ACCOUNTS_PANE_INDEX &&
        _selectedPaneIndex != ROLES_PANE_INDEX &&
        _selectedPaneIndex != SERVICE_TOKENS_PANE_INDEX) {
      return;
    }
    _selectedPaneIndex = COLLECTION_PANE_INDEX;
    _lookupDetailId = '';
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.replace);
  }

  /// 로그인·로그아웃 후 버튼 활성 상태 등을 다시 그리게 한다.
  void didAuthSessionChange() {
    didDenyVideoMultimodalIfNeeded();
    didDenyAccountManageIfNeeded();
    notifyListeners();
  }

  /// 브라우저 탭에 붙는 현재 화면 이름.
  String get pageTitle {
    switch (_selectedPaneIndex) {
      case PASS_PROFILE_PANE_INDEX:
        return '패스별 파라미터 프로파일';
      case QUALITY_ISSUE_PANE_INDEX:
        return '품질 이슈 연계';
      case WORK_HISTORY_PANE_INDEX:
        return _workHistoryPageTitle;
      case PROJECT_LOOKUP_PANE_INDEX:
        return _lookupDetailId.isEmpty ? '공사 관리' : '공사 상세';
      case WORKER_LOOKUP_PANE_INDEX:
        return _lookupDetailId.isEmpty ? '작업자 관리' : '작업자 상세';
      case EQUIPMENT_LOOKUP_PANE_INDEX:
        return _lookupDetailId.isEmpty ? '장비 관리' : '장비 상세';
      case ASSET_LOOKUP_PANE_INDEX:
        return _lookupDetailId.isEmpty ? '파일 관리' : '파일 상세';
      case COMMENTS_PANE_INDEX:
        return _lookupDetailId.isEmpty ? '코멘트 관리' : '코멘트 상세';
      case LABELS_PANE_INDEX:
        return '라벨 관리';
      case ACCOUNTS_PANE_INDEX:
        return '계정 관리';
      case ROLES_PANE_INDEX:
        return '권한 관리';
      case SERVICE_TOKENS_PANE_INDEX:
        return '서버 연동 토큰';
      case COLLECTION_PANE_INDEX:
      default:
        return '대시보드';
    }
  }

  String get _workHistoryPageTitle {
    switch (_workHistoryStack) {
      case WorkHistoryStack.list:
        return '작업 관리';
      case WorkHistoryStack.detail:
        if (_jobId.isEmpty) {
          return '작업 상세';
        }
        return '작업 상세 $_jobId';
      case WorkHistoryStack.videoMultimodal:
        return '비디오 멀티모달';
      case WorkHistoryStack.passProfile:
        return '패스별 파라미터 프로파일';
      case WorkHistoryStack.qualityIssue:
        return '품질 이슈 연계';
    }
  }

  /// 수집 모니터링 등 화면 데이터 재조회가 끝난 시각을 타이틀바에 반영한다.
  void didRefreshDashboardData([DateTime? updatedAt]) {
    _lastDataUpdatedAt = updatedAt ?? DateTime.now();
    notifyListeners();
  }

  bool get isPassProfilePaneSelected =>
      _selectedPaneIndex == PASS_PROFILE_PANE_INDEX;
  bool get isQualityIssuePaneSelected =>
      _selectedPaneIndex == QUALITY_ISSUE_PANE_INDEX;

  void attachNavigation(AppNavigationPort navigation) {
    _navigation = navigation;
  }

  /// Called by the router on browser back/forward and every location match.
  void didApplyRoute(AppRouteState state) {
    if (_matchesRouteState(state)) {
      return;
    }
    _isApplyingRoute = true;
    _applyRouteState(state);
    _isApplyingRoute = false;
    notifyListeners();
  }

  void didSelectDashboardDate(DateTime date) {
    final day = _dateOnly(date);
    if (_isSameDay(_dashboardSelectedDate, day)) {
      return;
    }
    _dashboardSelectedDate = day;
    notifyListeners();
  }

  void didApplyLatestPaneCandidates({
    LatestPassProfileTarget? passProfile,
    LatestQualityIssueTarget? qualityIssue,
    bool forceApplyKeys = false,
  }) {
    _latestPassProfile = passProfile;
    _latestQualityIssue = qualityIssue;
    if (passProfile != null &&
        (_panePassCommonKey.isEmpty || forceApplyKeys)) {
      _applyLatestPassProfileKeys();
    }
    if (qualityIssue != null &&
        (_paneQualityCommonKey.isEmpty || forceApplyKeys)) {
      _applyLatestQualityIssueKeys();
    }
    if (passProfile == null) {
      _clearPanePassKeys();
    }
    if (qualityIssue == null) {
      _clearPaneQualityKeys();
    }
    var didChangePane = false;
    if (_selectedPaneIndex == PASS_PROFILE_PANE_INDEX && passProfile == null) {
      _selectedPaneIndex = COLLECTION_PANE_INDEX;
      didChangePane = true;
    }
    if (_selectedPaneIndex == QUALITY_ISSUE_PANE_INDEX &&
        qualityIssue == null) {
      _selectedPaneIndex = COLLECTION_PANE_INDEX;
      didChangePane = true;
    }
    notifyListeners();
    if (didChangePane) {
      _publishLocation(_RouteWriteMode.go);
    }
  }

  void didSelectPane(int index) {
    if (index == PASS_PROFILE_PANE_INDEX && !canOpenLatestPassProfile) {
      return;
    }
    if (index == QUALITY_ISSUE_PANE_INDEX && !canOpenLatestQualityIssue) {
      return;
    }
    if (index == _selectedPaneIndex) {
      if (_selectedPaneIndex == WORK_HISTORY_PANE_INDEX &&
          _workHistoryStack != WorkHistoryStack.list) {
        _resetWorkHistoryToList();
        notifyListeners();
        _publishLocation(_RouteWriteMode.go);
      } else if (_isLookupPaneIndex(_selectedPaneIndex) &&
          _lookupDetailId.isNotEmpty) {
        _lookupDetailId = '';
        notifyListeners();
        _publishLocation(_RouteWriteMode.go);
      }
      return;
    }
    _selectedPaneIndex = index;
    _lookupDetailId = '';
    if (index != WORK_HISTORY_PANE_INDEX) {
      _resetWorkHistoryToList();
    }
    if (index == PASS_PROFILE_PANE_INDEX) {
      _applyLatestPassProfileKeys();
    }
    if (index == QUALITY_ISSUE_PANE_INDEX) {
      _applyLatestQualityIssueKeys();
    }
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  bool _isLookupPaneIndex(int index) {
    return index == PROJECT_LOOKUP_PANE_INDEX ||
        index == WORKER_LOOKUP_PANE_INDEX ||
        index == EQUIPMENT_LOOKUP_PANE_INDEX ||
        index == ASSET_LOOKUP_PANE_INDEX ||
        index == COMMENTS_PANE_INDEX;
  }

  void didTapOpenProjectDetail(String projectId) {
    if (projectId.isEmpty) {
      return;
    }
    _selectedPaneIndex = PROJECT_LOOKUP_PANE_INDEX;
    _resetWorkHistoryToList();
    _lookupDetailId = projectId;
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenWorkerDetail(String workerId) {
    if (workerId.isEmpty) {
      return;
    }
    _selectedPaneIndex = WORKER_LOOKUP_PANE_INDEX;
    _resetWorkHistoryToList();
    _lookupDetailId = workerId;
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenEquipmentDetail(String equipmentId) {
    if (equipmentId.isEmpty) {
      return;
    }
    _selectedPaneIndex = EQUIPMENT_LOOKUP_PANE_INDEX;
    _resetWorkHistoryToList();
    _lookupDetailId = equipmentId;
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenAssetDetail(String assetId) {
    if (assetId.isEmpty) {
      return;
    }
    _selectedPaneIndex = ASSET_LOOKUP_PANE_INDEX;
    _resetWorkHistoryToList();
    _lookupDetailId = assetId;
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenCommentDetail(String commentId) {
    if (commentId.isEmpty) {
      return;
    }
    _selectedPaneIndex = COMMENTS_PANE_INDEX;
    _resetWorkHistoryToList();
    _lookupDetailId = commentId;
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapBackFromLookupDetail() {
    if (_lookupDetailId.isEmpty) {
      return;
    }
    _lookupDetailId = '';
    notifyListeners();
    _publishLocation(_RouteWriteMode.pop);
  }

  void didTapOpenWorkHistory({
    required String equipmentId,
    String workerId = '',
    String projectNo = '',
    String unitNo = '',
    String itemCode = '',
  }) {
    _pendingHistoryEquipmentId = equipmentId;
    _pendingHistoryWorkerId = workerId;
    _pendingHistoryProjectNo = projectNo;
    _pendingHistoryUnitNo = unitNo;
    _pendingHistoryItemCode = itemCode;
    _resetWorkHistoryToList();
    if (_selectedPaneIndex == WORK_HISTORY_PANE_INDEX) {
      notifyListeners();
      _publishLocation(_RouteWriteMode.go);
      return;
    }
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void didConsumePendingHistoryFilter() {
    if (_pendingHistoryEquipmentId.isEmpty &&
        _pendingHistoryWorkerId.isEmpty &&
        _pendingHistoryProjectNo.isEmpty) {
      return;
    }
    _pendingHistoryEquipmentId = '';
    _pendingHistoryWorkerId = '';
    _pendingHistoryProjectNo = '';
    _pendingHistoryUnitNo = '';
    _pendingHistoryItemCode = '';
    notifyListeners();
  }

  void didTapBackToWorkHistory(BuildContext context) {
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void didTapBackFromPassProfile(BuildContext context) {
    if (isPassProfilePaneSelected) {
      didTapBackToWorkHistory(context);
      return;
    }
    _popOrGoToPrevious();
  }

  void didTapBackFromQualityIssue(BuildContext context) {
    if (isQualityIssuePaneSelected) {
      didTapBackToWorkHistory(context);
      return;
    }
    _popOrGoToPrevious();
  }

  void didTapLeaveWorkDetailToPassProfile(
    BuildContext context, {
    required String commonKey,
    required String jobId,
  }) {
    didTapOpenPassProfile(commonKey: commonKey, jobId: jobId);
  }

  void didTapLeaveWorkDetailToQualityIssue(
    BuildContext context, {
    required String commonKey,
    required String jobId,
  }) {
    didTapOpenQualityIssue(commonKey: commonKey, jobId: jobId, viaDetail: true);
  }

  String _multimodalCommentId = '';
  String _multimodalFocusClipId = '';

  String get multimodalCommentId => _multimodalCommentId;
  String get multimodalFocusClipId => _multimodalFocusClipId;

  void didTapOpenVideoMultimodal(
    BuildContext context, {
    String jobId = '',
    String commentId = '',
    String focusClipId = '',
  }) {
    if (jobId.isNotEmpty) {
      _jobId = jobId;
    }
    if (_jobId.isEmpty || !canAccessVideoMultimodal) {
      return;
    }
    _multimodalCommentId = commentId;
    _multimodalFocusClipId = focusClipId;
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    if (_workHistoryStack == WorkHistoryStack.videoMultimodal) {
      notifyListeners();
      _publishLocation(_RouteWriteMode.replace);
      return;
    }
    _pushWorkHistoryStack(WorkHistoryStack.videoMultimodal);
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapBackFromVideoMultimodal(BuildContext context) {
    _popOrGoToPrevious();
  }

  void didTapOpenWorkDetail(
    BuildContext context, {
    required String jobId,
    String passId = '',
  }) {
    _jobId = jobId;
    if (passId.isNotEmpty) {
      _passId = passId;
    }
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    _pushWorkHistoryStack(WorkHistoryStack.detail);
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenPassProfile({
    required String commonKey,
    String jobId = '',
    String? passId,
    String? linkId,
  }) {
    if (commonKey.isEmpty) {
      return;
    }
    _historyCommonKey = commonKey;
    if (jobId.isNotEmpty) {
      _jobId = jobId;
    }
    _passId = passId ?? '';
    _linkId = linkId ?? '';
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    if (_workHistoryStack == WorkHistoryStack.passProfile) {
      notifyListeners();
      _publishLocation(_RouteWriteMode.replace);
      return;
    }
    if (_workHistoryStack == WorkHistoryStack.qualityIssue &&
        previousWorkHistoryStack == WorkHistoryStack.passProfile) {
      _popWorkHistoryStack();
      notifyListeners();
      _publishLocation(_RouteWriteMode.replace);
      return;
    }
    _pushWorkHistoryStack(WorkHistoryStack.passProfile);
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenQualityIssue({
    required String commonKey,
    String jobId = '',
    String? passId,
    String? linkId,
    bool viaDetail = false,
  }) {
    if (commonKey.isEmpty) {
      return;
    }
    _historyCommonKey = commonKey;
    if (jobId.isNotEmpty) {
      _jobId = jobId;
    }
    _passId = passId ?? '';
    _linkId = linkId ?? '';
    _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
    if (_workHistoryStack == WorkHistoryStack.qualityIssue) {
      notifyListeners();
      _publishLocation(_RouteWriteMode.replace);
      return;
    }
    _pushWorkHistoryStack(WorkHistoryStack.qualityIssue);
    notifyListeners();
    _publishLocation(_RouteWriteMode.push, qualityViaDetail: viaDetail);
  }

  void didTapOpenLatestPassProfile() {
    if (!canOpenLatestPassProfile) {
      return;
    }
    _applyLatestPassProfileKeys();
    _selectedPaneIndex = PASS_PROFILE_PANE_INDEX;
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void didTapOpenLatestQualityIssue() {
    if (!canOpenLatestQualityIssue) {
      return;
    }
    _applyLatestQualityIssueKeys();
    _selectedPaneIndex = QUALITY_ISSUE_PANE_INDEX;
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void didTapOpenQualityIssueFromPane({
    required String commonKey,
    String jobId = '',
    String? passId,
    String? linkId,
  }) {
    if (commonKey.isEmpty) {
      return;
    }
    _paneQualityCommonKey = commonKey;
    if (jobId.isNotEmpty) {
      _paneQualityJobId = jobId;
    }
    _paneQualityPassId = passId ?? '';
    _paneQualityLinkId = linkId ?? '';
    _selectedPaneIndex = QUALITY_ISSUE_PANE_INDEX;
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.push);
  }

  void didTapOpenPassProfileFromPane({
    required String commonKey,
    String jobId = '',
    String? passId,
  }) {
    if (commonKey.isEmpty) {
      return;
    }
    _panePassCommonKey = commonKey;
    if (jobId.isNotEmpty) {
      _panePassJobId = jobId;
    }
    _panePassPassId = passId ?? '';
    _selectedPaneIndex = PASS_PROFILE_PANE_INDEX;
    _resetWorkHistoryToList();
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void _popOrGoToPrevious() {
    final navigation = _navigation;
    if (navigation != null && navigation.canPop) {
      _publishLocation(_RouteWriteMode.pop);
      return;
    }
    _popWorkHistoryStack();
    notifyListeners();
    _publishLocation(_RouteWriteMode.go);
  }

  void _applyLatestPassProfileKeys() {
    final target = _latestPassProfile;
    if (target == null) {
      _clearPanePassKeys();
      return;
    }
    _panePassCommonKey = target.commonKey;
    _panePassJobId = target.jobId;
    _panePassPassId = target.passId;
  }

  void _applyLatestQualityIssueKeys() {
    final target = _latestQualityIssue;
    if (target == null) {
      _clearPaneQualityKeys();
      return;
    }
    _paneQualityCommonKey = target.commonKey;
    _paneQualityJobId = target.jobId;
    _paneQualityPassId = target.passId;
    _paneQualityLinkId = target.linkId;
  }

  void _clearPanePassKeys() {
    _panePassCommonKey = '';
    _panePassJobId = '';
    _panePassPassId = '';
  }

  void _clearPaneQualityKeys() {
    _paneQualityCommonKey = '';
    _paneQualityJobId = '';
    _paneQualityPassId = '';
    _paneQualityLinkId = '';
  }

  void _pushWorkHistoryStack(WorkHistoryStack next) {
    if (_workHistoryStack == next) {
      return;
    }
    _stackHistory.add(_workHistoryStack);
    _workHistoryStack = next;
  }

  void _popWorkHistoryStack() {
    if (_stackHistory.isEmpty) {
      _resetWorkHistoryToList();
      return;
    }
    _workHistoryStack = _stackHistory.removeLast();
    if (_workHistoryStack == WorkHistoryStack.list) {
      _clearDrilldownKeys();
    }
  }

  void _resetWorkHistoryToList() {
    _workHistoryStack = WorkHistoryStack.list;
    _stackHistory.clear();
    _clearDrilldownKeys();
  }

  void _clearDrilldownKeys() {
    _historyCommonKey = '';
    _jobId = '';
    _passId = '';
    _linkId = '';
  }

  AppRouteState _currentRouteState({bool qualityViaDetail = false}) {
    switch (_selectedPaneIndex) {
      case PASS_PROFILE_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.pass,
          commonKey: _panePassCommonKey,
          jobId: _panePassJobId,
          passId: _panePassPassId,
        );
      case QUALITY_ISSUE_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.quality,
          commonKey: _paneQualityCommonKey,
          jobId: _paneQualityJobId,
          passId: _paneQualityPassId,
          linkId: _paneQualityLinkId,
        );
      case WORK_HISTORY_PANE_INDEX:
        final viaDetail =
            qualityViaDetail ||
            (_workHistoryStack == WorkHistoryStack.qualityIssue &&
                previousWorkHistoryStack == WorkHistoryStack.detail);
        return AppRouteState(
          pane: AppPane.history,
          stack: _workHistoryStack,
          jobId: _jobId,
          commonKey: _historyCommonKey,
          passId: _passId,
          linkId: _linkId,
          qualityViaDetail: viaDetail,
        );
      case PROJECT_LOOKUP_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.projects,
          lookupDetailId: _lookupDetailId,
        );
      case WORKER_LOOKUP_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.workers,
          lookupDetailId: _lookupDetailId,
        );
      case EQUIPMENT_LOOKUP_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.equipment,
          lookupDetailId: _lookupDetailId,
        );
      case ASSET_LOOKUP_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.assets,
          lookupDetailId: _lookupDetailId,
        );
      case COMMENTS_PANE_INDEX:
        return AppRouteState(
          pane: AppPane.comments,
          lookupDetailId: _lookupDetailId,
        );
      case LABELS_PANE_INDEX:
        return const AppRouteState(pane: AppPane.labels);
      case ACCOUNTS_PANE_INDEX:
        return const AppRouteState(pane: AppPane.accounts);
      case ROLES_PANE_INDEX:
        return const AppRouteState(pane: AppPane.roles);
      case SERVICE_TOKENS_PANE_INDEX:
        return const AppRouteState(pane: AppPane.serviceTokens);
      case COLLECTION_PANE_INDEX:
      default:
        return const AppRouteState(pane: AppPane.collection);
    }
  }

  bool _matchesRouteState(AppRouteState state) {
    switch (state.pane) {
      case AppPane.collection:
        return _selectedPaneIndex == COLLECTION_PANE_INDEX &&
            _workHistoryStack == WorkHistoryStack.list;
      case AppPane.pass:
        if (_selectedPaneIndex != PASS_PROFILE_PANE_INDEX) {
          return false;
        }
        if (state.commonKey.isEmpty) {
          return true;
        }
        return state.commonKey == _panePassCommonKey &&
            state.jobId == _panePassJobId &&
            state.passId == _panePassPassId;
      case AppPane.quality:
        if (_selectedPaneIndex != QUALITY_ISSUE_PANE_INDEX) {
          return false;
        }
        if (state.commonKey.isEmpty) {
          return true;
        }
        return state.commonKey == _paneQualityCommonKey &&
            state.jobId == _paneQualityJobId &&
            state.passId == _paneQualityPassId &&
            state.linkId == _paneQualityLinkId;
      case AppPane.history:
        if (_selectedPaneIndex != WORK_HISTORY_PANE_INDEX) {
          return false;
        }
        if (state.stack != _workHistoryStack) {
          return false;
        }
        switch (state.stack) {
          case WorkHistoryStack.list:
            return true;
          case WorkHistoryStack.detail:
          case WorkHistoryStack.videoMultimodal:
            return state.jobId == _jobId;
          case WorkHistoryStack.passProfile:
            return state.commonKey == _historyCommonKey &&
                state.jobId == _jobId &&
                state.passId == _passId;
          case WorkHistoryStack.qualityIssue:
            final viaDetail =
                previousWorkHistoryStack == WorkHistoryStack.detail;
            return state.commonKey == _historyCommonKey &&
                state.jobId == _jobId &&
                state.passId == _passId &&
                state.linkId == _linkId &&
                state.qualityViaDetail == viaDetail;
        }
      case AppPane.projects:
        return _selectedPaneIndex == PROJECT_LOOKUP_PANE_INDEX &&
            state.lookupDetailId == _lookupDetailId;
      case AppPane.workers:
        return _selectedPaneIndex == WORKER_LOOKUP_PANE_INDEX &&
            state.lookupDetailId == _lookupDetailId;
      case AppPane.equipment:
        return _selectedPaneIndex == EQUIPMENT_LOOKUP_PANE_INDEX &&
            state.lookupDetailId == _lookupDetailId;
      case AppPane.assets:
        return _selectedPaneIndex == ASSET_LOOKUP_PANE_INDEX &&
            state.lookupDetailId == _lookupDetailId;
      case AppPane.comments:
        return _selectedPaneIndex == COMMENTS_PANE_INDEX &&
            state.lookupDetailId == _lookupDetailId;
      case AppPane.labels:
        return _selectedPaneIndex == LABELS_PANE_INDEX;
      case AppPane.accounts:
        return _selectedPaneIndex == ACCOUNTS_PANE_INDEX;
      case AppPane.roles:
        return _selectedPaneIndex == ROLES_PANE_INDEX;
      case AppPane.serviceTokens:
        return _selectedPaneIndex == SERVICE_TOKENS_PANE_INDEX;
    }
  }

  void _applyRouteState(AppRouteState state) {
    switch (state.pane) {
      case AppPane.collection:
        _selectedPaneIndex = COLLECTION_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
      case AppPane.pass:
        _selectedPaneIndex = PASS_PROFILE_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
        if (state.commonKey.isNotEmpty) {
          _panePassCommonKey = state.commonKey;
          _panePassJobId = state.jobId;
          _panePassPassId = state.passId;
        } else {
          _applyLatestPassProfileKeys();
        }
      case AppPane.quality:
        _selectedPaneIndex = QUALITY_ISSUE_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
        if (state.commonKey.isNotEmpty) {
          _paneQualityCommonKey = state.commonKey;
          _paneQualityJobId = state.jobId;
          _paneQualityPassId = state.passId;
          _paneQualityLinkId = state.linkId;
        } else {
          _applyLatestQualityIssueKeys();
        }
      case AppPane.history:
        _selectedPaneIndex = WORK_HISTORY_PANE_INDEX;
        _lookupDetailId = '';
        _jobId = state.jobId;
        _historyCommonKey = state.commonKey;
        _passId = state.passId;
        _linkId = state.linkId;
        final stack =
            state.stack == WorkHistoryStack.videoMultimodal &&
                !canAccessVideoMultimodal
            ? WorkHistoryStack.detail
            : state.stack;
        _rebuildStackHistory(
          stack,
          qualityViaDetail: state.qualityViaDetail,
        );
      case AppPane.projects:
        _selectedPaneIndex = PROJECT_LOOKUP_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = state.lookupDetailId;
      case AppPane.workers:
        _selectedPaneIndex = WORKER_LOOKUP_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = state.lookupDetailId;
      case AppPane.equipment:
        _selectedPaneIndex = EQUIPMENT_LOOKUP_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = state.lookupDetailId;
      case AppPane.assets:
        _selectedPaneIndex = ASSET_LOOKUP_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = state.lookupDetailId;
      case AppPane.comments:
        _selectedPaneIndex = COMMENTS_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = state.lookupDetailId;
      case AppPane.labels:
        _selectedPaneIndex = LABELS_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
      case AppPane.accounts:
        if (!canAccessAccountManage) {
          _selectedPaneIndex = COLLECTION_PANE_INDEX;
          _resetWorkHistoryToList();
          _lookupDetailId = '';
          break;
        }
        _selectedPaneIndex = ACCOUNTS_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
      case AppPane.roles:
        if (!canAccessAccountManage) {
          _selectedPaneIndex = COLLECTION_PANE_INDEX;
          _resetWorkHistoryToList();
          _lookupDetailId = '';
          break;
        }
        _selectedPaneIndex = ROLES_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
      case AppPane.serviceTokens:
        if (!canAccessAccountManage) {
          _selectedPaneIndex = COLLECTION_PANE_INDEX;
          _resetWorkHistoryToList();
          _lookupDetailId = '';
          break;
        }
        _selectedPaneIndex = SERVICE_TOKENS_PANE_INDEX;
        _resetWorkHistoryToList();
        _lookupDetailId = '';
    }
  }

  void _rebuildStackHistory(
    WorkHistoryStack stack, {
    required bool qualityViaDetail,
  }) {
    _stackHistory.clear();
    _workHistoryStack = stack;
    switch (stack) {
      case WorkHistoryStack.list:
        _clearDrilldownKeys();
      case WorkHistoryStack.detail:
        _stackHistory.add(WorkHistoryStack.list);
      case WorkHistoryStack.videoMultimodal:
        _stackHistory.add(WorkHistoryStack.list);
        _stackHistory.add(WorkHistoryStack.detail);
      case WorkHistoryStack.passProfile:
        _stackHistory.add(WorkHistoryStack.list);
        if (_jobId.isNotEmpty) {
          _stackHistory.add(WorkHistoryStack.detail);
        }
      case WorkHistoryStack.qualityIssue:
        _stackHistory.add(WorkHistoryStack.list);
        if (_jobId.isNotEmpty) {
          _stackHistory.add(WorkHistoryStack.detail);
        }
        if (!qualityViaDetail) {
          _stackHistory.add(WorkHistoryStack.passProfile);
        }
    }
  }

  void _publishLocation(_RouteWriteMode mode, {bool qualityViaDetail = false}) {
    if (_isApplyingRoute || mode == _RouteWriteMode.none) {
      return;
    }
    final navigation = _navigation;
    if (navigation == null) {
      return;
    }
    if (mode == _RouteWriteMode.pop) {
      if (navigation.canPop) {
        navigation.pop();
      }
      return;
    }
    final location = _currentRouteState(
      qualityViaDetail: qualityViaDetail,
    ).toLocation();
    if (_normalizeLocation(navigation.currentLocation) ==
        _normalizeLocation(location)) {
      return;
    }
    switch (mode) {
      case _RouteWriteMode.go:
        navigation.go(location);
      case _RouteWriteMode.push:
        navigation.push(location);
      case _RouteWriteMode.replace:
        navigation.replace(location);
      case _RouteWriteMode.pop:
      case _RouteWriteMode.none:
        break;
    }
  }

  String _normalizeLocation(String location) {
    if (location.isEmpty) {
      return '/';
    }
    final uri = Uri.parse(location);
    final path = uri.path.isEmpty ? '/' : uri.path;
    if (!uri.hasQuery) {
      return path;
    }
    final sorted = Map<String, String>.from(uri.queryParameters);
    final keys = sorted.keys.toList()..sort();
    final query = keys.map((key) => '$key=${sorted[key]}').join('&');
    return '$path?$query';
  }

  static DateTime _dateOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }

  static bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
