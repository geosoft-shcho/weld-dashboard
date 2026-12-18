import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/catalog_lookup_table.dart';
import '../../core/widgets/lookup_search_field.dart';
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
    List<({LabelNode node, String path})> activeParents = const [];
    try {
      activeParents = await viewModel.loadParentOptions();
    } catch (_) {
      // 부모 목록 실패 시에도 루트 라벨 추가는 가능.
    }
    if (!context.mounted) {
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (_) => _LabelEditDialog(
        title: '라벨 추가',
        parentOptions: activeParents,
        onSubmit:
            ({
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
        onSubmit:
            ({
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

  Future<void> _didTapDeprecate(
    BuildContext context,
    LabelsAdminViewModel viewModel,
    LabelNode target,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => ContentDialog(
        title: Text('「${target.name}」을(를) 숨길까요?'),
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
      await viewModel.deprecateLabel(valueId: target.valueId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LabelsAdminViewModel>();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (viewModel.errorMessage.isNotEmpty) ...[
            InfoBar(
              title: const Text('오류'),
              content: Text(viewModel.errorMessage),
              severity: InfoBarSeverity.error,
            ),
            const SizedBox(height: 10),
          ],
          Expanded(
            child: CatalogLookupFrame(
              filters: [
                InfoLabel(
                  label: '검색',
                  child: SizedBox(
                    width: 260,
                    child: LookupSearchField(
                      value: viewModel.queryText,
                      hintText: '이름 · code · 경로',
                      onChanged: viewModel.didChangeQueryText,
                      onSubmitted: (_) => viewModel.didTapQuery(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Checkbox(
                    checked: viewModel.includeDeprecated,
                    onChanged: viewModel.isLoading || viewModel.isBusy
                        ? null
                        : (value) =>
                              viewModel.toggleIncludeDeprecated(value == true),
                    content: const Text('숨김 포함'),
                  ),
                ),
              ],
              filterActions: CatalogLookupFilterActions(
                onQuery: viewModel.didTapQuery,
                onReset: viewModel.didTapReset,
              ),
              tableHeader: LookupTableHeader(
                label: '라벨',
                count: viewModel.totalCount,
                actionText: '+ 라벨 추가',
                onAction: viewModel.isBusy
                    ? null
                    : () => _didTapCreate(context, viewModel),
              ),
              body: viewModel.isLoading && viewModel.items.isEmpty
                  ? const Center(child: ProgressRing())
                  : CatalogLookupTable(
                      headers: const [
                        'ID',
                        '경로',
                        '코드',
                        '단위',
                        '상태',
                        '작성자 / 수정자',
                      ],
                      columnFlexes: const [1, 5, 2, 1, 1, 2],
                      emptyTitle: '라벨이 없습니다.',
                      isLoadingMore: viewModel.isLoadingMore,
                      onNearEnd: viewModel.didScrollNearEnd,
                      actionsHeader: '동작',
                      actionsBuilder: (context, index) {
                        final node = viewModel.items[index];
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Button(
                              onPressed: viewModel.isBusy
                                  ? null
                                  : () => _didTapEdit(context, viewModel, node),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(FluentIcons.edit, size: 12),
                                  SizedBox(width: 6),
                                  Text('수정'),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Button(
                              onPressed: viewModel.isBusy || node.deprecated
                                  ? null
                                  : () => _didTapDeprecate(
                                      context,
                                      viewModel,
                                      node,
                                    ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(FluentIcons.hide, size: 12),
                                  SizedBox(width: 6),
                                  Text('숨김'),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                      rows: [
                        for (final node in viewModel.items)
                          [
                            node.valueId,
                            node.path.isEmpty
                                ? node.name
                                : node.path.join(' > '),
                            node.code.isEmpty ? '—' : node.code,
                            node.unit.isEmpty ? '—' : node.unit,
                            node.deprecated ? '숨김' : '사용',
                            '${authorDisplayLabel(node.createdByDisplayName)} / '
                                '${authorDisplayLabel(node.updatedByDisplayName)}',
                          ],
                      ],
                    ),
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
  })
  onSubmit;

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
                  label: codeLocked ? '코드 (변경 불가)' : '코드 (영문·숫자·_, 선택)',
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
