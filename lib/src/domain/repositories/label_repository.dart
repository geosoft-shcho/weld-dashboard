import '../entities/label_vocab.dart';
import '../entities/lookup_page.dart';

abstract class LabelRepository {
  Future<List<LabelNode>> listLabels({bool includeDeprecated = false});

  /// pageSize > 0 이면 경로 순 페이지. items는 flat(트리 조립 없음).
  Future<LookupPage<LabelNode>> listLabelsPage({
    bool includeDeprecated = false,
    String query = '',
    int pageSize = 50,
    String pageToken = '',
  });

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
