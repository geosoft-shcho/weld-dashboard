import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/catalog_lookup_table.dart';
import '../../core/widgets/lookup_search_field.dart';
import '../../navigation/app_coordinator.dart';
import '../video_multimodal/screen_comment_list_view_model.dart';
import 'comment_origin_badge.dart';
import 'screen_comment_binder.dart';
import 'screen_comment_session.dart';

class CommentsAdminScreen extends StatelessWidget {
  const CommentsAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenCommentBinder(
      screen: 'comments',
      takeContext: () => [
        {'t_ms': 0, 'screen': 'comments'},
      ],
      child: const _CommentsAdminBody(),
    );
  }
}

class _CommentsAdminBody extends StatelessWidget {
  const _CommentsAdminBody();

  @override
  Widget build(BuildContext context) {
    final reloadCount = context.select<ScreenCommentSession, int>(
      (session) => session.listReloadToken,
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: _AllCommentsTablePane(reloadCount: reloadCount),
    );
  }
}

class _AllCommentsTablePane extends StatelessWidget {
  const _AllCommentsTablePane({required this.reloadCount});

  final int reloadCount;

  @override
  Widget build(BuildContext context) {
    const args = ScreenCommentListArgs(listAll: true);
    return ChangeNotifierProvider(
      key: const ValueKey<String>('comments-admin|listAll'),
      create: (_) =>
          locator<ScreenCommentListViewModel>(param1: args)..loadComments(),
      child: _AllCommentsTableBody(reloadCount: reloadCount),
    );
  }
}

class _AllCommentsTableBody extends StatefulWidget {
  const _AllCommentsTableBody({required this.reloadCount});

  final int reloadCount;

  @override
  State<_AllCommentsTableBody> createState() => _AllCommentsTableBodyState();
}

class _AllCommentsTableBodyState extends State<_AllCommentsTableBody> {
  final Set<String> _selectedIds = {};
  bool _isDeletingSelected = false;
  String _draftOrigin = '';
  String _draftLabelValueId = '';
  String _draftBodyQuery = '';
  String _draftAuthorQuery = '';
  List<({LabelNode node, String path})> _labelOptions = const [];

  @override
  void initState() {
    super.initState();
    _loadLabels();
  }

  @override
  void didUpdateWidget(covariant _AllCommentsTableBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reloadCount != widget.reloadCount) {
      _selectedIds.clear();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        context.read<ScreenCommentListViewModel>().loadComments();
      });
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
      setState(() {
        _labelOptions = [
          for (final item in flattenLabelNodes(nodes))
            if (!item.node.deprecated ||
                item.node.valueId == _draftLabelValueId)
              item,
        ];
      });
    } catch (_) {
      // 라벨 목록 실패 시에도 나머지 검색은 유지.
    }
  }

  void _didToggleSelected(String commentId, bool? checked) {
    setState(() {
      if (checked == true) {
        _selectedIds.add(commentId);
      } else {
        _selectedIds.remove(commentId);
      }
    });
  }

  void _didSetAllSelection(List<String> selectableIds, bool checked) {
    setState(() {
      if (checked) {
        _selectedIds.addAll(selectableIds);
      } else {
        _selectedIds.removeAll(selectableIds);
      }
    });
  }

  ScreenCommentOrigin? _originFromDraft(String value) {
    switch (value) {
      case 'manual':
        return ScreenCommentOrigin.manual;
      case 'auto':
        return ScreenCommentOrigin.auto;
      default:
        return null;
    }
  }

  Future<void> _didTapQuery() async {
    _selectedIds.clear();
    await context.read<ScreenCommentListViewModel>().applyListFilters(
      origin: _originFromDraft(_draftOrigin),
      bodyQuery: _draftBodyQuery,
      authorQuery: _draftAuthorQuery,
      labelValueIds: _draftLabelValueId.isEmpty
          ? const []
          : [_draftLabelValueId],
    );
  }

  Future<void> _didTapReset() async {
    setState(() {
      _draftOrigin = '';
      _draftLabelValueId = '';
      _draftBodyQuery = '';
      _draftAuthorQuery = '';
      _selectedIds.clear();
    });
    await context.read<ScreenCommentListViewModel>().clearListFilters();
  }

  Future<void> _didTapDeleteSelected(
    BuildContext context,
    ScreenCommentListViewModel viewModel,
    List<String> ids,
  ) async {
    if (ids.isEmpty || _isDeletingSelected) {
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => ContentDialog(
        title: Text('선택한 코멘트 ${ids.length}개를 지울까요?'),
        content: const Text('코멘트만 지웁니다. 녹화 파일은 남습니다.'),
        actions: [
          Button(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('지우기'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }
    setState(() {
      _isDeletingSelected = true;
    });
    try {
      await viewModel.deleteComments(commentIds: ids);
      if (!mounted) {
        return;
      }
      setState(() {
        _selectedIds.removeAll(ids);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isDeletingSelected = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final comments = viewModel.comments;
    final selectableIds = [
      for (final comment in comments)
        if (comment.commentId.isNotEmpty && !comment.isDeleted)
          comment.commentId,
    ];
    final selectedSelectableIds = [
      for (final id in selectableIds)
        if (_selectedIds.contains(id)) id,
    ];
    final bool? allChecked = selectableIds.isEmpty
        ? false
        : selectedSelectableIds.isEmpty
        ? false
        : selectedSelectableIds.length == selectableIds.length
        ? true
        : null;
    final labelSelected =
        _draftLabelValueId.isEmpty ||
        _labelOptions.any((item) => item.node.valueId == _draftLabelValueId);
    final labelComboValue = labelSelected ? _draftLabelValueId : '';

    return CatalogLookupFrame(
      filters: [
        InfoLabel(
          label: '출처',
          child: ComboBox<String>(
            value: _draftOrigin,
            items: const [
              ComboBoxItem(value: '', child: Text('전체')),
              ComboBoxItem(value: 'manual', child: Text('사람')),
              ComboBoxItem(value: 'auto', child: Text('오토 태깅')),
            ],
            onChanged: (value) {
              setState(() {
                _draftOrigin = value ?? '';
              });
            },
          ),
        ),
        InfoLabel(
          label: '라벨',
          child: SizedBox(
            width: 240,
            child: ComboBox<String>(
              isExpanded: true,
              value: labelComboValue,
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final item in _labelOptions)
                  ComboBoxItem(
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
                  _draftLabelValueId = value ?? '';
                });
              },
            ),
          ),
        ),
        InfoLabel(
          label: '본문',
          child: SizedBox(
            width: 200,
            child: LookupSearchField(
              value: _draftBodyQuery,
              hintText: '본문 · STT',
              onChanged: (value) {
                setState(() {
                  _draftBodyQuery = value;
                });
              },
              onSubmitted: (_) => _didTapQuery(),
            ),
          ),
        ),
        InfoLabel(
          label: '작성자',
          child: SizedBox(
            width: 180,
            child: LookupSearchField(
              value: _draftAuthorQuery,
              hintText: '이름 · 아이디',
              onChanged: (value) {
                setState(() {
                  _draftAuthorQuery = value;
                });
              },
              onSubmitted: (_) => _didTapQuery(),
            ),
          ),
        ),
      ],
      filterActions: CatalogLookupFilterActions(
        onQuery: _didTapQuery,
        onReset: _didTapReset,
      ),
      tableHeader: Row(
        children: [
          Text(
            '코멘트 관리 검색 결과 ${viewModel.totalCount}건',
            style: const TextStyle(fontSize: 12),
          ),
          const Spacer(),
          if (selectedSelectableIds.isNotEmpty)
            Button(
              onPressed: _isDeletingSelected
                  ? null
                  : () => _didTapDeleteSelected(
                        context,
                        viewModel,
                        selectedSelectableIds,
                      ),
              child: Text(
                '${selectedSelectableIds.length}개 삭제',
                style: const TextStyle(color: AppTheme.STATUS_ERROR),
              ),
            ),
        ],
      ),
      body: viewModel.isLoading && comments.isEmpty
          ? const Center(child: ProgressRing())
          : CatalogLookupTable(
              headers: const [
                'ID',
                '내용',
                '라벨',
                '답글',
                '화면',
                '작성자',
                '출처',
                '생성',
              ],
              columnFlexes: const [7, 24, 14, 6, 8, 9, 8, 12],
              leadingHeader: Checkbox(
                checked: allChecked,
                onChanged: selectableIds.isEmpty || _isDeletingSelected
                    ? null
                    : (value) =>
                          _didSetAllSelection(selectableIds, value == true),
              ),
              leadingBuilder: (context, index) {
                final comment = comments[index];
                final canSelect =
                    comment.commentId.isNotEmpty && !comment.isDeleted;
                return Checkbox(
                  checked: _selectedIds.contains(comment.commentId),
                  onChanged: !canSelect || _isDeletingSelected
                      ? null
                      : (value) =>
                            _didToggleSelected(comment.commentId, value),
                );
              },
              emptyTitle: '코멘트가 없습니다',
              isLoadingMore: viewModel.isLoadingMore,
              onNearEnd: viewModel.didScrollNearEnd,
              onRowTap: (index) => context
                  .read<AppCoordinator>()
                  .didTapOpenCommentDetail(comments[index].commentId),
              cellBuilder: (context, rowIndex, columnIndex) {
                final comment = comments[rowIndex];
                if (columnIndex == 2) {
                  return _labelPathCell(comment);
                }
                if (columnIndex != 6) {
                  return null;
                }
                final label = comment.originDisplayLabel;
                if (label.isEmpty) {
                  return null;
                }
                if (!comment.showsConfidence) {
                  return CommentOriginBadge(label: label);
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CommentOriginBadge(label: label),
                    const SizedBox(height: 2),
                    Text(
                      comment.confidenceDisplayLabel,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.INK.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                );
              },
              rows: [
                for (final comment in comments)
                  [
                    comment.commentId.isEmpty ? '—' : comment.commentId,
                    comment.displayBody,
                    '',
                    '${comment.replyCount}',
                    comment.contextScreen.isEmpty
                        ? '—'
                        : comment.contextScreen,
                    authorDisplayLabel(comment.displayAuthorLabel),
                    comment.originDisplayLabel.isEmpty
                        ? '—'
                        : comment.originDisplayLabel,
                    DashboardFormatters.dateTime(comment.createdAt),
                  ],
              ],
            ),
    );
  }
}

Widget _labelPathCell(ScreenComment comment) {
  final full = comment.labelPathDisplay;
  if (full.isNotEmpty) {
    final leaf = comment.labelPathLeaf;
    return Tooltip(
      message: full,
      child: Text(
        leaf,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 13),
      ),
    );
  }
  if (comment.labelValueId.isNotEmpty) {
    return Text(
      '#${comment.labelValueId}',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(fontSize: 13),
    );
  }
  return const Text('—', style: TextStyle(fontSize: 13));
}
