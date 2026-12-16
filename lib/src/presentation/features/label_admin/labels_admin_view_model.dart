import 'dart:async';

import 'package:fluent_ui/fluent_ui.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../../domain/use_cases/label_use_case.dart';

class LabelsAdminViewModel extends ChangeNotifier {
  LabelsAdminViewModel(this._labelUseCase);

  static const int _pageSize = 50;

  final LabelUseCase _labelUseCase;

  List<LabelNode> _items = const [];
  bool _includeDeprecated = true;
  String _queryText = '';
  String _nextPageToken = '';
  int _totalCount = 0;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isBusy = false;
  String _errorMessage = '';
  bool _isDisposed = false;
  int _loadVersion = 0;
  Timer? _queryDebounce;

  List<LabelNode> get items => _items;
  bool get includeDeprecated => _includeDeprecated;
  String get queryText => _queryText;
  int get totalCount => _totalCount;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get isBusy => _isBusy;
  String get errorMessage => _errorMessage;

  Future<void> load() => _reload(reset: true);

  Future<void> didScrollNearEnd() async {
    if (_isLoading || _isLoadingMore || _nextPageToken.isEmpty) {
      return;
    }
    await _reload(reset: false);
  }

  void didChangeQueryText(String value) {
    if (_queryText == value) {
      return;
    }
    _queryText = value;
    _notify();
    _queryDebounce?.cancel();
    _queryDebounce = Timer(const Duration(milliseconds: 400), () {
      _reload(reset: true);
    });
  }

  void didTapQuery() {
    _queryDebounce?.cancel();
    _reload(reset: true);
  }

  void didTapReset() {
    _queryDebounce?.cancel();
    _queryText = '';
    _reload(reset: true);
  }

  Future<void> toggleIncludeDeprecated(bool value) async {
    if (_includeDeprecated == value) {
      return;
    }
    _includeDeprecated = value;
    await _reload(reset: true);
  }

  /// 생성 다이얼로그 부모 선택용. pageSize 없이 전체 트리.
  Future<List<({LabelNode node, String path})>> loadParentOptions() async {
    final roots = await _labelUseCase.listLabels(
      includeDeprecated: false,
    );
    return [
      for (final row in flattenLabelNodes(roots))
        if (!row.node.deprecated) row,
    ];
  }

  Future<String?> createLabel({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  }) async {
    if (_isBusy) {
      return null;
    }
    _isBusy = true;
    _errorMessage = '';
    _notify();
    try {
      await _labelUseCase.createValue(
        name: name,
        parentValueId: parentValueId,
        description: description,
        code: code,
        unit: unit,
      );
      _isBusy = false;
      _notify();
      await _reload(reset: true);
      return null;
    } on LabelException catch (error) {
      _isBusy = false;
      _notify();
      return error.message;
    } catch (error) {
      _isBusy = false;
      _notify();
      return error.toString();
    }
  }

  Future<String?> updateLabel({
    required String valueId,
    required String name,
    required String description,
    String? code,
    String? unit,
    required bool deprecated,
  }) async {
    if (_isBusy) {
      return null;
    }
    _isBusy = true;
    _errorMessage = '';
    _notify();
    try {
      await _labelUseCase.updateValue(
        valueId: valueId,
        name: name,
        description: description,
        code: code,
        unit: unit,
        deprecated: deprecated,
      );
      _isBusy = false;
      _notify();
      await _reload(reset: true);
      return null;
    } on LabelException catch (error) {
      _isBusy = false;
      _notify();
      return error.message;
    } catch (error) {
      _isBusy = false;
      _notify();
      return error.toString();
    }
  }

  Future<void> deprecateLabel({required String valueId}) async {
    if (_isBusy || valueId.isEmpty) {
      return;
    }
    _isBusy = true;
    _errorMessage = '';
    _notify();
    try {
      await _labelUseCase.deprecateValue(valueId: valueId);
    } on LabelException catch (error) {
      _errorMessage = error.message;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isBusy = false;
      _notify();
    }
    await _reload(reset: true);
  }

  Future<void> _reload({required bool reset}) async {
    final version = reset ? ++_loadVersion : _loadVersion;
    if (reset) {
      _isLoading = true;
      _isLoadingMore = false;
      _errorMessage = '';
      _notify();
    } else {
      _isLoadingMore = true;
      _notify();
    }
    try {
      final page = await _labelUseCase.listLabelsPage(
        includeDeprecated: _includeDeprecated,
        query: _queryText,
        pageSize: _pageSize,
        pageToken: reset ? '' : _nextPageToken,
      );
      if (version != _loadVersion || _isDisposed) {
        return;
      }
      _items = reset ? page.items : [..._items, ...page.items];
      _nextPageToken = page.nextPageToken;
      _totalCount = page.totalCount;
    } on LabelException catch (error) {
      if (version != _loadVersion || _isDisposed) {
        return;
      }
      _errorMessage = error.message;
      if (reset) {
        _items = const [];
        _nextPageToken = '';
        _totalCount = 0;
      }
    } catch (error) {
      if (version != _loadVersion || _isDisposed) {
        return;
      }
      _errorMessage = error.toString();
      if (reset) {
        _items = const [];
        _nextPageToken = '';
        _totalCount = 0;
      }
    } finally {
      if (version == _loadVersion && !_isDisposed) {
        _isLoading = false;
        _isLoadingMore = false;
        _notify();
      }
    }
  }

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _queryDebounce?.cancel();
    _isDisposed = true;
    super.dispose();
  }
}
