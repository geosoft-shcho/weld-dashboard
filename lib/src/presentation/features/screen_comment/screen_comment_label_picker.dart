import 'package:fluent_ui/fluent_ui.dart';

import '../../../domain/entities/label_vocab.dart';

/// 코멘트 라벨 여러 개 선택. 고른 라벨은 칩으로, 남은 라벨은 "라벨 추가" 콤보로 보인다.
class ScreenCommentLabelPicker extends StatelessWidget {
  const ScreenCommentLabelPicker({
    super.key,
    required this.labelOptions,
    required this.labelValueIds,
    required this.labelValueIdsChangeHandler,
    this.isEnabled = true,
  });

  final List<({LabelNode node, String path})> labelOptions;
  final List<String> labelValueIds;
  final ValueChanged<List<String>> labelValueIdsChangeHandler;
  final bool isEnabled;

  String _chipText(String valueId) {
    for (final item in labelOptions) {
      if (item.node.valueId == valueId) {
        return item.node.deprecated ? '${item.path} (숨김)' : item.path;
      }
    }
    return valueId;
  }

  @override
  Widget build(BuildContext context) {
    final resources = FluentTheme.of(context).resources;
    final remainingOptions = [
      for (final item in labelOptions)
        if (!labelValueIds.contains(item.node.valueId)) item,
    ];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (labelValueIds.isNotEmpty) ...[
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: [
              for (final valueId in labelValueIds)
                Container(
                  padding: const EdgeInsets.only(left: 8),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: resources.controlStrokeColorDefault,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          _chipText(valueId),
                          style: const TextStyle(fontSize: 12),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(FluentIcons.chrome_close, size: 8),
                        onPressed: isEnabled
                            ? () => labelValueIdsChangeHandler([
                                for (final id in labelValueIds)
                                  if (id != valueId) id,
                              ])
                            : null,
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
        ],
        ComboBox<String>(
          isExpanded: true,
          value: null,
          placeholder: const Text('라벨 추가'),
          items: [
            for (final item in remainingOptions)
              ComboBoxItem<String>(
                value: item.node.valueId,
                child: Text(
                  item.node.deprecated ? '${item.path} (숨김)' : item.path,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
          onChanged: isEnabled && remainingOptions.isNotEmpty
              ? (value) {
                  if (value == null || value.isEmpty) {
                    return;
                  }
                  labelValueIdsChangeHandler([...labelValueIds, value]);
                }
              : null,
        ),
      ],
    );
  }
}
