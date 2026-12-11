import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../core/di/locator.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/catalog_lookup_table.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../screen_comment/screen_comment_binder.dart';
import 'labels_admin_view_model.dart';

class LabelsAdminScreen extends StatelessWidget {
  const LabelsAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenCommentBinder(
      screen: 'labels',
      takeContext: () => [
        {'t_ms': 0, 'screen': 'labels'},
      ],
      child: ChangeNotifierProvider(
        create: (_) => locator<LabelsAdminViewModel>()..load(),
        child: const _LabelsAdminBody(),
      ),
    );
  }
}

class _LabelsAdminBody extends StatelessWidget {
  const _LabelsAdminBody();

  Future<void> _didTapCreate(
    BuildContext context,
    LabelsAdminViewModel viewModel,
  ) async {
    final activeParents = [
      for (final row in viewModel.rows)
        if (!row.node.deprecated) row,
    ];
    await showDialog<void>(
      context: context,
      builder: (_) => _LabelEditDialog(
        title: '라벨 추가',
        parentOptions: activeParents,
        onSubmit: ({
          required name,
          required parentValueId,
          required description,
          required code,
          required unit,
          required deprecated,
        }) {
          return viewModel.createLabel(
            name: name,
            parentValueId: parentValueId,
            description: description,
            code: code,
            unit: unit,
          );
        },
      ),
    );
  }

  Future<void> _didTapEdit(
    BuildContext context,
    LabelsAdminViewModel viewModel,
    LabelNode target,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (_) => _LabelEditDialog(
        title: '라벨 수정 (#${target.valueId})',
        initial: target,
        parentOptions: const [],
        onSubmit: ({
          required name,
          required parentValueId,
          required description,
          required code,
          required unit,
          required deprecated,
        }) {
          return viewModel.updateLabel(
            valueId: target.valueId,
            name: name,
            description: description,
            code: target.code.isEmpty ? code : null,
            unit: unit != target.unit ? unit : null,
            deprecated: deprecated,
          );
        },
      ),
    );
  }

  Future<void> _didTapDeprecateSelected(
    BuildContext context,
    LabelsAdminViewModel viewModel,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => ContentDialog(
        title: const Text('선택한 라벨을 숨길까요?'),
        content: const Text('지우지 않고 숨김(deprecated) 상태로 바꿉니다.'),
        actions: [
          Button(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('숨김'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await viewModel.deprecateSelected();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LabelsAdminViewModel>();
    final singleTarget = viewModel.singleSelectedNode;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Button(
                onPressed: viewModel.isLoading || viewModel.isBusy
                    ? null
                    : viewModel.load,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(FluentIcons.refresh, size: 14),
                    SizedBox(width: 6),
                    Text('새로고침'),
                  ],
                ),
              ),
              FilledButton(
                onPressed: viewModel.isBusy
                    ? null
                    : () => _didTapCreate(context, viewModel),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(FluentIcons.add, size: 14),
                    SizedBox(width: 6),
                    Text('라벨 추가'),
                  ],
                ),
              ),
              Button(
                onPressed: viewModel.isBusy || singleTarget == null
                    ? null
                    : () => _didTapEdit(context, viewModel, singleTarget),
                child: const Text('선택 수정'),
              ),
              Button(
                onPressed: viewModel.isBusy || !viewModel.hasSelectedActive
                    ? null
                    : () => _didTapDeprecateSelected(context, viewModel),
                child: const Text('선택 숨김'),
              ),
              const SizedBox(width: 8),
              Checkbox(
                checked: viewModel.includeDeprecated,
                onChanged: viewModel.isLoading || viewModel.isBusy
                    ? null
                    : (value) =>
                          viewModel.toggleIncludeDeprecated(value == true),
                content: const Text('숨김 포함'),
              ),
              Text(
                '총 ${viewModel.rows.length}건'
                '${viewModel.selectedIds.isNotEmpty ? ' · 선택 ${viewModel.selectedIds.length}건' : ''}',
                style: const TextStyle(fontSize: 12, color: AppTheme.STATUS_OFF),
              ),
            ],
          ),
          if (viewModel.errorMessage.isNotEmpty) ...[
            const SizedBox(height: 10),
            InfoBar(
              title: const Text('오류'),
              content: Text(viewModel.errorMessage),
              severity: InfoBarSeverity.error,
            ),
          ],
          const SizedBox(height: 12),
          Expanded(
            child: viewModel.isLoading && viewModel.rows.isEmpty
                ? const Center(child: ProgressRing())
                : CatalogLookupTable(
                    headers: const [
                      'ID',
                      '이름',
                      '상위 라벨',
                      '코드',
                      '단위',
                      '설명',
                      '상태',
                      '작성자 / 수정자',
                    ],
                    columnFlexes: const [1, 3, 2, 2, 1, 3, 1, 2],
                    emptyTitle: '라벨이 없습니다.',
                    leadingHeader: Checkbox(
                      checked: viewModel.areAllSelected,
                      onChanged: viewModel.rows.isEmpty
                          ? null
                          : (_) => viewModel.toggleSelectAll(),
                    ),
                    leadingBuilder: (context, index) {
                      final node = viewModel.rows[index].node;
                      return Checkbox(
                        checked: viewModel.selectedIds.contains(node.valueId),
                        onChanged: (_) => viewModel.toggleSelect(node.valueId),
                      );
                    },
                    rows: [
                      for (final row in viewModel.rows)
                        [
                          row.node.valueId,
                          row.path,
                          viewModel.parentLabelName(row.node.parentValueId),
                          row.node.code.isEmpty ? '—' : row.node.code,
                          row.node.unit.isEmpty ? '—' : row.node.unit,
                          row.node.description.isEmpty
                              ? '—'
                              : row.node.description,
                          row.node.deprecated ? '숨김' : '사용',
                          '${authorDisplayLabel(row.node.createdByDisplayName)} / '
                              '${authorDisplayLabel(row.node.updatedByDisplayName)}',
                        ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _LabelEditDialog extends StatefulWidget {
  const _LabelEditDialog({
    required this.title,
    this.initial,
    required this.parentOptions,
    required this.onSubmit,
  });

  final String title;
  final LabelNode? initial;
  final List<({LabelNode node, String path})> parentOptions;
  final Future<String?> Function({
    required String name,
    required String parentValueId,
    required String description,
    required String code,
    required String unit,
    required bool deprecated,
  }) onSubmit;

  @override
  State<_LabelEditDialog> createState() => _LabelEditDialogState();
}

class _LabelEditDialogState extends State<_LabelEditDialog> {
  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _unitController;
  late final TextEditingController _descriptionController;
  String _parentValueId = '';
  bool _deprecated = false;
  bool _isSaving = false;
  String _errorText = '';

  bool get _isEdit => widget.initial != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameController = TextEditingController(text: initial?.name ?? '');
    _codeController = TextEditingController(text: initial?.code ?? '');
    _unitController = TextEditingController(text: initial?.unit ?? '');
    _descriptionController = TextEditingController(
      text: initial?.description ?? '',
    );
    _parentValueId = initial?.parentValueId ?? '';
    _deprecated = initial?.deprecated ?? false;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _unitController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _didTapSave() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      setState(() => _errorText = '라벨 이름을 입력하세요.');
      return;
    }
    setState(() {
      _isSaving = true;
      _errorText = '';
    });
    final error = await widget.onSubmit(
      name: name,
      parentValueId: _parentValueId,
      description: _descriptionController.text.trim(),
      code: _codeController.text.trim(),
      unit: _unitController.text.trim(),
      deprecated: _deprecated,
    );
    if (!mounted) {
      return;
    }
    if (error != null) {
      setState(() {
        _isSaving = false;
        _errorText = error;
      });
      return;
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final codeLocked = _isEdit && (widget.initial?.code.isNotEmpty ?? false);
    return ContentDialog(
      title: Text(widget.title),
      constraints: const BoxConstraints(maxWidth: 520),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InfoLabel(
            label: '이름 *',
            child: WaveformMaterialScope(
              child: TextField(
                controller: _nameController,
                enabled: !_isSaving,
                decoration: const InputDecoration(
                  hintText: '라벨 이름',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          ),
          if (!_isEdit) ...[
            const SizedBox(height: 10),
            InfoLabel(
              label: '상위 라벨 (선택)',
              child: ComboBox<String>(
                isExpanded: true,
                value: _parentValueId,
                items: [
                  const ComboBoxItem<String>(
                    value: '',
                    child: Text('없음 (최상위 분류)'),
                  ),
                  for (final item in widget.parentOptions)
                    ComboBoxItem<String>(
                      value: item.node.valueId,
                      child: Text(item.path, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: _isSaving
                    ? null
                    : (value) => setState(() => _parentValueId = value ?? ''),
              ),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: InfoLabel(
                  label: codeLocked
                      ? '코드 (변경 불가)'
                      : '코드 (영문·숫자·_, 선택)',
                  child: WaveformMaterialScope(
                    child: TextField(
                      controller: _codeController,
                      enabled: !_isSaving && !codeLocked,
                      decoration: const InputDecoration(
                        hintText: '예: NORMAL',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: InfoLabel(
                  label: '단위 (선택)',
                  child: WaveformMaterialScope(
                    child: TextField(
                      controller: _unitController,
                      enabled: !_isSaving,
                      decoration: const InputDecoration(
                        hintText: '예: mm, °C',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          InfoLabel(
            label: '설명 (선택)',
            child: WaveformMaterialScope(
              child: TextField(
                controller: _descriptionController,
                enabled: !_isSaving,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: '라벨 설명',
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
          ),
          if (_isEdit) ...[
            const SizedBox(height: 10),
            Checkbox(
              checked: _deprecated,
              onChanged: _isSaving
                  ? null
                  : (value) => setState(() => _deprecated = value == true),
              content: const Text('숨김 (deprecated)'),
            ),
          ],
          if (_errorText.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(_errorText, style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
        ],
      ),
      actions: [
        Button(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _didTapSave,
          child: Text(_isEdit ? '저장' : '추가'),
        ),
      ],
    );
  }
}
