import '../../domain/entities/label_vocab.dart';
import '../datasources/generated/google/protobuf/field_mask.pb.dart';
import '../datasources/generated/mediatag/compose/v1/compose.pb.dart'
    as compose_pb;
import 'proto_id.dart';

compose_pb.ListLabelsRequest buildListLabelsRequest({
  bool includeDeprecated = false,
  String query = '',
  int pageSize = 0,
  String pageToken = '',
  compose_pb.LabelOrder? order,
}) {
  final request = compose_pb.ListLabelsRequest();
  if (order != null) {
    request.order = order;
  }
  if (includeDeprecated) {
    request.includeDeprecated = true;
  }
  final trimmedQuery = query.trim();
  if (trimmedQuery.isNotEmpty) {
    request.query = trimmedQuery;
  }
  if (pageSize > 0) {
    request.pageSize = pageSize;
  }
  final trimmedToken = pageToken.trim();
  if (trimmedToken.isNotEmpty) {
    request.pageToken = trimmedToken;
  }
  return request;
}

List<LabelNode> labelNodesFrom(
  List<compose_pb.LabelValue> labels, {
  bool includeDeprecated = false,
}) {
  final flat = <LabelNode>[];
  final ids = <String>{};
  for (final value in labels) {
    final node = labelNodeFrom(value, includeDeprecated: includeDeprecated);
    if (node == null) {
      continue;
    }
    flat.add(node);
    ids.add(node.valueId);
  }
  final childrenByParent = <String, List<LabelNode>>{};
  final roots = <LabelNode>[];
  for (final node in flat) {
    if (node.parentValueId.isEmpty || !ids.contains(node.parentValueId)) {
      roots.add(node);
    } else {
      childrenByParent.putIfAbsent(node.parentValueId, () => []).add(node);
    }
  }
  return [for (final root in roots) _withChildren(root, childrenByParent)];
}

LabelNode? labelNodeFrom(
  compose_pb.LabelValue value, {
  bool includeDeprecated = false,
}) {
  if (!includeDeprecated && value.deprecated) {
    return null;
  }
  final valueId = idText(value.valueId);
  if (valueId.isEmpty) {
    return null;
  }
  return LabelNode(
    valueId: valueId,
    name: value.name,
    parentValueId: idText(value.parentValueId),
    description: value.description,
    code: value.code,
    unit: value.unit,
    deprecated: value.deprecated,
    createdByDisplayName:
        value.hasCreatedBy() ? value.createdBy.displayName : '',
    updatedByDisplayName:
        value.hasUpdatedBy() ? value.updatedBy.displayName : '',
    path: [
      for (final segment in value.path)
        if (segment.trim().isNotEmpty) segment.trim(),
    ],
  );
}

LabelNode _withChildren(
  LabelNode node,
  Map<String, List<LabelNode>> childrenByParent,
) {
  final children = childrenByParent[node.valueId] ?? const <LabelNode>[];
  return LabelNode(
    valueId: node.valueId,
    name: node.name,
    parentValueId: node.parentValueId,
    description: node.description,
    code: node.code,
    unit: node.unit,
    deprecated: node.deprecated,
    createdByDisplayName: node.createdByDisplayName,
    updatedByDisplayName: node.updatedByDisplayName,
    path: node.path,
    children: [
      for (final child in children) _withChildren(child, childrenByParent),
    ],
  );
}

compose_pb.CreateLabelValueRequest buildCreateLabelValueRequest({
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
  final request = compose_pb.CreateLabelValueRequest(name: trimmed);
  final trimmedDescription = description.trim();
  if (trimmedDescription.isNotEmpty) {
    request.description = trimmedDescription;
  }
  final trimmedCode = code.trim();
  if (trimmedCode.isNotEmpty) {
    request.code = trimmedCode;
  }
  final trimmedUnit = unit.trim();
  if (trimmedUnit.isNotEmpty) {
    request.unit = trimmedUnit;
  }
  final parent = protoIdOrNull(parentValueId);
  if (parent != null) {
    request.parentValueId = parent;
  }
  return request;
}

compose_pb.UpdateLabelValueRequest buildUpdateLabelValueRequest({
  required String valueId,
  String? name,
  String? description,
  String? code,
  String? unit,
  bool? deprecated,
}) {
  final id = protoIdOrNull(valueId);
  if (id == null) {
    throw const LabelException('라벨을 찾지 못했습니다.');
  }
  final value = compose_pb.LabelValue(valueId: id);
  final paths = <String>[];
  if (name != null) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw const LabelException('라벨 이름을 입력하세요.');
    }
    value.name = trimmed;
    paths.add('name');
  }
  if (description != null) {
    value.description = description.trim();
    paths.add('description');
  }
  if (code != null) {
    value.code = code.trim();
    paths.add('code');
  }
  if (unit != null) {
    value.unit = unit.trim();
    paths.add('unit');
  }
  if (deprecated != null) {
    value.deprecated = deprecated;
    paths.add('deprecated');
  }
  if (paths.isEmpty) {
    throw const LabelException('고칠 내용이 없습니다.');
  }
  return compose_pb.UpdateLabelValueRequest(
    value: value,
    updateMask: FieldMask(paths: paths),
  );
}

compose_pb.UpdateLabelValueRequest buildRenameLabelValueRequest({
  required String valueId,
  required String name,
}) {
  return buildUpdateLabelValueRequest(valueId: valueId, name: name);
}

compose_pb.UpdateLabelValueRequest buildDeprecateLabelValueRequest(
  String valueId,
) {
  return buildUpdateLabelValueRequest(valueId: valueId, deprecated: true);
}
