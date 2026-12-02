import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;

import '../../../domain/entities/screen_comment.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/waveform_material_scope.dart';

/// 코멘트 글 수정 Dialog. 확정된 body를 돌려주고, 저장 API는 호출하지 않는다.
Future<String?> showEditScreenCommentDialog(
  BuildContext context,
  ScreenComment comment,
) {
  return showDialog<String>(
    context: context,
    builder: (_) => _EditScreenCommentDialog(comment: comment),
  );
}

class _EditScreenCommentDialog extends StatefulWidget {
  const _EditScreenCommentDialog({required this.comment});

  final ScreenComment comment;

  @override
  State<_EditScreenCommentDialog> createState() =>
      _EditScreenCommentDialogState();
}

class _EditScreenCommentDialogState extends State<_EditScreenCommentDialog> {
  late final TextEditingController _bodyController;
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.comment.body);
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
    Navigator.of(context).pop(body);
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
