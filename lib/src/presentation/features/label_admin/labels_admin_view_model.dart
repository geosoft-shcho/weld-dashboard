import 'package:fluent_ui/fluent_ui.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../../domain/use_cases/label_use_case.dart';

class LabelsAdminViewModel extends ChangeNotifier {
  LabelsAdminViewModel(this._labelUseCase);

  final LabelUseCase _labelUseCase;

  List<LabelNode> _tree = const [];
  List<({LabelNode node, String path})> _rows = const [];
  final Set<String> _selectedIds = {};
  bool _includeDeprecated = true;
  bool _isLoading = false;
  bool _isBusy = false;
  String _errorMessage = '';
  bool _isDisposed = false;

  List<LabelNode> get tree => _tree;
  List<({LabelNode node, String path})> get rows => _rows;
  Set<String> get selectedIds => _selectedIds;
  bool get includeDeprecated => _includeDeprecated;
  bool get isLoading => _isLoading;
  bool get isBusy => _isBusy;
  String get errorMessage => _errorMessage;

  bool get areAllSelected =>
      _rows.isNotEmpty &&
      _rows.every((row) => _selectedIds.contains(row.node.valueId));

  LabelNode? get singleSelectedNode {
    if (_selectedIds.length != 1) {
      return null;
    }
    final id = _selectedIds.first;
    for (final row in _rows) {
      if (row.node.valueId == id) {
        return row.node;
      }
    }
    return null;
  }

  bool get hasSelectedActive => _rows.any(
    (row) => _selectedIds.contains(row.node.valueId) && !row.node.deprecated,
  );

  String parentLabelName(String parentValueId) {
    if (parentValueId.isEmpty) {
      return '—';
    }
    final name = labelPathFrom(_tree, parentValueId);
    return name.isEmpty ? '#$parentValueId' : name;
  }

  Future<void> load() async {
    if (_isLoading) {
      return;
    }
    _isLoading = true;
    _errorMessage = '';
    _notify();
    try {
      final loaded = await _labelUseCase.listLabels(
        includeDeprecated: _includeDeprecated,
      );
      _tree = loaded;
      _rows = flattenLabelNodes(loaded);
      final validIds = {for (final row in _rows) row.node.valueId};
      _selectedIds.removeWhere((id) => !validIds.contains(id));
    } on LabelException catch (error) {
      _errorMessage = error.message;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      _notify();
    }
  }

  Future<void> toggleIncludeDeprecated(bool value) async {
    if (_includeDeprecated == value) {
      return;
    }
    _includeDeprecated = value;
    await load();
  }

  void toggleSelect(String valueId) {
    if (_selectedIds.contains(valueId)) {
      _selectedIds.remove(valueId);
    } else {
      _selectedIds.add(valueId);
    }
    _notify();
  }

  void toggleSelectAll() {
    if (areAllSelected) {
      _selectedIds.clear();
    } else {
      _selectedIds
        ..clear()
        ..addAll([for (final row in _rows) row.node.valueId]);
    }
    _notify();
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
      await load();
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
      await load();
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

  Future<void> deprecateSelected() async {
    if (_isBusy) {
      return;
    }
    final targetIds = [
      for (final row in _rows)
        if (_selectedIds.contains(row.node.valueId) && !row.node.deprecated)
          row.node.valueId,
    ];
    if (targetIds.isEmpty) {
      return;
    }
    _isBusy = true;
    _errorMessage = '';
    _notify();
    try {
      for (final id in targetIds) {
        await _labelUseCase.deprecateValue(valueId: id);
      }
      _selectedIds.clear();
    } on LabelException catch (error) {
      _errorMessage = error.message;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isBusy = false;
      _notify();
    }
    await load();
  }

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }
}
