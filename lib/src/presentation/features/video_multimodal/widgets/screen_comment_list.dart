import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../../domain/entities/label_vocab.dart';
import '../../../../domain/entities/screen_comment.dart';
import '../../../../domain/timeline_time.dart';
import '../../../core/di/locator.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/widgets/author_display.dart';
import '../../../navigation/app_coordinator.dart';
import '../../screen_comment/comment_origin_badge.dart';
import '../../screen_comment/edit_screen_comment_dialog.dart';
import '../screen_comment_list_view_model.dart';

class ScreenCommentList extends StatelessWidget {
  const ScreenCommentList({
    super.key,
    required this.reloadCount,
    this.jobId = '',
    this.assetId = '',
    this.commentId = '',
    this.listAll = false,
    this.onTimeline = false,
    this.includePlacements = false,
    this.selectedCommentId = '',
    this.labelRoots = const [],
    this.onPlay,
    this.onSelect,
  });

  final String jobId;
  final String assetId;
  final String commentId;
  final bool listAll;
  final bool onTimeline;
  final bool includePlacements;
  final int reloadCount;
  final String selectedCommentId;
  final List<LabelNode> labelRoots;
  final void Function(ScreenComment comment)? onPlay;
  final void Function(ScreenComment comment)? onSelect;

  @override
  Widget build(BuildContext context) {
    final args = ScreenCommentListArgs(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
      listAll: listAll,
      onTimeline: onTimeline,
      includePlacements: includePlacements,
    );
    return ChangeNotifierProvider(
      key: ValueKey<String>(
        '${args.listAll}|${args.jobId}|${args.assetId}|${args.commentId}|'
        '${args.onTimeline}|${args.includePlacements}',
      ),
      create: (_) =>
          locator<ScreenCommentListViewModel>(param1: args)..loadComments(),
      child: _ScreenCommentListBody(
        reloadCount: reloadCount,
        selectedCommentId: selectedCommentId,
        labelRoots: labelRoots,
        onPlay: onPlay,
        onSelect: onSelect,
      ),
    );
  }
}

class _ScreenCommentListBody extends StatefulWidget {
  const _ScreenCommentListBody({
    required this.reloadCount,
    this.selectedCommentId = '',
    this.labelRoots = const [],
    this.onPlay,
    this.onSelect,
  });

  final int reloadCount;
  final String selectedCommentId;
  final List<LabelNode> labelRoots;
  final void Function(ScreenComment comment)? onPlay;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_ScreenCommentListBody> createState() => _ScreenCommentListBodyState();
}

class _ScreenCommentListBodyState extends State<_ScreenCommentListBody> {
  @override
  void didUpdateWidget(covariant _ScreenCommentListBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reloadCount != widget.reloadCount) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        context.read<ScreenCommentListViewModel>().loadComments();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final comments = viewModel.comments;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (viewModel.isLoading) const ProgressBar(),
        Expanded(
          child: comments.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(6),
                  child: Text(
                    viewModel.isLoading ? '불러오는 중…' : '코멘트 없음',
                    style: const TextStyle(fontSize: 12),
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(6),
                  itemCount: comments.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final comment = comments[index];
                    return _ScreenCommentTile(
                      key: ValueKey<String>(
                        '${comment.commentId}|${widget.selectedCommentId}',
                      ),
                      comment: comment,
                      failureText: viewModel.failureText(comment.commentId),
                      isBusy: viewModel.isBusy(comment.commentId),
                      isSelected: comment.commentId == widget.selectedCommentId,
                      labelRoots: widget.labelRoots,
                      onPlay: widget.onPlay,
                      onSelect: widget.onSelect,
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _ScreenCommentTile extends StatefulWidget {
  const _ScreenCommentTile({
    super.key,
    required this.comment,
    required this.failureText,
    required this.isBusy,
    this.isSelected = false,
    this.labelRoots = const [],
    this.onPlay,
    this.onSelect,
  });

  final ScreenComment comment;
  final String failureText;
  final bool isBusy;
  final bool isSelected;
  final List<LabelNode> labelRoots;
  final void Function(ScreenComment comment)? onPlay;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_ScreenCommentTile> createState() => _ScreenCommentTileState();
}

class _ScreenCommentTileState extends State<_ScreenCommentTile> {
  Future<void> _didTapReply() async {
    final composed = await showComposeReplyDialog(
      _fluentDialogContext(context),
      contextHint: '코멘트 #${widget.comment.commentId}에 답글',
    );
    if (composed == null || !mounted) {
      return;
    }
    await context.read<ScreenCommentListViewModel>().createReply(
      parentCommentId: widget.comment.commentId,
      body: composed.body,
      labelValueIds: composed.labelValueIds,
      authorAccountId: composed.authorAccountId ?? '',
    );
  }

  Future<void> _didExpandReplies() async {
    await context.read<ScreenCommentListViewModel>().loadReplies(
      parentCommentId: widget.comment.commentId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final title = widget.comment.displayTitle;
    final isDeleted = widget.comment.isDeleted;
    final status = widget.comment.sttLabel;
    final statusMessage = widget.comment.sttMessage.isEmpty
        ? status
        : widget.comment.sttMessage;
    final color = _statusColor(status);
    final hasTargetClip = widget.comment.targets.any(
      (t) => t.clipId.isNotEmpty,
    );
    final canPlay = widget.onPlay != null && hasTargetClip;
    final replies = viewModel.repliesFor(widget.comment.commentId);
    final commentLabelName = widget.comment.labelLeafsDisplay;
    final locationParts = _locationParts(widget.comment);
    final tile = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: IconButton(
            icon: DecoratedBox(
              decoration: BoxDecoration(
                color: (canPlay ? AppTheme.ACCENT_STEEL : AppTheme.STATUS_OFF)
                    .withValues(alpha: 0.18),
                shape: BoxShape.circle,
              ),
              child: SizedBox(
                width: 24,
                height: 24,
                child: Icon(
                  FluentIcons.play,
                  size: 12,
                  color: canPlay ? AppTheme.ACCENT_STEEL : AppTheme.STATUS_OFF,
                ),
              ),
            ),
            onPressed: canPlay && !widget.isBusy
                ? () => widget.onPlay!(widget.comment)
                : null,
          ),
        ),
        Expanded(
          child: Expander(
            initiallyExpanded: widget.isSelected,
            onStateChanged: (expanded) {
              if (expanded) {
                widget.onSelect?.call(widget.comment);
                if (widget.comment.replyCount > 0) {
                  _didExpandReplies();
                }
              }
            },
            header: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontStyle: isDeleted
                          ? FontStyle.italic
                          : FontStyle.normal,
                      fontWeight: widget.isSelected
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
                if (widget.comment.originDisplayLabel.isNotEmpty) ...[
                  const SizedBox(width: 6),
                  CommentOriginBadge(
                    label: widget.comment.originDisplayLabel,
                  ),
                ],
                if (widget.comment.showsConfidence) ...[
                  const SizedBox(width: 6),
                  Text(
                    widget.comment.confidenceDisplayLabel,
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.INK.withValues(alpha: 0.7),
                    ),
                  ),
                ],
                if (widget.comment.replyCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: Text(
                      '답글 ${widget.comment.replyCount}',
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
              ],
            ),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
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
                            '작성자 ${authorDisplayLabel(widget.comment.displayAuthorLabel)} · 수정자 ${authorDisplayLabel(widget.comment.updatedByDisplayName)}',
                      ),
                      if (commentLabelName.isNotEmpty)
                        TextSpan(
                          text: ' · $commentLabelName',
                          style: const TextStyle(
                            color: AppTheme.ACCENT_STEEL,
                          ),
                        ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (locationParts.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    locationParts.join(' · '),
                    style: TextStyle(
                      fontSize: 11,
                      color: AppTheme.INK.withValues(alpha: 0.7),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 8),
                Row(
                  children: [
                    Button(
                      onPressed: () {
                        Provider.of<AppCoordinator?>(
                          context,
                          listen: false,
                        )?.didTapOpenCommentDetail(widget.comment.commentId);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(FluentIcons.open_in_new_window, size: 11),
                          const SizedBox(width: 4),
                          Text(
                            '코멘트 #${widget.comment.commentId}',
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (_hasRelatedAssets(widget.comment)) ...[
                  const SizedBox(height: 8),
                  const Text(
                    '관련 파일',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _buildRelatedAssetButtons(
                      context,
                      widget.comment,
                    ),
                  ),
                ],
                if (widget.comment.body.isNotEmpty && !isDeleted) ...[
                  const SizedBox(height: 8),
                  const Text(
                    '본문',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.comment.body,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
                const SizedBox(height: 8),
                const Text(
                  'STT 상태',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  statusMessage,
                  style: TextStyle(color: color, fontSize: 13),
                ),
                if (widget.failureText.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    widget.failureText,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppTheme.STATUS_ERROR,
                    ),
                  ),
                ],
                if (replies.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  const Text(
                    '답글',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  for (final reply in replies)
                    _buildReplyRow(viewModel, reply),
                ],
                const SizedBox(height: 8),
                Button(
                  onPressed: widget.isBusy ? null : _didTapReply,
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
          ),
        ),
      ],
    );
    if (!widget.isSelected) {
      return tile;
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.ACCENT_STEEL.withValues(alpha: 0.12),
        border: Border.all(color: AppTheme.ACCENT_STEEL),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(padding: const EdgeInsets.all(4), child: tile),
    );
  }

  Widget _buildReplyRow(
    ScreenCommentListViewModel viewModel,
    ScreenComment reply,
  ) {
    final labelName = reply.labelLeafsDisplay;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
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
                  style: const TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
          if (!reply.isDeleted) ...[
            Tooltip(
              message: '답글 수정',
              child: IconButton(
                icon: const Icon(FluentIcons.edit, size: 12),
                onPressed: viewModel.isBusy(reply.commentId)
                    ? null
                    : () => _didTapEditReply(reply),
              ),
            ),
            Tooltip(
              message: '답글 삭제',
              child: IconButton(
                icon: const Icon(
                  FluentIcons.delete,
                  size: 12,
                  color: AppTheme.STATUS_ERROR,
                ),
                onPressed: viewModel.isBusy(reply.commentId)
                    ? null
                    : () => _didTapDeleteReply(reply),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _didTapEditReply(ScreenComment reply) async {
    final edited = await showEditScreenCommentDialog(
      _fluentDialogContext(context),
      reply,
      allowLabel: true,
    );
    if (edited == null || !mounted) {
      return;
    }
    final failure = await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: reply.commentId,
      body: edited.body,
      parentCommentId: widget.comment.commentId,
      labelValueIds: edited.labelValueIds,
      authorAccountId: edited.authorAccountId,
      isAutoOrigin: reply.isAutoOrigin,
      isSttInProgress: reply.isSttInProgress,
    );
    if (failure != null && mounted) {
      await showScreenCommentUpdateFailureDialog(
        _fluentDialogContext(context),
        failure,
      );
    }
  }

  Future<void> _didTapDeleteReply(ScreenComment reply) async {
    final confirmed = await showDialog<bool>(
      context: _fluentDialogContext(context),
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
      parentCommentId: widget.comment.commentId,
    );
  }

  /// 타일 location 줄에 쓸 항목. 빈 값은 넣지 않는다.
  List<String> _locationParts(ScreenComment comment) {
    final playClipId = comment.playClipId;
    final parts = <String>[];
    if (comment.contextScreen.isNotEmpty) {
      parts.add('화면 ${comment.contextScreen}');
    }
    if (playClipId.isNotEmpty) {
      parts.add('클립 $playClipId');
    }
    for (final target in comment.targets) {
      final clipId = target.clipId;
      if (clipId.isEmpty || clipId == playClipId) {
        continue;
      }
      parts.add('클립 $clipId');
    }
    final rangeLabel = _placementRangeLabel(comment.placements);
    if (rangeLabel != null) {
      parts.add(rangeLabel);
    }
    final chartLabel = _chartLocationLabel(comment);
    if (chartLabel != null) {
      parts.add(chartLabel);
    }
    if (comment.contextMediaAssetId.isNotEmpty) {
      parts.add('에셋 ${comment.contextMediaAssetId}');
    }
    if (comment.replyCount > 0) {
      parts.add('답글 ${comment.replyCount}');
    }
    return parts;
  }

  String? _chartLocationLabel(ScreenComment comment) {
    final channel = comment.chartChannel;
    if (channel.isEmpty) {
      return null;
    }
    final unit = comment.chartUnit;
    if (unit.isEmpty) {
      return '차트 $channel';
    }
    return '차트 $channel ($unit)';
  }

  /// 첫 placement 기준. 구간이면 `구간 a ~ b`, 시점이면 `시각 a`. 없으면 null.
  String? _placementRangeLabel(List<ScreenCommentPlacement> placements) {
    if (placements.isEmpty) {
      return null;
    }
    final placement = placements.first;
    final startNs = placement.timelineStartNs;
    final endNs = placement.timelineEndNs >= startNs
        ? placement.timelineEndNs
        : startNs;
    final startClock = _playheadClock(startNs);
    if (startClock.isEmpty) {
      return null;
    }
    if (endNs <= startNs) {
      return '시각 $startClock';
    }
    final endClock = _playheadClock(endNs);
    if (endClock.isEmpty) {
      return '시각 $startClock';
    }
    return '구간 $startClock ~ $endClock';
  }

  String _playheadClock(int playheadNs) {
    final total = secondsFromNanoseconds('$playheadNs').floor();
    if (total < 0) {
      return '';
    }
    final hours = total ~/ 3600;
    final minutes = (total ~/ 60) % 60;
    final seconds = total % 60;
    return [
      hours.toString().padLeft(2, '0'),
      minutes.toString().padLeft(2, '0'),
      seconds.toString().padLeft(2, '0'),
    ].join(':');
  }

  bool _hasRelatedAssets(ScreenComment comment) {
    return comment.sources.any((source) => source.assetId.isNotEmpty) ||
        comment.contextMediaAssetId.isNotEmpty;
  }

  List<Widget> _buildRelatedAssetButtons(
    BuildContext context,
    ScreenComment comment,
  ) {
    final coordinator = Provider.of<AppCoordinator?>(context, listen: false);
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
          onPressed: coordinator == null
              ? null
              : () => coordinator.didTapOpenAssetDetail(assetId),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 11),
              const SizedBox(width: 4),
              Text('$label #$assetId', style: const TextStyle(fontSize: 11)),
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
      label: '파일',
      icon: FluentIcons.open_file,
    );
    return buttons;
  }
}

/// Material Localizations가 Fluent 번역을 가리면, Fluent가 보이는 조상 문맥으로 연다.
BuildContext _fluentDialogContext(BuildContext context) {
  if (_hasFluentLocalizations(context)) {
    return context;
  }
  BuildContext? host;
  context.visitAncestorElements((element) {
    if (!_hasFluentLocalizations(element)) {
      return true;
    }
    host = element;
    return false;
  });
  return host ?? context;
}

bool _hasFluentLocalizations(BuildContext context) {
  return Localizations.of<FluentLocalizations>(context, FluentLocalizations) !=
      null;
}

Color _statusColor(String label) {
  switch (label) {
    case '완료':
      return AppTheme.STATUS_OK;
    case '처리 중':
      return AppTheme.ACCENT_STEEL;
    case '실패':
    case '취소':
      return AppTheme.STATUS_ERROR;
    case '없음':
      return AppTheme.STATUS_OFF;
    default:
      return AppTheme.STATUS_OFF;
  }
}
