import 'package:flutter/foundation.dart';

import '../../../domain/entities/catalog_snapshot.dart';
import '../../../domain/entities/latest_pass_profile_target.dart';
import '../../../domain/entities/latest_quality_issue_target.dart';
import '../../../domain/entities/work_history_query.dart';
import '../../../domain/use_cases/list_work_history_page_use_case.dart';
import '../../../domain/use_cases/load_catalog_use_case.dart';
import '../../../domain/use_cases/resolve_latest_pass_profile_use_case.dart';
import '../../../domain/use_cases/resolve_latest_quality_issue_use_case.dart';

class ShellViewModel extends ChangeNotifier {
  ShellViewModel({
    required LoadCatalogUseCase loadCatalogUseCase,
    required ListWorkHistoryPageUseCase listWorkHistoryPageUseCase,
    required ResolveLatestPassProfileUseCase resolveLatestPassProfileUseCase,
    required ResolveLatestQualityIssueUseCase resolveLatestQualityIssueUseCase,
    required bool pdfrxReady,
  }) : _loadCatalogUseCase = loadCatalogUseCase,
       _listWorkHistoryPageUseCase = listWorkHistoryPageUseCase,
       _resolveLatestPassProfileUseCase = resolveLatestPassProfileUseCase,
       _resolveLatestQualityIssueUseCase = resolveLatestQualityIssueUseCase,
       _pdfrxReady = pdfrxReady;

  static const int LATEST_JOBS_PAGE_SIZE = 50;

  final LoadCatalogUseCase _loadCatalogUseCase;
  final ListWorkHistoryPageUseCase _listWorkHistoryPageUseCase;
  final ResolveLatestPassProfileUseCase _resolveLatestPassProfileUseCase;
  final ResolveLatestQualityIssueUseCase _resolveLatestQualityIssueUseCase;
  final bool _pdfrxReady;

  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  CatalogSnapshot? _catalog;
  LatestPassProfileTarget? _latestPassProfile;
  LatestQualityIssueTarget? _latestQualityIssue;

  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  CatalogSnapshot? get catalog => _catalog;
  bool get pdfrxReady => _pdfrxReady;
  LatestPassProfileTarget? get latestPassProfile => _latestPassProfile;
  LatestQualityIssueTarget? get latestQualityIssue => _latestQualityIssue;

  Future<void> loadCatalog({DateTime? selectedDate}) async {
    _isLoading = true;
    _hasError = false;
    _errorMessage = '';
    _latestPassProfile = null;
    _latestQualityIssue = null;
    notifyListeners();
    try {
      _catalog = await _loadCatalogUseCase.execute(pdfrxReady: _pdfrxReady);
      await _resolveLatestTargets(_dayOnly(selectedDate ?? DateTime.now()));
    } catch (error) {
      _hasError = true;
      _errorMessage = error.toString();
      _catalog = null;
      _latestPassProfile = null;
      _latestQualityIssue = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// 대시보드 일자만 바뀌었을 때 카탈로그는 두고 최신 패스·품질만 다시 고른다.
  Future<void> loadLatestPaneTargets({required DateTime selectedDate}) async {
    try {
      await _resolveLatestTargets(_dayOnly(selectedDate));
    } catch (_) {
      _latestPassProfile = null;
      _latestQualityIssue = null;
    }
    notifyListeners();
  }

  Future<void> _resolveLatestTargets(DateTime day) async {
    final page = await _listWorkHistoryPageUseCase.execute(
      query: WorkHistoryQuery.initial().copyWith(
        fromDate: day,
        toDate: day,
      ),
      pageSize: LATEST_JOBS_PAGE_SIZE,
      pageToken: '',
    );
    _latestPassProfile = _resolveLatestPassProfileUseCase.execute(
      jobs: page.items,
    );
    _latestQualityIssue = _resolveLatestQualityIssueUseCase.execute(
      jobs: page.items,
    );
  }

  static DateTime _dayOnly(DateTime value) {
    return DateTime(value.year, value.month, value.day);
  }
}
