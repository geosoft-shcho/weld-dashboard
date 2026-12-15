import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/catalog_lookup_table.dart';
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

    return CatalogLookupFrame(
      filters: const [],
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
        headers: const ['ID', '내용', '답글', '화면', '작성자', '출처', '생성'],
        columnFlexes: const [7, 32, 6, 9, 10, 8, 12],
        leadingHeader: Checkbox(
          checked: allChecked,
          onChanged: selectableIds.isEmpty || _isDeletingSelected
              ? null
              : (value) => _didSetAllSelection(selectableIds, value == true),
        ),
        leadingBuilder: (context, index) {
          final comment = comments[index];
          final canSelect =
              comment.commentId.isNotEmpty && !comment.isDeleted;
          return Checkbox(
            checked: _selectedIds.contains(comment.commentId),
            onChanged: !canSelect || _isDeletingSelected
                ? null
                : (value) => _didToggleSelected(comment.commentId, value),
          );
        },
        emptyTitle: '코멘트가 없습니다',
        isLoadingMore: viewModel.isLoadingMore,
        onNearEnd: viewModel.didScrollNearEnd,
        onRowTap: (index) => context
            .read<AppCoordinator>()
            .didTapOpenCommentDetail(comments[index].commentId),
        cellBuilder: (context, rowIndex, columnIndex) {
          if (columnIndex != 5) {
            return null;
          }
          final comment = comments[rowIndex];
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
              '${comment.replyCount}',
              comment.contextScreen.isEmpty ? '—' : comment.contextScreen,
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
