import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/screen_comment.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/lookup_detail_scaffold.dart';
import '../../navigation/app_coordinator.dart';
import '../video_multimodal/screen_comment_list_view_model.dart';
import 'comment_origin_badge.dart';
import 'edit_screen_comment_dialog.dart';
import 'screen_comment_binder.dart';

class CommentDetailScreen extends StatelessWidget {
  const CommentDetailScreen({super.key, required this.commentId});

  final String commentId;

  @override
  Widget build(BuildContext context) {
    final args = ScreenCommentListArgs(commentId: commentId);
    return ScreenCommentBinder(
      screen: 'comments',
      takeContext: () => [
        {'t_ms': 0, 'screen': 'comments'},
      ],
      child: ChangeNotifierProvider(
        create: (_) => locator<ScreenCommentListViewModel>(param1: args),
        child: _CommentDetailBody(commentId: commentId),
      ),
    );
  }
}

class _CommentDetailBody extends StatefulWidget {
  const _CommentDetailBody({required this.commentId});

  final String commentId;

  @override
  State<_CommentDetailBody> createState() => _CommentDetailBodyState();
}

class _CommentDetailBodyState extends State<_CommentDetailBody> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _loadAll();
    });
  }

  Future<void> _loadAll() async {
    final viewModel = context.read<ScreenCommentListViewModel>();
    await viewModel.loadComment(commentId: widget.commentId);
    final parent = _findParent(viewModel.comments);
    if (parent != null && parent.replyCount > 0) {
      await viewModel.loadReplies(parentCommentId: widget.commentId);
    }
    if (!mounted) {
      return;
    }
    setState(() {
      _isLoading = false;
    });
  }

  ScreenComment? _findParent(List<ScreenComment> comments) {
    for (final comment in comments) {
      if (comment.commentId == widget.commentId) {
        return comment;
      }
    }
    return null;
  }

  Future<void> _didTapEditParent(ScreenComment parent) async {
    final edited = await showEditScreenCommentDialog(
      context,
      parent,
      allowLabel: true,
    );
    if (edited == null || !mounted) {
      return;
    }
    final failure = await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: parent.commentId,
      body: edited.body,
      labelValueIds: edited.labelValueIds,
      authorAccountId: edited.authorAccountId,
      isAutoOrigin: parent.isAutoOrigin,
      isSttInProgress: parent.isSttInProgress,
    );
    if (failure != null && mounted) {
      await showScreenCommentUpdateFailureDialog(context, failure);
    }
  }

  Future<void> _didTapDeleteParent(ScreenComment parent) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => ContentDialog(
        title: const Text('코멘트를 지울까요?'),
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
    final viewModel = context.read<ScreenCommentListViewModel>();
    await viewModel.deleteComment(commentId: parent.commentId);
  }

  Future<void> _didTapAddReply() async {
    final composed = await showComposeReplyDialog(
      context,
      contextHint: '코멘트 #${widget.commentId}에 답글',
    );
    if (composed == null || !mounted) {
      return;
    }
    await context.read<ScreenCommentListViewModel>().createReply(
      parentCommentId: widget.commentId,
      body: composed.body,
      labelValueIds: composed.labelValueIds,
      authorAccountId: composed.authorAccountId ?? '',
    );
  }

  Future<void> _didTapEditReply(ScreenComment reply) async {
    final edited = await showEditScreenCommentDialog(
      context,
      reply,
      allowLabel: true,
    );
    if (edited == null || !mounted) {
      return;
    }
    final failure = await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: reply.commentId,
      body: edited.body,
      parentCommentId: widget.commentId,
      labelValueIds: edited.labelValueIds,
      authorAccountId: edited.authorAccountId,
      isAutoOrigin: reply.isAutoOrigin,
      isSttInProgress: reply.isSttInProgress,
    );
    if (failure != null && mounted) {
      await showScreenCommentUpdateFailureDialog(context, failure);
    }
  }

  Future<void> _didTapDeleteReply(ScreenComment reply) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => ContentDialog(
        title: const Text('답글을 지울까요?'),
        content: const Text('선택한 답글만 지웁니다.'),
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
    await context.read<ScreenCommentListViewModel>().deleteComment(
      commentId: reply.commentId,
      parentCommentId: widget.commentId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final coordinator = context.read<AppCoordinator>();
    final parent = _findParent(viewModel.comments);
    final replies = viewModel.repliesFor(widget.commentId);
    final isParentBusy = viewModel.isBusy(widget.commentId);
    final parentFailure = viewModel.failureText(widget.commentId);
    final assetId = parent?.contextMediaAssetId ?? '';

    return LookupDetailScaffold(
      title: '코멘트 상세 ${widget.commentId}',
      subtitle: '',
      onBack: coordinator.didTapBackFromLookupDetail,
      actions: [
        if (parent != null) ...[
          Button(
            onPressed: isParentBusy || parent.isDeleted
                ? null
                : () => _didTapEditParent(parent),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(FluentIcons.edit, size: 12),
                SizedBox(width: 6),
                Text('수정'),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Button(
            onPressed: isParentBusy || parent.isDeleted
                ? null
                : () => _didTapDeleteParent(parent),
            style: ButtonStyle(
              backgroundColor: WidgetStateProperty.all(AppTheme.STATUS_ERROR),
            ),
            child: const Text('지우기'),
          ),
          if (assetId.isNotEmpty) ...[
            const SizedBox(width: 8),
            Button(
              onPressed: () => coordinator.didTapOpenAssetDetail(assetId),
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
        ],
      ],
      body: _isLoading
          ? const Center(child: ProgressRing())
          : ListView(
              children: [
                _ParentCommentSection(
                  commentId: widget.commentId,
                  parent: parent,
                  onOpenAsset: coordinator.didTapOpenAssetDetail,
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.only(left: 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Text(
                            '답글 ${replies.length}개',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          Button(
                            onPressed: isParentBusy ? null : _didTapAddReply,
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(FluentIcons.comment_add, size: 12),
                                SizedBox(width: 6),
                                Text('답글 쓰기', style: TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      if (replies.isEmpty)
                        DecoratedBox(
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF3E424A)),
                            borderRadius: BorderRadius.circular(4),
                            color: AppTheme.SURFACE,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(12),
                            child: Text(
                              '답글이 없습니다.',
                              style: TextStyle(fontSize: 12),
                            ),
                          ),
                        )
                      else
                        for (final reply in replies)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: _ReplyRow(
                              reply: reply,
                              labelName: reply.labelLeafsDisplay,
                              isBusy: viewModel.isBusy(reply.commentId),
                              failureText: viewModel.failureText(
                                reply.commentId,
                              ),
                              onEdit: () => _didTapEditReply(reply),
                              onDelete: () => _didTapDeleteReply(reply),
                            ),
                          ),
                      if (parentFailure.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          parentFailure,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.STATUS_ERROR,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _ParentCommentSection extends StatelessWidget {
  const _ParentCommentSection({
    required this.commentId,
    required this.parent,
    required this.onOpenAsset,
  });

  final String commentId;
  final ScreenComment? parent;
  final void Function(String assetId) onOpenAsset;

  @override
  Widget build(BuildContext context) {
    final comment = parent;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.SURFACE_RAISED,
        border: Border.all(color: const Color(0xFF3E424A)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: comment == null
            ? Text(
                '코멘트(ID $commentId)를 찾지 못했습니다.',
                style: const TextStyle(fontSize: 13),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (comment.title.isNotEmpty && !comment.isDeleted) ...[
                    Text(
                      comment.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.INK,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          comment.displayBody,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: comment.isDeleted
                                ? AppTheme.INK.withValues(alpha: 0.55)
                                : AppTheme.INK,
                          ),
                        ),
                      ),
                      if (comment.isDeleted) ...[
                        const SizedBox(width: 8),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppTheme.STATUS_ERROR.withValues(
                              alpha: 0.14,
                            ),
                            border: Border.all(
                              color: AppTheme.STATUS_ERROR.withValues(
                                alpha: 0.5,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            child: Text(
                              '삭제됨',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.STATUS_ERROR,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 24,
                    runSpacing: 8,
                    children: [
                      _MetaItem(label: '코멘트 ID', value: comment.commentId),
                      if (comment.jobId.isNotEmpty)
                        _MetaItem(label: '작업 ID', value: comment.jobId),
                      if (comment.passId.isNotEmpty)
                        _MetaItem(label: '패스 ID', value: comment.passId),
                      if (comment.contextScreen.isNotEmpty)
                        _MetaItem(label: '화면', value: comment.contextScreen),
                      if (comment.playClipId.isNotEmpty)
                        _MetaItem(label: '클립 ID', value: comment.playClipId),
                      if (comment.playheadNs != null)
                        _MetaItem(
                          label: '시점',
                          value: _formatNs(comment.playheadNs!),
                        ),
                      if (comment.contextMediaAssetId.isNotEmpty)
                        _MetaItem(
                          label: '파일 ID',
                          value: comment.contextMediaAssetId,
                        ),
                      _MetaItem(
                        label: '작성자',
                        value: authorDisplayLabel(comment.displayAuthorLabel),
                      ),
                      _MetaItem(
                        label: '수정자',
                        value: authorDisplayLabel(comment.updatedByDisplayName),
                      ),
                      if (comment.originDisplayLabel.isNotEmpty)
                        SizedBox(
                          width: 190,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '출처',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.INK.withValues(alpha: 0.58),
                                ),
                              ),
                              const SizedBox(height: 2),
                              CommentOriginBadge(
                                label: comment.originDisplayLabel,
                              ),
                            ],
                          ),
                        ),
                      if (comment.showsConfidence)
                        _MetaItem(
                          label: '신뢰도',
                          value: '${(comment.confidence! * 100).round()}%',
                        ),
                      if (comment.startedAt != null)
                        _MetaItem(
                          label: '시작 시각',
                          value: DashboardFormatters.dateTime(
                            comment.startedAt,
                          ),
                        ),
                      _MetaItem(
                        label: '생성 시각',
                        value: DashboardFormatters.dateTime(comment.createdAt),
                      ),
                      if (comment.updatedAt != null)
                        _MetaItem(
                          label: '수정 시각',
                          value: DashboardFormatters.dateTime(
                            comment.updatedAt,
                          ),
                        ),
                      if (comment.deletedAt != null)
                        _MetaItem(
                          label: '삭제 시각',
                          value: DashboardFormatters.dateTime(
                            comment.deletedAt,
                          ),
                          valueColor: AppTheme.STATUS_ERROR,
                        ),
                      Tooltip(
                        message: comment.labelPathsDisplay,
                        child: _MetaItem(
                          label: '라벨',
                          value: comment.labelLeafsDisplay,
                        ),
                      ),
                      _MetaItem(label: '답글 수', value: '${comment.replyCount}개'),
                      if (comment.sttLabel.isNotEmpty &&
                          comment.sttLabel != '없음')
                        _MetaItem(label: 'STT', value: comment.sttLabel),
                    ],
                  ),
                  if (_hasRelatedAssets(comment)) ...[
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 10),
                    Text(
                      '관련 파일',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.INK.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _buildRelatedAssetButtons(comment),
                    ),
                  ],
                  if (comment.targets.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 10),
                    Text(
                      '대상 (${comment.targets.length})',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.INK.withValues(alpha: 0.78),
                      ),
                    ),
                    const SizedBox(height: 6),
                    for (final target in comment.targets)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: _TargetRow(
                          target: target,
                          fallbackJobId: comment.jobId,
                        ),
                      ),
                  ],
                ],
              ),
      ),
    );
  }

  bool _hasRelatedAssets(ScreenComment comment) {
    return comment.sources.any((source) => source.assetId.isNotEmpty) ||
        comment.contextMediaAssetId.isNotEmpty;
  }

  List<Widget> _buildRelatedAssetButtons(ScreenComment comment) {
    final buttons = <Widget>[];
    final shownIds = <String>{};
    void addAsset({
      required String assetId,
      required String label,
      required IconData icon,
    }) {
      if (assetId.isEmpty || !shownIds.add(assetId)) {
        return;
      }
      buttons.add(
        Button(
          onPressed: () => onOpenAsset(assetId),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 12),
              const SizedBox(width: 6),
              Text('$label #$assetId'),
            ],
          ),
        ),
      );
    }

    for (final source in comment.sources) {
      switch (source.kind) {
        case ScreenCommentSourceKind.audio:
          addAsset(
            assetId: source.assetId,
            label: '음성',
            icon: FluentIcons.microphone,
          );
        case ScreenCommentSourceKind.video:
          addAsset(
            assetId: source.assetId,
            label: '영상',
            icon: FluentIcons.video,
          );
        case ScreenCommentSourceKind.stt:
          addAsset(
            assetId: source.assetId,
            label: '자막',
            icon: FluentIcons.closed_caption,
          );
      }
    }
    addAsset(
      assetId: comment.contextMediaAssetId,
      label: '대상 파일',
      icon: FluentIcons.open_file,
    );
    return buttons;
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.label, required this.value, this.valueColor});

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: AppTheme.INK.withValues(alpha: 0.58),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value.isEmpty ? '—' : value,
            style: TextStyle(fontSize: 12.5, color: valueColor ?? AppTheme.INK),
          ),
        ],
      ),
    );
  }
}

class _TargetRow extends StatelessWidget {
  const _TargetRow({required this.target, this.fallbackJobId = ''});

  final ScreenCommentTarget target;
  final String fallbackJobId;

  @override
  Widget build(BuildContext context) {
    final parts = <String>[
      _targetKindLabel(target.kind),
      if (target.jobId.isNotEmpty) '작업 ${target.jobId}',
      if (target.assetId.isNotEmpty) '파일 ${target.assetId}',
      if (target.clipId.isNotEmpty) '클립 ${target.clipId}',
      if (target.passId.isNotEmpty) '패스 ${target.passId}',
      if (target.commentId.isNotEmpty) '코멘트 ${target.commentId}',
      if (target.startNs != null) _formatRange(target.startNs!, target.endNs),
      if (target.locator.isNotEmpty) _formatLocator(target.locator),
    ];
    final coordinator = context.read<AppCoordinator>();
    final canOpenClip =
        target.clipId.isNotEmpty &&
        coordinator.canAccessVideoMultimodal &&
        (target.jobId.isNotEmpty || fallbackJobId.isNotEmpty);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.SURFACE,
        border: Border.all(color: const Color(0xFF3E424A)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                parts.join(' · '),
                style: const TextStyle(fontSize: 12),
              ),
            ),
            if (target.assetId.isNotEmpty) ...[
              const SizedBox(width: 8),
              Button(
                onPressed: () =>
                    coordinator.didTapOpenAssetDetail(target.assetId),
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
            if (canOpenClip) ...[
              const SizedBox(width: 8),
              Button(
                onPressed: () {
                  final jobId = target.jobId.isNotEmpty
                      ? target.jobId
                      : fallbackJobId;
                  coordinator.didTapOpenVideoMultimodal(
                    context,
                    jobId: jobId,
                    focusClipId: target.clipId,
                  );
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(FluentIcons.video, size: 12),
                    SizedBox(width: 6),
                    Text('클립 보기'),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

String _targetKindLabel(ScreenCommentTargetKind kind) {
  switch (kind) {
    case ScreenCommentTargetKind.asset:
      return '파일';
    case ScreenCommentTargetKind.timeline:
      return '타임라인';
    case ScreenCommentTargetKind.clipId:
      return '클립';
    case ScreenCommentTargetKind.clipRange:
      return '클립 구간';
    case ScreenCommentTargetKind.inspection:
      return '검사';
    case ScreenCommentTargetKind.job:
      return '작업';
    case ScreenCommentTargetKind.passId:
      return '패스';
    case ScreenCommentTargetKind.commentId:
      return '코멘트';
  }
}

String _formatNs(int ns) {
  final seconds = ns / 1e9;
  return '${seconds.toStringAsFixed(3)}s';
}

String _formatRange(int startNs, int? endNs) {
  if (endNs == null || endNs == startNs) {
    return '시점 ${_formatNs(startNs)}';
  }
  return '구간 ${_formatNs(startNs)} ~ ${_formatNs(endNs)}';
}

String _formatLocator(Map<String, Object?> locator) {
  final x = locator['x'];
  final y = locator['y'];
  final w = locator['width'];
  final h = locator['height'];
  if (x is num && y is num && w is num && h is num) {
    return '영역 (${x.toStringAsFixed(2)}, ${y.toStringAsFixed(2)}, '
        '${w.toStringAsFixed(2)}×${h.toStringAsFixed(2)})';
  }
  return '위치 ${locator.entries.map((e) => '${e.key}=${e.value}').join(', ')}';
}

class _ReplyRow extends StatelessWidget {
  const _ReplyRow({
    required this.reply,
    required this.labelName,
    required this.isBusy,
    required this.failureText,
    required this.onEdit,
    required this.onDelete,
  });

  final ScreenComment reply;
  final String labelName;
  final bool isBusy;
  final String failureText;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.INK.withValues(alpha: 0.7),
                        ),
                        children: [
                          TextSpan(
                            text:
                                '${authorDisplayLabel(reply.displayAuthorLabel)} · ${DashboardFormatters.dateTime(reply.createdAt)}',
                          ),
                          if (labelName.isNotEmpty)
                            TextSpan(
                              text: ' · $labelName',
                              style: const TextStyle(
                                color: AppTheme.ACCENT_STEEL,
                              ),
                            ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reply.displayBody,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (!reply.isDeleted) ...[
                const SizedBox(width: 8),
                Button(
                  onPressed: isBusy ? null : onEdit,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(FluentIcons.edit, size: 12),
                      SizedBox(width: 6),
                      Text('수정', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Button(
                  onPressed: isBusy ? null : onDelete,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        FluentIcons.delete,
                        size: 12,
                        color: AppTheme.STATUS_ERROR,
                      ),
                      SizedBox(width: 6),
                      Text(
                        '삭제',
                        style: TextStyle(
                          color: AppTheme.STATUS_ERROR,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          if (failureText.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              failureText,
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
