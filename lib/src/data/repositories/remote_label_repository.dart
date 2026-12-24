import 'package:connectrpc/connect.dart';

import '../../domain/entities/label_vocab.dart';
import '../../domain/entities/lookup_page.dart';
import '../../domain/repositories/label_repository.dart';
import '../datasources/generated/mediatag/compose/v1/compose.pb.dart'
    as compose_pb;
import '../datasources/remote/media_tag_data_source.dart';
import 'label_requests.dart';

class RemoteLabelRepository implements LabelRepository {
  RemoteLabelRepository(this._mediaTag);

  final MediaTagDataSource _mediaTag;

  @override
  Future<List<LabelNode>> listLabels({bool includeDeprecated = false}) {
    return _call(
      emptyMessage: '라벨 목록을 불러오지 못했습니다.',
      call: () async {
        final response = await _mediaTag.labelService.listLabels(
          buildListLabelsRequest(includeDeprecated: includeDeprecated),
        );
        return labelNodesFrom(
          response.labels,
          includeDeprecated: includeDeprecated,
        );
      },
    );
  }

  @override
  Future<LookupPage<LabelNode>> listLabelsPage({
    bool includeDeprecated = false,
    String query = '',
    int pageSize = 50,
    String pageToken = '',
  }) {
    return _call(
      emptyMessage: '라벨 목록을 불러오지 못했습니다.',
      call: () async {
        final response = await _mediaTag.labelService.listLabels(
          buildListLabelsRequest(
            includeDeprecated: includeDeprecated,
            query: query,
            pageSize: pageSize,
            pageToken: pageToken,
            order: compose_pb.LabelOrder.LABEL_ORDER_PATH,
          ),
        );
        final items = <LabelNode>[];
        for (final value in response.labels) {
          final node = labelNodeFrom(
            value,
            includeDeprecated: includeDeprecated,
          );
          if (node != null) {
            items.add(node);
          }
        }
        return LookupPage<LabelNode>(
          items: items,
          nextPageToken: response.nextPageToken,
          totalCount: response.totalCount,
        );
      },
    );
  }

  @override
  Future<LabelNode> createValue({
    required String name,
    String parentValueId = '',
    String description = '',
    String code = '',
    String unit = '',
  }) {
    return _call(
      emptyMessage: '라벨을 만들지 못했습니다.',
      call: () async {
        final response = await _mediaTag.labelService.createLabelValue(
          buildCreateLabelValueRequest(
            name: name,
            parentValueId: parentValueId,
            description: description,
            code: code,
            unit: unit,
          ),
        );
        final node = labelNodeFrom(response.value, includeDeprecated: true);
        if (node == null) {
          throw const LabelException('라벨을 만들지 못했습니다.');
        }
        return node;
      },
    );
  }

  @override
  Future<LabelNode> updateValue({
    required String valueId,
    String? name,
    String? description,
    String? code,
    String? unit,
    bool? deprecated,
  }) {
    return _call(
      emptyMessage: '라벨을 고치지 못했습니다.',
      call: () async {
        final response = await _mediaTag.labelService.updateLabelValue(
          buildUpdateLabelValueRequest(
            valueId: valueId,
            name: name,
            description: description,
            code: code,
            unit: unit,
            deprecated: deprecated,
          ),
        );
        final node = labelNodeFrom(response.value, includeDeprecated: true);
        if (node == null) {
          throw const LabelException('라벨을 고치지 못했습니다.');
        }
        return node;
      },
    );
  }

  @override
  Future<LabelNode> renameValue({
    required String valueId,
    required String name,
  }) {
    return updateValue(valueId: valueId, name: name);
  }

  @override
  Future<void> deprecateValue({required String valueId}) async {
    await updateValue(valueId: valueId, deprecated: true);
  }

  Future<T> _call<T>({
    required String emptyMessage,
    required Future<T> Function() call,
  }) async {
    try {
      return await call();
    } on ConnectException catch (error) {
      final message = error.message.trim();
      throw LabelException(message.isEmpty ? emptyMessage : message);
    } on LabelException {
      rethrow;
    }
  }
}
