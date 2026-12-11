import '../entities/label_vocab.dart';

abstract class LabelRepository {
  Future<List<LabelNode>> listLabels({bool includeDeprecated = false});

  Future<LabelNode> createValue({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  });

  Future<LabelNode> updateValue({
    required String valueId,
    String? name,
    String? description,
    String? code,
    String? unit,
    bool? deprecated,
  });

  Future<LabelNode> renameValue({
    required String valueId,
    required String name,
  });

  Future<void> deprecateValue({required String valueId});
}
