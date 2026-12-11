import 'package:flutter/material.dart';

import '../../../domain/entities/label_vocab.dart';
import '../themes/app_theme.dart';
import 'waveform_material_scope.dart';

/// 공통 2단 라벨·코멘트 입력 위젯:
/// 1줄 — 라벨 선택 드롭다운
/// 2줄 — 코멘트 입력 TextField + 등록 버튼
class LabelCommentComposer extends StatelessWidget {
  const LabelCommentComposer({
    super.key,
    required this.controller,
    required this.labelOptions,
    required this.selectedLabelValueId,
    required this.onLabelChanged,
    required this.onSubmit,
    this.onTextChanged,
    this.hintText = '답글 쓰기',
    this.submitLabel = '답글',
    this.enabled = true,
  });

  final TextEditingController controller;
  final List<({LabelNode node, String path})> labelOptions;
  final String selectedLabelValueId;
  final ValueChanged<String> onLabelChanged;
  final VoidCallback onSubmit;
  final ValueChanged<String>? onTextChanged;
  final String hintText;
  final String submitLabel;
  final bool enabled;

  static const Color _BORDER = Color(0xFF3E424A);

  InputDecoration _fieldDecoration(String hint) {
    return InputDecoration(
      isDense: true,
      hintText: hint,
      hintStyle: TextStyle(
        color: AppTheme.INK.withValues(alpha: 0.45),
        fontSize: 12,
      ),
      filled: true,
      fillColor: AppTheme.SURFACE,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: _BORDER),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: _BORDER),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(color: AppTheme.ACCENT_STEEL),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasSelected =
        selectedLabelValueId.isEmpty ||
        labelOptions.any((item) => item.node.valueId == selectedLabelValueId);
    final dropdownValue = hasSelected ? selectedLabelValueId : '';
    const fieldStyle = TextStyle(color: AppTheme.INK, fontSize: 12);

    return WaveformMaterialScope(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            key: ValueKey(dropdownValue),
            initialValue: dropdownValue,
            isExpanded: true,
            dropdownColor: AppTheme.SURFACE_RAISED,
            style: fieldStyle,
            decoration: _fieldDecoration('라벨 선택 (선택 안 함)'),
            items: [
              const DropdownMenuItem<String>(
                value: '',
                child: Text('라벨 선택 안 함', overflow: TextOverflow.ellipsis),
              ),
              for (final item in labelOptions)
                DropdownMenuItem<String>(
                  value: item.node.valueId,
                  child: Text(item.path, overflow: TextOverflow.ellipsis),
                ),
            ],
            onChanged: !enabled
                ? null
                : (value) => onLabelChanged(value ?? ''),
          ),
          const SizedBox(height: 4),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    enabled: enabled,
                    style: fieldStyle,
                    cursorColor: AppTheme.ACCENT_STEEL,
                    decoration: _fieldDecoration(hintText),
                    onChanged: onTextChanged,
                    onSubmitted: (_) => onSubmit(),
                  ),
                ),
                const SizedBox(width: 4),
                TextButton(
                  onPressed: !enabled ? null : onSubmit,
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.WHITE,
                    backgroundColor: AppTheme.ACCENT_STEEL,
                    disabledForegroundColor: AppTheme.INK.withValues(
                      alpha: 0.4,
                    ),
                    disabledBackgroundColor: AppTheme.SURFACE_RAISED,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    minimumSize: const Size(52, 0),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  child: Text(
                    submitLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
