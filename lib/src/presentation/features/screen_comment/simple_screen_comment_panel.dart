import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../../navigation/app_coordinator.dart';
import '../auth/auth_session_view_model.dart';
import '../video_multimodal/screen_comment_list_view_model.dart';
import 'comment_origin_badge.dart';
import 'edit_screen_comment_dialog.dart';
import 'text_screen_comment_dialog.dart';

/// 내용·작성자·수정자·라벨·출처가 보이는 댓글 목록 + 코멘트 등록.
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
    this.readOnly = false,
    this.shrinkWrap = false,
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
  final bool readOnly;
  final bool shrinkWrap;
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
        readOnly: readOnly,
        shrinkWrap: shrinkWrap,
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
    required this.readOnly,
    required this.shrinkWrap,
    required this.listHeight,
    this.onSelect,
  });

  final String title;
  final int reloadCount;
  final bool showsComposeButton;
  final bool readOnly;
  final bool shrinkWrap;
  final double? listHeight;
  final void Function(ScreenComment comment)? onSelect;

  @override
  State<_SimpleScreenCommentPanelBody> createState() =>
      _SimpleScreenCommentPanelBodyState();
}

class _SimpleScreenCommentPanelBodyState
    extends State<_SimpleScreenCommentPanelBody> {
  List<LabelNode> _labelRoots = const [];

  @override
  void initState() {
    super.initState();
    _loadLabels();
  }

  @override
  void didUpdateWidget(covariant _SimpleScreenCommentPanelBody oldWidget) {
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

  Future<void> _loadLabels() async {
    try {
      final roots = await locator<LabelUseCase>().listLabels(
        includeDeprecated: true,
      );
      if (!mounted) {
        return;
      }
      setState(() {
        _labelRoots = roots;
      });
    } catch (_) {
      // 라벨 조회 실패 시에도 목록은 표시.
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
            shrinkWrap: widget.shrinkWrap,
            physics: widget.shrinkWrap
                ? const NeverScrollableScrollPhysics()
                : null,
            itemCount: comments.length,
            separatorBuilder: (context, index) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final comment = comments[index];
              return _SimpleCommentRow(
                comment: comment,
                labelRoots: _labelRoots,
                canManage:
                    !widget.readOnly && comment.isOwnedByAccount(accountId),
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
            if (widget.showsComposeButton && !widget.readOnly)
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
        if (widget.shrinkWrap)
          list
        else if (widget.listHeight != null)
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
    required this.labelRoots,
    required this.canManage,
    required this.isBusy,
    required this.failureText,
    this.onSelect,
  });

  final ScreenComment comment;
  final List<LabelNode> labelRoots;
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
    final failure = await context.read<ScreenCommentListViewModel>().updateBody(
      commentId: widget.comment.commentId,
      body: _bodyController.text,
    );
    if (!mounted) {
      return;
    }
    if (failure != null) {
      await showScreenCommentUpdateFailureDialog(context, failure);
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

  String _labelNameFor(String labelValueId) {
    if (labelValueId.isEmpty) {
      return '';
    }
    final path = labelPathFrom(widget.labelRoots, labelValueId);
    if (path.isNotEmpty) {
      return path;
    }
    return '#$labelValueId';
  }

  @override
  Widget build(BuildContext context) {
    final body = widget.comment.displayBody;
    final author = authorDisplayLabel(widget.comment.displayAuthorLabel);
    final editor = authorDisplayLabel(widget.comment.updatedByDisplayName);
    final labelName = _labelNameFor(widget.comment.labelValueId);
    final originLabel = widget.comment.originDisplayLabel;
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: [
                      if (widget.comment.commentId.isNotEmpty)
                        Button(
                          onPressed: widget.isBusy
                              ? null
                              : () =>
                                    Provider.of<AppCoordinator?>(
                                      context,
                                      listen: false,
                                    )?.didTapOpenCommentDetail(
                                      widget.comment.commentId,
                                    ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                FluentIcons.open_in_new_window,
                                size: 11,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '코멘트 #${widget.comment.commentId}',
                                style: const TextStyle(fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                      if (widget.onSelect != null)
                        Button(
                          onPressed: widget.isBusy
                              ? null
                              : () => widget.onSelect!(widget.comment),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(FluentIcons.video, size: 12),
                              SizedBox(width: 6),
                              Text('멀티모달 이동', style: TextStyle(fontSize: 11)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            const SizedBox(height: 6),
            Text.rich(
              TextSpan(
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.INK.withValues(alpha: 0.65),
                ),
                children: [
                  TextSpan(
                    text: [
                      if (widget.comment.commentId.isNotEmpty)
                        '#${widget.comment.commentId}',
                      '작성자 $author',
                      '수정자 $editor',
                      if (widget.comment.createdAt != null)
                        DashboardFormatters.dateTime(widget.comment.createdAt),
                      if (widget.comment.replyCount > 0)
                        '답글 ${widget.comment.replyCount}개',
                      if (widget.comment.isDeleted) '삭제됨',
                    ].join(' · '),
                  ),
                  if (labelName.isNotEmpty)
                    TextSpan(
                      text: ' · $labelName',
                      style: const TextStyle(color: AppTheme.ACCENT_STEEL),
                    ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (originLabel.isNotEmpty ||
                widget.comment.showsConfidence ||
                (widget.comment.sttLabel.isNotEmpty &&
                    widget.comment.sttLabel != '없음')) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (originLabel.isNotEmpty)
                    CommentOriginBadge(label: originLabel),
                  if (widget.comment.showsConfidence)
                    Text(
                      widget.comment.confidenceDisplayLabel,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppTheme.INK.withValues(alpha: 0.7),
                      ),
                    ),
                  if (widget.comment.sttLabel.isNotEmpty &&
                      widget.comment.sttLabel != '없음')
                    _SttStatusBadge(label: widget.comment.sttLabel),
                ],
              ),
            ],
            if (_hasRelatedAssets(widget.comment)) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: _buildRelatedAssetButtons(context, widget.comment),
              ),
            ],
            if (_sttNotes(widget.comment).isNotEmpty) ...[
              const SizedBox(height: 6),
              _SttNotesPreview(notes: _sttNotes(widget.comment)),
            ],
            if (widget.comment.targets.isEmpty &&
                _contextParts(widget.comment).isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                _contextParts(widget.comment).join(' · '),
                style: TextStyle(
                  fontSize: 11,
                  color: AppTheme.INK.withValues(alpha: 0.72),
                ),
              ),
            ],
            if (widget.comment.targets.isNotEmpty) ...[
              const SizedBox(height: 4),
              for (final target in widget.comment.targets)
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppTheme.SURFACE,
                      border: Border.all(color: const Color(0xFF3E424A)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _formatTargetSummary(target),
                              style: TextStyle(
                                fontSize: 11,
                                color: AppTheme.INK.withValues(alpha: 0.85),
                              ),
                            ),
                          ),
                          if (target.jobId.isNotEmpty &&
                              target.jobId !=
                                  context
                                      .read<ScreenCommentListViewModel>()
                                      .jobId) ...[
                            const SizedBox(width: 8),
                            Button(
                              onPressed: () => context
                                  .read<AppCoordinator>()
                                  .didTapOpenWorkDetail(
                                    context,
                                    jobId: target.jobId,
                                  ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(FluentIcons.open_in_new_tab, size: 11),
                                  SizedBox(width: 4),
                                  Text('작업 상세', style: TextStyle(fontSize: 11)),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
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

List<String> _contextParts(ScreenComment comment) {
  return [
    if (comment.contextScreen.isNotEmpty) '화면 ${comment.contextScreen}',
    if (comment.jobId.isNotEmpty) '작업 ${comment.jobId}',
    if (comment.playClipId.isNotEmpty) '클립 ${comment.playClipId}',
    if (comment.playheadNs != null) '시점 ${_formatNs(comment.playheadNs!)}',
    if (comment.chartChannel.isNotEmpty)
      comment.chartUnit.isEmpty
          ? '채널 ${comment.chartChannel}'
          : '채널 ${comment.chartChannel}(${comment.chartUnit})',
  ];
}

String _formatTargetSummary(ScreenCommentTarget target) {
  final parts = <String>[
    '대상 ${_targetKindLabel(target.kind)}',
    if (target.jobId.isNotEmpty) '작업 ${target.jobId}',
    if (target.assetId.isNotEmpty) '파일 ${target.assetId}',
    if (target.clipId.isNotEmpty) '클립 ${target.clipId}',
    if (target.passId.isNotEmpty) '패스 ${target.passId}',
    if (target.commentId.isNotEmpty) '코멘트 ${target.commentId}',
    if (target.startNs != null) _formatRange(target.startNs!, target.endNs),
    if (target.locator.isNotEmpty) _formatLocator(target.locator),
  ];
  return parts.join(' · ');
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

bool _hasRelatedAssets(ScreenComment comment) {
  return comment.videoAssetId.isNotEmpty ||
      comment.audioAssetId.isNotEmpty ||
      comment.subtitleAssetId.isNotEmpty;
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

  addAsset(assetId: comment.videoAssetId, label: '영상', icon: FluentIcons.video);
  addAsset(
    assetId: comment.audioAssetId,
    label: '음성',
    icon: FluentIcons.microphone,
  );
  addAsset(
    assetId: comment.subtitleAssetId,
    label: '자막',
    icon: FluentIcons.closed_caption,
  );
  return buttons;
}

List<ScreenCommentNote> _sttNotes(ScreenComment comment) {
  return [
    for (final note in comment.notes)
      if (note.source.trim().toLowerCase() == 'stt' &&
          note.text.trim().isNotEmpty)
        note,
  ];
}

class _SttStatusBadge extends StatelessWidget {
  const _SttStatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final color = switch (label) {
      '완료' => AppTheme.STATUS_OK,
      '처리 중' => AppTheme.ACCENT_STEEL,
      '실패' || '취소' => AppTheme.STATUS_ERROR,
      _ => AppTheme.STATUS_OFF,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        border: Border.all(color: color.withValues(alpha: 0.55)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        child: Text(
          'STT $label',
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _SttNotesPreview extends StatelessWidget {
  const _SttNotesPreview({required this.notes});

  final List<ScreenCommentNote> notes;

  @override
  Widget build(BuildContext context) {
    final shown = notes.take(2).toList();
    final remaining = notes.length - shown.length;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppTheme.SURFACE,
        border: Border.all(color: const Color(0xFF3E424A)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final note in shown)
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  note.tMs == null
                      ? 'STT · ${note.text}'
                      : 'STT ${_formatMs(note.tMs!)} · ${note.text}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppTheme.INK.withValues(alpha: 0.85),
                  ),
                ),
              ),
            if (remaining > 0)
              Text(
                '외 $remaining건',
                style: TextStyle(
                  fontSize: 10.5,
                  color: AppTheme.INK.withValues(alpha: 0.55),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _formatMs(int ms) {
    final totalSeconds = (ms < 0 ? 0 : ms) ~/ 1000;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;
    final hours = totalSeconds ~/ 3600;
    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:$mm:$ss';
    }
    return '$mm:$ss';
  }
}
