class LabelNode {
  const LabelNode({
    required this.valueId,
    required this.name,
    this.parentValueId = '',
    this.description = '',
    this.code = '',
    this.unit = '',
    this.deprecated = false,
    this.children = const [],
    this.createdByDisplayName = '',
    this.updatedByDisplayName = '',
    this.path = const [],
  });

  final String valueId;
  final String name;
  final String parentValueId;
  final String description;
  final String code;
  final String unit;
  final bool deprecated;
  final List<LabelNode> children;
  final String createdByDisplayName;
  final String updatedByDisplayName;
  /// ListLabels 응답 전용. 맨 위부터 이 라벨까지 이름.
  final List<String> path;

  /// path 앞부분(상위만)을 ` > `로. 루트면 ''.
  String get pathParentDisplay {
    if (path.length < 2) {
      return '';
    }
    return path.sublist(0, path.length - 1).join(' > ');
  }
}

class LabelException implements Exception {
  const LabelException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// 태그 트랙용 판단 묶음 맨 위 라벨 id (context · reasoning · action · outcome).
/// 서버는 `code`에 영문키, `name`에 한글(상황·판단·행동·결과)을 둘 수 있다.
const List<String> JUDGMENT_LABEL_ROOT_NAMES = [
  'context',
  'reasoning',
  'action',
  'outcome',
];

const Map<String, String> _JUDGMENT_LABEL_ROOT_NAME_ALIASES = {
  '상황': 'context',
  '판단': 'reasoning',
  '행동': 'action',
  '결과': 'outcome',
};

bool isJudgmentLabelRoot(LabelNode root) {
  final code = root.code.trim().toLowerCase();
  if (JUDGMENT_LABEL_ROOT_NAMES.contains(code)) {
    return true;
  }
  final name = root.name.trim().toLowerCase();
  if (JUDGMENT_LABEL_ROOT_NAMES.contains(name)) {
    return true;
  }
  final alias = _JUDGMENT_LABEL_ROOT_NAME_ALIASES[root.name.trim()];
  return alias != null;
}

List<String> judgmentLabelRootValueIds(List<LabelNode> roots) {
  final ids = <String>[];
  for (final root in roots) {
    if (!isJudgmentLabelRoot(root)) {
      continue;
    }
    if (root.valueId.isEmpty) {
      continue;
    }
    ids.add(root.valueId);
  }
  return ids;
}

String labelNameFrom(List<LabelNode> nodes, String valueId) {
  for (final node in nodes) {
    if (node.valueId == valueId) {
      return node.name;
    }
    final nested = labelNameFrom(node.children, valueId);
    if (nested.isNotEmpty) {
      return nested;
    }
  }
  return '';
}

String labelPathFrom(List<LabelNode> nodes, String valueId, {String prefix = ''}) {
  for (final node in nodes) {
    final path = prefix.isEmpty ? node.name : '$prefix / ${node.name}';
    if (node.valueId == valueId) {
      return path;
    }
    final nested = labelPathFrom(node.children, valueId, prefix: path);
    if (nested.isNotEmpty) {
      return nested;
    }
  }
  return '';
}

List<({LabelNode node, String path})> flattenLabelNodes(
  List<LabelNode> nodes, {
  String prefix = '',
}) {
  final result = <({LabelNode node, String path})>[];
  for (final node in nodes) {
    final path = prefix.isEmpty ? node.name : '$prefix / ${node.name}';
    result.add((node: node, path: path));
    result.addAll(flattenLabelNodes(node.children, prefix: path));
  }
  return result;
}

List<LabelNode> insertLabelNode(List<LabelNode> nodes, LabelNode created) {
  if (created.parentValueId.isEmpty) {
    return _upsertLabel(nodes, created);
  }
  final placed = _insertUnder(nodes, created);
  if (placed.inserted) {
    return placed.nodes;
  }
  return [
    ...placed.nodes,
    LabelNode(
      valueId: created.valueId,
      name: created.name,
      createdByDisplayName: created.createdByDisplayName,
      updatedByDisplayName: created.updatedByDisplayName,
    ),
  ];
}

List<LabelNode> renameLabelNode(
  List<LabelNode> nodes,
  String valueId,
  String name,
) {
  return [
    for (final node in nodes)
      if (node.valueId == valueId)
        LabelNode(
          valueId: node.valueId,
          name: name,
          parentValueId: node.parentValueId,
          children: node.children,
          createdByDisplayName: node.createdByDisplayName,
          updatedByDisplayName: node.updatedByDisplayName,
        )
      else
        LabelNode(
          valueId: node.valueId,
          name: node.name,
          parentValueId: node.parentValueId,
          children: renameLabelNode(node.children, valueId, name),
          createdByDisplayName: node.createdByDisplayName,
          updatedByDisplayName: node.updatedByDisplayName,
        ),
  ];
}

List<LabelNode> removeLabelNode(List<LabelNode> nodes, String valueId) {
  final cut = _cutLabel(nodes, valueId);
  return [
    ...cut.nodes,
    for (final node in cut.promoted)
      LabelNode(
        valueId: node.valueId,
        name: node.name,
        children: node.children,
        createdByDisplayName: node.createdByDisplayName,
        updatedByDisplayName: node.updatedByDisplayName,
      ),
  ];
}

List<LabelNode> _upsertLabel(List<LabelNode> nodes, LabelNode created) {
  var found = false;
  final next = <LabelNode>[];
  for (final node in nodes) {
    if (node.valueId == created.valueId) {
      next.add(
        LabelNode(
          valueId: created.valueId,
          name: created.name,
          parentValueId: created.parentValueId,
          children: node.children,
          createdByDisplayName: created.createdByDisplayName,
          updatedByDisplayName: created.updatedByDisplayName,
        ),
      );
      found = true;
    } else {
      next.add(node);
    }
  }
  if (!found) {
    next.add(created);
  }
  return next;
}

({List<LabelNode> nodes, bool inserted}) _insertUnder(
  List<LabelNode> nodes,
  LabelNode created,
) {
  final next = <LabelNode>[];
  var inserted = false;
  for (final node in nodes) {
    if (node.valueId == created.parentValueId) {
      next.add(
        LabelNode(
          valueId: node.valueId,
          name: node.name,
          parentValueId: node.parentValueId,
          children: _upsertLabel(node.children, created),
          createdByDisplayName: node.createdByDisplayName,
          updatedByDisplayName: node.updatedByDisplayName,
        ),
      );
      inserted = true;
      continue;
    }
    final below = _insertUnder(node.children, created);
    next.add(
      LabelNode(
        valueId: node.valueId,
        name: node.name,
        parentValueId: node.parentValueId,
        children: below.nodes,
        createdByDisplayName: node.createdByDisplayName,
        updatedByDisplayName: node.updatedByDisplayName,
      ),
    );
    inserted = inserted || below.inserted;
  }
  return (nodes: next, inserted: inserted);
}

({List<LabelNode> nodes, List<LabelNode> promoted}) _cutLabel(
  List<LabelNode> nodes,
  String valueId,
) {
  final kept = <LabelNode>[];
  final promoted = <LabelNode>[];
  for (final node in nodes) {
    if (node.valueId == valueId) {
      promoted.addAll(node.children);
      continue;
    }
    final below = _cutLabel(node.children, valueId);
    kept.add(
      LabelNode(
        valueId: node.valueId,
        name: node.name,
        parentValueId: node.parentValueId,
        children: below.nodes,
        createdByDisplayName: node.createdByDisplayName,
        updatedByDisplayName: node.updatedByDisplayName,
      ),
    );
    promoted.addAll(below.promoted);
  }
  return (nodes: kept, promoted: promoted);
}
