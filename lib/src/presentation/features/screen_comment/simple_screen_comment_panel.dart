import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/screen_comment.dart';
import '../../core/di/locator.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../auth/auth_session_view_model.dart';
import '../video_multimodal/screen_comment_list_view_model.dart';
import 'text_screen_comment_dialog.dart';

/// 내용·작성자·수정자만 보이는 댓글 목록 + 코멘트 등록.
/// 멀티모달 사이드(재생·STT)용 [ScreenCommentList]와 분리한다.
class SimpleScreenCommentPanel extends StatelessWidget {
  const SimpleScreenCommentPanel({
    super.key,
    required this.reloadCount,
    this.title = '코멘트',
    this.jobId = '',
    this.assetId = '',
    this.commentId = '',
    this.listAll = false,
    this.showsComposeButton = true,
    this.onSelect,
    this.listHeight,
  });

  final String title;
  final String jobId;
  final String assetId;
  final String commentId;
  final bool listAll;
  final int reloadCount;
  final bool showsComposeButton;
  final void Function(ScreenComment comment)? onSelect;

  /// null이면 부모 [Expanded]/[SizedBox]에 맞춰 목록이 늘어난다.
  final double? listHeight;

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
        'simple|${args.listAll}|${args.jobId}|${args.assetId}|${args.commentId}',
      ),
      create: (_) =>
          locator<ScreenCommentListViewModel>(param1: args)..loadComments(),
      child: _SimpleScreenCommentPanelBody(
        title: title,
        reloadCount: reloadCount,
        showsComposeButton: showsComposeButton,
        onSelect: onSelect,
        listHeight: listHeight,
      ),
    );
  }
}

class _SimpleScreenCommentPanelBody extends StatefulWidget {
  const _SimpleScreenCommentPanelBody({
    required this.title,
    required this.reloadCount,
    required this.showsComposeButton,
    required this.listHeight,
    this.onSelect,
  });

  final String title;
  final int reloadCount;
  final bool showsComposeButton;
  final double? listHeight;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_SimpleScreenCommentPanelBody> createState() =>
      _SimpleScreenCommentPanelBodyState();
}

class _SimpleScreenCommentPanelBodyState
    extends State<_SimpleScreenCommentPanelBody> {
  @override
  void didUpdateWidget(covariant _SimpleScreenCommentPanelBody oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.reloadCount != widget.reloadCount) {
      context.read<ScreenCommentListViewModel>().loadComments();
    }
  }

  Future<void> _didTapCompose() async {
    await showTextScreenCommentDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ScreenCommentListViewModel>();
    final accountId = context.select<AuthSessionViewModel, int>(
      (session) => session.accountId,
    );
    final comments = viewModel.comments;
    final Widget list = comments.isEmpty
        ? const Padding(
            padding: EdgeInsets.all(6),
            child: Text('코멘트 없음', style: TextStyle(fontSize: 12)),
          )
        : ListView.separated(
            padding: const EdgeInsets.all(6),
            itemCount: comments.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final comment = comments[index];
              return _SimpleCommentRow(
                comment: comment,
                canManage: comment.isOwnedByAccount(accountId),
                isBusy: viewModel.isBusy(comment.commentId),
                failureText: viewModel.failureText(comment.commentId),
                onSelect: widget.onSelect,
              );
            },
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${widget.title} (${comments.length})',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            if (widget.showsComposeButton)
              Button(
                onPressed: _didTapCompose,
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(FluentIcons.comment_add, size: 14),
                    SizedBox(width: 6),
                    Text('코멘트 등록'),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        if (widget.listHeight != null)
          SizedBox(height: widget.listHeight, child: list)
        else
          Expanded(child: list),
      ],
    );
  }
}

class _SimpleCommentRow extends StatefulWidget {
  const _SimpleCommentRow({
    required this.comment,
    required this.canManage,
    required this.isBusy,
    required this.failureText,
    this.onSelect,
  });

  final ScreenComment comment;
  final bool canManage;
  final bool isBusy;
  final String failureText;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_SimpleCommentRow> createState() => _SimpleCommentRowState();
}

class _SimpleCommentRowState extends State<_SimpleCommentRow> {
  late final TextEditingController _bodyController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.comment.body);
  }

  @override
  void didUpdateWidget(covariant _SimpleCommentRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_isEditing &&
        oldWidget.comment.commentId == widget.comment.commentId &&
        oldWidget.comment.body != widget.comment.body) {
      _bodyController.text = widget.comment.body;
    }
    if (oldWidget.comment.commentId != widget.comment.commentId) {
      _bodyController.text = widget.comment.body;
      _isEditing = false;
    }
  }

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  Future<void> _didTapSave() async {
    await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: widget.comment.commentId,
      body: _bodyController.text,
    );
    if (!mounted) {
      return;
    }
    setState(() {
      _isEditing = false;
    });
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
    final body = widget.comment.body.trim().isEmpty
        ? '(내용 없음)'
        : widget.comment.body.trim();
    final author = authorDisplayLabel(widget.comment.createdByDisplayName);
    final editor = authorDisplayLabel(widget.comment.updatedByDisplayName);
    final row = DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF3E424A)),
        borderRadius: BorderRadius.circular(4),
        color: AppTheme.SURFACE_RAISED,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_isEditing)
              WaveformMaterialScope(
                child: TextField(
                  controller: _bodyController,
                  enabled: !widget.isBusy,
                  minLines: 2,
                  maxLines: 4,
                  style: const TextStyle(color: AppTheme.INK, fontSize: 13),
                  cursorColor: AppTheme.ACCENT_STEEL,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: '코멘트 내용',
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
              )
            else
              Text(body, style: const TextStyle(fontSize: 13)),
            const SizedBox(height: 6),
            Text(
              '작성자 $author · 수정자 $editor',
              style: TextStyle(
                fontSize: 11,
                color: AppTheme.INK.withValues(alpha: 0.65),
              ),
            ),
            if (widget.failureText.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                widget.failureText,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTheme.STATUS_ERROR,
                ),
              ),
            ],
            if (widget.canManage) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Spacer(),
                  if (_isEditing) ...[
                    Button(
                      onPressed: widget.isBusy
                          ? null
                          : () {
                              setState(() {
                                _isEditing = false;
                                _bodyController.text = widget.comment.body;
                              });
                            },
                      child: const Text('취소'),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: widget.isBusy ? null : _didTapSave,
                      child: const Text('저장'),
                    ),
                  ] else ...[
                    Button(
                      onPressed: widget.isBusy
                          ? null
                          : () {
                              setState(() {
                                _isEditing = true;
                                _bodyController.text = widget.comment.body;
                              });
                            },
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(FluentIcons.edit, size: 14),
                          SizedBox(width: 6),
                          Text('수정'),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Button(
                      onPressed: widget.isBusy ? null : _didTapDelete,
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            FluentIcons.delete,
                            size: 14,
                            color: AppTheme.STATUS_ERROR,
                          ),
                          SizedBox(width: 6),
                          Text(
                            '삭제',
                            style: TextStyle(color: AppTheme.STATUS_ERROR),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
    if (widget.onSelect == null || _isEditing) {
      return row;
    }
    return GestureDetector(
      onTap: widget.isBusy ? null : () => widget.onSelect!(widget.comment),
      child: row,
    );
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
