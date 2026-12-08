import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../../domain/entities/screen_comment.dart';
import '../../../../domain/timeline_time.dart';
import '../../../core/di/locator.dart';
import '../../../core/themes/app_theme.dart';
import '../../../core/widgets/author_display.dart';
import '../../../core/widgets/waveform_material_scope.dart';
import '../screen_comment_list_view_model.dart';

class ScreenCommentList extends StatelessWidget {
  const ScreenCommentList({
    super.key,
    required this.reloadCount,
    this.jobId = '',
    this.assetId = '',
    this.commentId = '',
    this.listAll = false,
    this.selectedCommentId = '',
    this.onPlay,
    this.onSelect,
  });

  final String jobId;
  final String assetId;
  final String commentId;
  final bool listAll;
  final int reloadCount;
  final String selectedCommentId;
  final void Function(ScreenComment comment)? onPlay;
  final void Function(ScreenComment comment)? onSelect;

  @override
  Widget build(BuildContext context) {
    final args = ScreenCommentListArgs(
      jobId: jobId,
      assetId: assetId,
      commentId: commentId,
      listAll: listAll,
    );
    return ChangeNotifierProvider(
      key: ValueKey<String>(
        '${args.listAll}|${args.jobId}|${args.assetId}|${args.commentId}',
      ),
      create: (_) =>
          locator<ScreenCommentListViewModel>(param1: args)..loadComments(),
      child: _ScreenCommentListBody(
        reloadCount: reloadCount,
        selectedCommentId: selectedCommentId,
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
    this.onPlay,
    this.onSelect,
  });

  final int reloadCount;
  final String selectedCommentId;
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
      context.read<ScreenCommentListViewModel>().loadComments();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final comments = viewModel.comments;
    if (comments.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(6),
        child: Text('코멘트 없음', style: TextStyle(fontSize: 12)),
      );
    }
    return ListView.separated(
      padding: EdgeInsets.all(6),
      itemCount: comments.length,
      separatorBuilder: (context, index) => const SizedBox(height: 8),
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
          onPlay: widget.onPlay,
          onSelect: widget.onSelect,
        );
      },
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
    this.onPlay,
    this.onSelect,
  });

  final ScreenComment comment;
  final String failureText;
  final bool isBusy;
  final bool isSelected;
  final void Function(ScreenComment comment)? onPlay;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_ScreenCommentTile> createState() => _ScreenCommentTileState();
}

class _ScreenCommentTileState extends State<_ScreenCommentTile> {
  late final TextEditingController _bodyController;
  late final FocusNode _bodyFocus;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.comment.body);
    _bodyFocus = FocusNode();
  }

  @override
  void didUpdateWidget(covariant _ScreenCommentTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    final bodyChanged =
        oldWidget.comment.commentId != widget.comment.commentId ||
        (oldWidget.comment.body != widget.comment.body && !_bodyFocus.hasFocus);
    if (bodyChanged && _bodyController.text != widget.comment.body) {
      _bodyController.text = widget.comment.body;
    }
  }

  @override
  void dispose() {
    _bodyController.dispose();
    _bodyFocus.dispose();
    super.dispose();
  }

  Future<void> _didTapSave() async {
    await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: widget.comment.commentId,
      body: _bodyController.text,
    );
  }

  Future<void> _didTapDelete() async {
    final confirmed = await showDialog<bool>(
      context: _fluentDialogContext(context),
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
    await context.read<ScreenCommentListViewModel>().deleteComment(
      commentId: widget.comment.commentId,
    );
  }

  @override
  Widget build(BuildContext context) {
    final body = widget.comment.body.isEmpty ? '코멘트 없음' : widget.comment.body;
    final status = widget.comment.sttLabel;
    final statusMessage = widget.comment.sttMessage.isEmpty
        ? status
        : widget.comment.sttMessage;
    final color = _statusColor(status);
    final canPlay = widget.onPlay != null && widget.comment.canPlay;
    final canSelect = widget.onSelect != null;
    final locationParts = <String>[
      if (widget.comment.contextScreen.isNotEmpty)
        '화면 ${widget.comment.contextScreen}',
      if (widget.comment.playClipId.isNotEmpty)
        '클립 ${widget.comment.playClipId}',
      if (widget.comment.playheadNs != null)
        '시각 ${_playheadClock(widget.comment.playheadNs!)}',
      if (widget.comment.chartChannel.isNotEmpty)
        widget.comment.chartUnit.isEmpty
            ? '차트 ${widget.comment.chartChannel}'
            : '차트 ${widget.comment.chartChannel} (${widget.comment.chartUnit})',
      if (widget.comment.contextMediaAssetId.isNotEmpty)
        '에셋 ${widget.comment.contextMediaAssetId}',
    ];
    final tile = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (canSelect)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: IconButton(
              icon: const Icon(FluentIcons.checkbox_composite, size: 14),
              onPressed: widget.isBusy
                  ? null
                  : () => widget.onSelect!(widget.comment),
            ),
          ),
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
            header: Row(
              children: [
                Expanded(
                  child: Text(
                    body,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          widget.isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '작성자: ${authorDisplayLabel(widget.comment.createdByDisplayName)} · '
                  '수정자: ${authorDisplayLabel(widget.comment.updatedByDisplayName)}',
                  style: const TextStyle(fontSize: 11),
                ),
                if (locationParts.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    locationParts.join(' · '),
                    style: const TextStyle(fontSize: 11),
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
                const SizedBox(height: 8),
                const Text(
                  '내용',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                WaveformMaterialScope(
                  child: TextField(
                    controller: _bodyController,
                    focusNode: _bodyFocus,
                    enabled: !widget.isBusy,
                    minLines: 2,
                    maxLines: 4,
                    style: const TextStyle(color: AppTheme.INK, fontSize: 13),
                    cursorColor: AppTheme.ACCENT_STEEL,
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: '녹화에 덧붙일 글',
                      hintStyle: TextStyle(
                        color: AppTheme.INK.withValues(alpha: 0.45),
                        fontSize: 13,
                      ),
                      filled: true,
                      fillColor: AppTheme.SURFACE,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFF3E424A)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide: const BorderSide(color: Color(0xFF3E424A)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Spacer(),
                    Tooltip(
                      message: '삭제',
                      child: IconButton(
                        icon: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              FluentIcons.delete,
                              size: 14,
                              color: AppTheme.STATUS_ERROR,
                            ),
                            SizedBox(width: 4),
                            Text(
                              '삭제',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppTheme.STATUS_ERROR,
                              ),
                            ),
                          ],
                        ),
                        onPressed: widget.isBusy ? null : _didTapDelete,
                      ),
                    ),
                    Tooltip(
                      message: '저장',
                      child: IconButton(
                        icon: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(FluentIcons.save),
                            SizedBox(width: 4),
                            Text('저장', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        onPressed: widget.isBusy ? null : _didTapSave,
                      ),
                    ),
                  ],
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
    case '맡기지 못함':
      return AppTheme.STATUS_OFF;
    default:
      return AppTheme.STATUS_OFF;
  }
}
