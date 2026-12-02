import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/screen_comment.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/catalog_lookup_table.dart';
import '../../navigation/app_coordinator.dart';
import '../video_multimodal/screen_comment_list_view_model.dart';
import 'edit_screen_comment_dialog.dart';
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
  @override
  void didUpdateWidget(covariant _AllCommentsTableBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reloadCount != widget.reloadCount) {
      context.read<ScreenCommentListViewModel>().loadComments();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final comments = viewModel.comments;
    return CatalogLookupFrame(
      filters: const [],
      tableHeader: Text(
        '코멘트 검색 결과 ${comments.length}건',
        style: const TextStyle(fontSize: 12),
      ),
      body: CatalogLookupTable(
        headers: const ['ID', '내용', '화면', '파일 ID', '작성자', '생성'],
        columnFlexes: const [8, 36, 8, 10, 10, 12],
        emptyTitle: '코멘트가 없습니다',
        rows: [
          for (final comment in comments)
            [
              comment.commentId.isEmpty ? '—' : comment.commentId,
              comment.body.trim().isEmpty ? '(내용 없음)' : comment.body.trim(),
              comment.contextScreen.isEmpty ? '—' : comment.contextScreen,
              comment.contextMediaAssetId.isEmpty
                  ? '—'
                  : comment.contextMediaAssetId,
              authorDisplayLabel(comment.createdByDisplayName),
              DashboardFormatters.dateTime(comment.createdAt),
            ],
        ],
        actionsHeader: '동작',
        actionsBuilder: (context, index) {
          final comment = comments[index];
          final assetId = comment.contextMediaAssetId;
          final isBusy = viewModel.isBusy(comment.commentId);
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Button(
                onPressed: isBusy
                    ? null
                    : () => _didTapEdit(context, viewModel, comment),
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
                onPressed: assetId.isEmpty
                    ? null
                    : () => context
                          .read<AppCoordinator>()
                          .didTapOpenAssetDetail(assetId),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(FluentIcons.open_file, size: 12),
                    SizedBox(width: 6),
                    Text('파일 상세'),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _didTapEdit(
    BuildContext context,
    ScreenCommentListViewModel viewModel,
    ScreenComment comment,
  ) async {
    final body = await showEditScreenCommentDialog(context, comment);
    if (body == null || !context.mounted) {
      return;
    }
    await viewModel.updateBody(commentId: comment.commentId, body: body);
  }
}
