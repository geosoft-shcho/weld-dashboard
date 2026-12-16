import '../entities/label_vocab.dart';
import '../entities/lookup_page.dart';
import '../repositories/label_repository.dart';

class LabelUseCase {
  LabelUseCase(this._repository);

  static final RegExp _codePattern = RegExp(r'^[A-Za-z0-9_]+$');

  final LabelRepository _repository;

  Future<List<LabelNode>> listLabels({bool includeDeprecated = false}) {
    return _repository.listLabels(includeDeprecated: includeDeprecated);
  }

  Future<LookupPage<LabelNode>> listLabelsPage({
    bool includeDeprecated = false,
    String query = '',
    int pageSize = 50,
    String pageToken = '',
  }) {
    return _repository.listLabelsPage(
      includeDeprecated: includeDeprecated,
      query: query,
      pageSize: pageSize,
      pageToken: pageToken,
    );
  }

  Future<LabelNode> createValue({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  }) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const LabelException('라벨 이름을 입력하세요.');
    }
    final trimmedCode = code.trim();
    if (trimmedCode.isNotEmpty && !_codePattern.hasMatch(trimmedCode)) {
      throw const LabelException('코드는 영문·숫자·밑줄(_)만 입력할 수 있습니다.');
    }
    return _repository.createValue(
      name: trimmed,
      parentValueId: parentValueId,
      description: description.trim(),
      code: trimmedCode,
      unit: unit.trim(),
    );
  }

  Future<LabelNode> updateValue({
    required String valueId,
    String? name,
    String? description,
    String? code,
    String? unit,
    bool? deprecated,
  }) {
    if (valueId.isEmpty) {
      throw const LabelException('라벨을 찾지 못했습니다.');
    }
    if (name != null && name.trim().isEmpty) {
      throw const LabelException('라벨 이름을 입력하세요.');
    }
    final trimmedCode = code?.trim();
    if (trimmedCode != null &&
        trimmedCode.isNotEmpty &&
        !_codePattern.hasMatch(trimmedCode)) {
      throw const LabelException('코드는 영문·숫자·밑줄(_)만 입력할 수 있습니다.');
    }
    return _repository.updateValue(
      valueId: valueId,
      name: name?.trim(),
      description: description?.trim(),
      code: trimmedCode,
      unit: unit?.trim(),
      deprecated: deprecated,
    );
  }

  Future<LabelNode> renameValue({
    required String valueId,
    required String name,
  }) {
    final trimmed = name.trim();
    if (valueId.isEmpty || trimmed.isEmpty) {
      throw const LabelException('라벨을 찾지 못했습니다.');
    }
    return _repository.renameValue(valueId: valueId, name: trimmed);
  }

  Future<void> deprecateValue({required String valueId}) {
    if (valueId.isEmpty) {
      throw const LabelException('라벨을 찾지 못했습니다.');
    }
    return _repository.deprecateValue(valueId: valueId);
  }
}
