import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;

import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/waveform_material_scope.dart';

typedef ScreenCommentEditResult = ({String body, String labelValueId});

/// 코멘트 수정 Dialog. 확정된 body와 labelValueId를 돌려주고, 저장 API는 호출하지 않는다.
Future<ScreenCommentEditResult?> showEditScreenCommentDialog(
  BuildContext context,
  ScreenComment comment, {
  bool allowLabel = false,
}) {
  return showDialog<ScreenCommentEditResult>(
    context: context,
    builder: (_) => _EditScreenCommentDialog(
      comment: comment,
      allowLabel: allowLabel,
    ),
  );
}

class _EditScreenCommentDialog extends StatefulWidget {
  const _EditScreenCommentDialog({
    required this.comment,
    required this.allowLabel,
  });

  final ScreenComment comment;
  final bool allowLabel;

  @override
  State<_EditScreenCommentDialog> createState() =>
      _EditScreenCommentDialogState();
}

class _EditScreenCommentDialogState extends State<_EditScreenCommentDialog> {
  late final TextEditingController _bodyController;
  List<({LabelNode node, String path})> _labelOptions = const [];
  String _selectedLabelValueId = '';
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.comment.body);
    _selectedLabelValueId = widget.comment.labelValueId;
    if (widget.allowLabel) {
      _loadLabels();
    }
  }

  Future<void> _loadLabels() async {
    try {
      final nodes = await locator<LabelUseCase>().listLabels(
        includeDeprecated: true,
      );
      if (!mounted) {
        return;
      }
      final flat = flattenLabelNodes(nodes);
      final visible = [
        for (final item in flat)
          if (!item.node.deprecated ||
              item.node.valueId == widget.comment.labelValueId)
            item,
      ];
      setState(() {
        _labelOptions = visible;
      });
    } catch (_) {
      // 라벨 조회 실패 시에도 글 수정은 유지.
    }
  }

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  void _didTapSave() {
    final body = _bodyController.text.trim();
    if (body.isEmpty) {
      setState(() {
        _errorText = '글을 입력하세요.';
      });
      return;
    }
    Navigator.of(context).pop((
      body: body,
      labelValueId: _selectedLabelValueId,
    ));
  }

  String _contextHint() {
    final comment = widget.comment;
    final parts = <String>[
      if (comment.commentId.isNotEmpty) 'ID ${comment.commentId}',
      if (comment.contextScreen.isNotEmpty) '화면: ${comment.contextScreen}',
      if (comment.contextMediaAssetId.isNotEmpty)
        '파일 ${comment.contextMediaAssetId}',
      '작성자 ${authorDisplayLabel(comment.createdByDisplayName)}',
    ];
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final hasSelected =
        _selectedLabelValueId.isEmpty ||
        _labelOptions.any(
          (item) => item.node.valueId == _selectedLabelValueId,
        );
    final comboValue = hasSelected ? _selectedLabelValueId : '';
    return ContentDialog(
      title: const Text('코멘트 수정'),
      constraints: const BoxConstraints(maxWidth: 720),
      content: SizedBox(
        width: 720,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_contextHint(), style: const TextStyle(fontSize: 12)),
            if (widget.allowLabel) ...[
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('라벨', style: TextStyle(fontSize: 12)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ComboBox<String>(
                      isExpanded: true,
                      value: comboValue,
                      items: [
                        const ComboBoxItem<String>(
                          value: '',
                          child: Text('선택 안 함'),
                        ),
                        for (final item in _labelOptions)
                          ComboBoxItem<String>(
                            value: item.node.valueId,
                            child: Text(
                              item.node.deprecated
                                  ? '${item.path} (숨김)'
                                  : item.path,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        setState(() {
                          _selectedLabelValueId = value ?? '';
                        });
                      },
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            WaveformMaterialScope(
              child: TextField(
                controller: _bodyController,
                maxLines: 16,
                decoration: const InputDecoration(
                  hintText: '내용을 입력하세요',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            if (_errorText.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(_errorText, style: TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: _didTapSave,
          child: const Text('저장'),
        ),
      ],
    );
  }
}
