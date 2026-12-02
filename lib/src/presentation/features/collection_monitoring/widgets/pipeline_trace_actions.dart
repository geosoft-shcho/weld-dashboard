import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart' show TextField;

import '../../../../domain/entities/asset_upload.dart';
import '../../../../domain/entities/upload_trace.dart';
import '../../../../domain/repositories/asset_upload_repository.dart';
import '../../../../domain/use_cases/upload_asset_use_case.dart';
import '../../../core/di/locator.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/upload/app_upload_manager.dart';
import '../../../core/widgets/waveform_material_scope.dart';

/// stalled / registrable 재시도. 목록 행에는 [compact]로 조밀하게 둔다.
class PipelineTraceActions extends StatefulWidget {
  const PipelineTraceActions({
    super.key,
    required this.selected,
    required this.onDone,
    this.compact = false,
  });

  final TraceSnapshot selected;
  final VoidCallback onDone;
  final bool compact;

  @override
  State<PipelineTraceActions> createState() => _PipelineTraceActionsState();
}

class _PipelineTraceActionsState extends State<PipelineTraceActions> {
  bool _busy = false;
  String _error = '';

  TraceSnapshot get selected => widget.selected;

  String get _keptLabel {
    final until = selected.keptUntil;
    if (until == null) {
      return '';
    }
    final left = until.difference(DateTime.now());
    if (left.isNegative) {
      return '보관 기한 지남';
    }
    final hours = left.inHours;
    final minutes = left.inMinutes.remainder(60);
    if (hours > 0) {
      return '보관 약 $hours시간 $minutes분';
    }
    return '보관 약 $minutes분';
  }

  Future<void> _didTapResume() async {
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      final upload = locator<UploadAssetUseCase>();
      final picked = await upload.pickFile();
      if (picked == null) {
        return;
      }
      final uploadUrl = locator<AssetUploadRepository>().tusUploadUrl(
        uploadId: selected.uploadId,
      );
      await locator<AppUploadManager>().resumeUpload(
        uploadId: selected.uploadId,
        uploadUrl: uploadUrl,
        file: picked,
        expectedBytes: selected.totalBytes,
        expectedFileName: selected.fileName,
      );
      widget.onDone();
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _didTapReregister() async {
    final jobIdController = TextEditingController();
    final passIdController = TextEditingController();
    final equipmentIdController = TextEditingController();
    final timeController = TextEditingController();
    final dataTypeIdController = TextEditingController();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return ContentDialog(
          title: const Text('다시 등록하기'),
          constraints: const BoxConstraints(maxWidth: 480),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                selected.errorMessage.isEmpty
                    ? '서버에 남은 파일로 등록합니다. 바이트는 다시 보내지 않습니다.'
                    : selected.errorMessage,
                style: const TextStyle(fontSize: 12),
              ),
              if (_keptLabel.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(_keptLabel, style: const TextStyle(fontSize: 12)),
              ],
              const SizedBox(height: 12),
              _field('작업 번호', jobIdController),
              const SizedBox(height: 8),
              _field('패스 번호', passIdController),
              const SizedBox(height: 8),
              _field('장비 번호', equipmentIdController),
              const SizedBox(height: 8),
              _field('데이터 유형 번호', dataTypeIdController),
              const SizedBox(height: 8),
              _field('시간 0 (예: 2026-12-02T10:00:00Z)', timeController),
            ],
          ),
          actions: [
            Button(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('다시 등록'),
            ),
          ],
        );
      },
    );
    final jobId = jobIdController.text.trim();
    final passId = passIdController.text.trim();
    final equipmentId = equipmentIdController.text.trim();
    final timeText = timeController.text.trim();
    final dataTypeId = dataTypeIdController.text.trim();
    jobIdController.dispose();
    passIdController.dispose();
    equipmentIdController.dispose();
    timeController.dispose();
    dataTypeIdController.dispose();
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      DateTime? timeOrigin;
      if (timeText.isNotEmpty) {
        timeOrigin = DateTime.tryParse(timeText);
        if (timeOrigin == null) {
          throw const AssetUploadException('시간 0 형식이 올바르지 않습니다.');
        }
      }
      await locator<UploadAssetUseCase>().registerUploaded(
        uploadId: selected.uploadId,
        jobId: jobId,
        passId: passId,
        equipmentId: equipmentId,
        timeOrigin: timeOrigin,
        dataTypeId: dataTypeId,
        fallbackFileName: selected.fileName,
      );
      widget.onDone();
    } catch (error) {
      if (mounted) {
        setState(() => _error = error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Widget _field(String label, TextEditingController controller) {
    return InfoLabel(
      label: label,
      child: WaveformMaterialScope(
        child: TextField(
          controller: controller,
          style: const TextStyle(color: AppTheme.INK, fontSize: 13),
        ),
      ),
    );
  }

  Widget _compactLink({
    required String label,
    required VoidCallback? onPressed,
  }) {
    return HyperlinkButton(
      onPressed: onPressed,
      style: ButtonStyle(
        padding: WidgetStateProperty.all(
          const EdgeInsets.symmetric(horizontal: 2, vertical: 0),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          height: 1.25,
          color: onPressed == null
              ? AppTheme.STATUS_OFF
              : AppTheme.ACCENT_STEEL,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final canResume = selected.canResumeUpload;
    final canReregister = selected.canReregister;
    if (!canResume && !canReregister) {
      return const SizedBox.shrink();
    }
    if (widget.compact) {
      final links = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (canResume)
            _compactLink(
              label: '이어서 올리기',
              onPressed: _busy ? null : _didTapResume,
            ),
          if (canResume && canReregister) const SizedBox(width: 8),
          if (canReregister)
            _compactLink(
              label: '다시 등록하기',
              onPressed: _busy ? null : _didTapReregister,
            ),
          if (_busy) ...[
            const SizedBox(width: 4),
            const SizedBox(
              width: 11,
              height: 11,
              child: ProgressRing(strokeWidth: 1.2),
            ),
          ],
        ],
      );
      final tip = [
        if (_keptLabel.isNotEmpty) _keptLabel,
        if (_error.isNotEmpty) _error,
      ].join('\n');
      final fitted = FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerRight,
        child: links,
      );
      return Padding(
        padding: const EdgeInsets.only(right: 4),
        child: tip.isEmpty ? fitted : Tooltip(message: tip, child: fitted),
      );
    }
    final buttons = Row(
      children: [
        if (canResume)
          Button(
            onPressed: _busy ? null : _didTapResume,
            child: const Text('이어서 올리기'),
          ),
        if (canResume && canReregister) const SizedBox(width: 8),
        if (canReregister)
          Button(
            onPressed: _busy ? null : _didTapReregister,
            child: const Text('다시 등록하기'),
          ),
      ],
    );
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF3E424A)),
        borderRadius: BorderRadius.circular(4),
        color: AppTheme.SURFACE_RAISED.withValues(alpha: 0.65),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  [
                    selected.fileName.isEmpty ? '선택 여정' : selected.fileName,
                    if (_keptLabel.isNotEmpty) _keptLabel,
                    if (selected.createdByName.isNotEmpty)
                      selected.createdByName,
                  ].join(' · '),
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              if (_busy)
                const SizedBox(
                  width: 14,
                  height: 14,
                  child: ProgressRing(strokeWidth: 1.5),
                ),
            ],
          ),
          const SizedBox(height: 6),
          buttons,
          if (_error.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              _error,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.STATUS_ERROR,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
