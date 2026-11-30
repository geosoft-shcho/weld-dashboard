import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/asset_upload.dart';
import '../../../domain/use_cases/create_screen_comment_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../../navigation/app_coordinator.dart';
import 'screen_comment_session.dart';

Future<bool> showTextScreenCommentDialog(BuildContext context) async {
  final session = context.read<ScreenCommentSession>();
  final coordinator = context.read<AppCoordinator>();
  session.didSyncFromCoordinator(coordinator);
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _TextScreenCommentDialog(session: session),
  );
  return result == true;
}

class _TextScreenCommentDialog extends StatefulWidget {
  const _TextScreenCommentDialog({required this.session});

  final ScreenCommentSession session;

  @override
  State<_TextScreenCommentDialog> createState() =>
      _TextScreenCommentDialogState();
}

class _TextScreenCommentDialogState extends State<_TextScreenCommentDialog> {
  late final TextEditingController _bodyController;
  late final DateTime _startedAt;
  bool _isSaving = false;
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController();
    _startedAt = DateTime.now();
  }

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _didTapSave() async {
    final body = _bodyController.text.trim();
    if (body.isEmpty || _isSaving) {
      setState(() {
        _errorText = body.isEmpty ? '글을 입력하세요.' : _errorText;
      });
      return;
    }
    setState(() {
      _isSaving = true;
      _errorText = '';
    });
    try {
      await locator<CreateScreenCommentUseCase>().execute(
        jobId: widget.session.jobId,
        passId: widget.session.passId,
        body: body,
        startedAt: _startedAt,
        context: widget.session.takeContext(),
      );
      if (!mounted) {
        return;
      }
      widget.session.didReloadCommentList();
      Navigator.of(context).pop(true);
    } on AssetUploadException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorText = error.message;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorText = error.toString();
      });
    }
  }

  String _contextHint() {
    final screen = widget.session.screen;
    final jobId = widget.session.jobId;
    final parts = <String>['화면: $screen'];
    if (jobId.isNotEmpty) {
      parts.add('작업 $jobId');
    }
    final mediaId = _mediaAssetId(widget.session.takeContext());
    if (mediaId.isNotEmpty) {
      parts.add('에셋 $mediaId');
    }
    return parts.join(' · ');
  }

  String _mediaAssetId(List<Map<String, Object?>> rows) {
    for (final row in rows) {
      final media = row['media'];
      if (media is! Map) {
        continue;
      }
      final raw = media['asset_id'] ?? media['assetId'];
      if (raw is int && raw != 0) {
        return '$raw';
      }
      if (raw is String && raw.trim().isNotEmpty) {
        return raw.trim();
      }
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    return ContentDialog(
      title: const Text('코멘트 등록'),
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              _contextHint(),
              style: const TextStyle(fontSize: 12),
            ),
            const SizedBox(height: 12),
            WaveformMaterialScope(
              child: TextField(
                controller: _bodyController,
                enabled: !_isSaving,
                maxLines: 5,
                decoration: const InputDecoration(
                  hintText: '내용을 입력하세요',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            if (_errorText.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                _errorText,
                style: TextStyle(color: Colors.red),
              ),
            ],
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _didTapSave,
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: ProgressRing(strokeWidth: 2),
                )
              : const Text('등록'),
        ),
      ],
    );
  }
}
