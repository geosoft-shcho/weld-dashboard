import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField, WidgetsBinding;
import 'package:provider/provider.dart';

import '../../../domain/entities/auth_user.dart';
import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../../domain/use_cases/list_assignable_authors_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../auth/auth_session_view_model.dart';

typedef ScreenCommentEditResult = ({
  String body,
  List<String> labelValueIds,
  String? authorAccountId,
});

const String STT_BODY_LOCKED_MESSAGE =
    '받아쓰는 중에는 본문을 고칠 수 없습니다. 끝난 뒤 다시 여세요.';

/// 코멘트 수정 Dialog. 확정된 값을 돌려주고, 저장 API는 호출하지 않는다.
Future<ScreenCommentEditResult?> showEditScreenCommentDialog(
  BuildContext context,
  ScreenComment comment, {
  bool allowLabel = false,
}) {
  final authorId = comment.authorAccountId != 0
      ? comment.authorAccountId
      : comment.createdByAccountId;
  final parts = <String>[
    if (comment.commentId.isNotEmpty) 'ID ${comment.commentId}',
    if (comment.contextScreen.isNotEmpty) '화면: ${comment.contextScreen}',
    if (comment.contextMediaAssetId.isNotEmpty)
      '파일 ${comment.contextMediaAssetId}',
    '작성자 ${authorDisplayLabel(comment.displayAuthorLabel)}',
    if (comment.originDisplayLabel.isNotEmpty) comment.originDisplayLabel,
  ];
  return showScreenCommentFormDialog(
    context,
    title: '코멘트 수정',
    initialBody: comment.body,
    initialLabelValueIds: comment.labelValueIds,
    initialAuthorAccountId: authorId == 0 ? '' : '$authorId',
    allowLabel: allowLabel,
    contextHint: parts.join(' · '),
    isAutoBodyLocked: comment.isAutoOrigin,
    isSttBodyLocked: comment.isSttInProgress,
    requireBody: true,
    returnAuthorOnlyIfChanged: true,
  );
}

/// 답글 작성 Dialog. 확정된 값을 돌려주고, 등록 API는 호출하지 않는다.
Future<ScreenCommentEditResult?> showComposeReplyDialog(
  BuildContext context, {
  String? contextHint,
  String title = '답글 쓰기',
}) {
  return showScreenCommentFormDialog(
    context,
    title: title,
    initialBody: '',
    initialAuthorAccountId: '',
    allowLabel: true,
    contextHint: contextHint ?? '',
    isAutoBodyLocked: false,
    requireBody: true,
    returnAuthorOnlyIfChanged: false,
    preferSelfAuthorDefault: true,
  );
}

/// 라벨·작성자·본문 공용 폼. 확정된 값을 돌려주고, API는 호출하지 않는다.
Future<ScreenCommentEditResult?> showScreenCommentFormDialog(
  BuildContext context, {
  required String title,
  String initialBody = '',
  List<String> initialLabelValueIds = const [],
  String initialAuthorAccountId = '',
  bool allowLabel = false,
  String contextHint = '',
  bool isAutoBodyLocked = false,
  bool isSttBodyLocked = false,
  bool requireBody = true,
  bool returnAuthorOnlyIfChanged = true,
  bool preferSelfAuthorDefault = false,
}) {
  return showDialog<ScreenCommentEditResult>(
    context: context,
    builder: (_) => _ScreenCommentFormDialog(
      title: title,
      initialBody: initialBody,
      initialLabelValueIds: initialLabelValueIds,
      initialAuthorAccountId: initialAuthorAccountId,
      allowLabel: allowLabel,
      contextHint: contextHint,
      isAutoBodyLocked: isAutoBodyLocked,
      isSttBodyLocked: isSttBodyLocked,
      requireBody: requireBody,
      returnAuthorOnlyIfChanged: returnAuthorOnlyIfChanged,
      preferSelfAuthorDefault: preferSelfAuthorDefault,
    ),
  );
}

class _ScreenCommentFormDialog extends StatefulWidget {
  const _ScreenCommentFormDialog({
    required this.title,
    required this.initialBody,
    required this.initialLabelValueIds,
    required this.initialAuthorAccountId,
    required this.allowLabel,
    required this.contextHint,
    required this.isAutoBodyLocked,
    required this.isSttBodyLocked,
    required this.requireBody,
    required this.returnAuthorOnlyIfChanged,
    required this.preferSelfAuthorDefault,
  });

  final String title;
  final String initialBody;
  final List<String> initialLabelValueIds;
  final String initialAuthorAccountId;
  final bool allowLabel;
  final String contextHint;
  final bool isAutoBodyLocked;
  final bool isSttBodyLocked;
  final bool requireBody;
  final bool returnAuthorOnlyIfChanged;
  final bool preferSelfAuthorDefault;

  @override
  State<_ScreenCommentFormDialog> createState() =>
      _ScreenCommentFormDialogState();
}

class _ScreenCommentFormDialogState extends State<_ScreenCommentFormDialog> {
  late final TextEditingController _bodyController;
  List<({LabelNode node, String path})> _labelOptions = const [];
  List<AssignableAuthor> _authors = const [];
  String _selectedLabelValueId = '';
  String _selectedAuthorAccountId = '';
  String _initialAuthorAccountId = '';
  String _errorText = '';

  bool get _isBodyLocked => widget.isAutoBodyLocked || widget.isSttBodyLocked;

  String get _initialPrimaryLabelValueId =>
      widget.initialLabelValueIds.isEmpty
      ? ''
      : widget.initialLabelValueIds.first;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(text: widget.initialBody);
    _selectedLabelValueId = _initialPrimaryLabelValueId;
    _initialAuthorAccountId = widget.initialAuthorAccountId;
    _selectedAuthorAccountId = widget.initialAuthorAccountId;
    if (widget.allowLabel) {
      _loadLabels();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAuthorsIfAllowed();
    });
  }

  Future<void> _loadLabels() async {
    try {
      final nodes = await locator<LabelUseCase>().listLabels(
        includeDeprecated: true,
      );
      if (!mounted) {
        return;
      }
      final flat = flattenLabelNodes(nodes);
      final visible = [
        for (final item in flat)
          if (!item.node.deprecated ||
              item.node.valueId == _initialPrimaryLabelValueId)
            item,
      ];
      setState(() {
        _labelOptions = visible;
      });
    } catch (_) {
      // 라벨 조회 실패 시에도 글 입력은 유지.
    }
  }

  Future<void> _loadAuthorsIfAllowed() async {
    if (!mounted) {
      return;
    }
    final session = context.read<AuthSessionViewModel>();
    if (session.user?.hasCommentAuthor != true) {
      return;
    }
    try {
      final authors = await locator<ListAssignableAuthorsUseCase>().execute();
      if (!mounted) {
        return;
      }
      final selfId = session.user?.accountId ?? 0;
      final selfAccountId = selfId == 0 ? '' : '$selfId';
      setState(() {
        _authors = authors;
        if (widget.preferSelfAuthorDefault &&
            _selectedAuthorAccountId.isEmpty &&
            selfAccountId.isNotEmpty) {
          _selectedAuthorAccountId = selfAccountId;
          _initialAuthorAccountId = selfAccountId;
        }
      });
    } catch (_) {
      // 작성자 목록 실패 시 지정 UI만 숨긴다.
    }
  }

  @override
  void dispose() {
    _bodyController.dispose();
    super.dispose();
  }

  void _didTapSave() {
    final body = _bodyController.text.trim();
    if (widget.requireBody && !_isBodyLocked && body.isEmpty) {
      setState(() {
        _errorText = '글을 입력하세요.';
      });
      return;
    }
    final String? authorAccountId;
    if (_authors.isEmpty) {
      authorAccountId = null;
    } else if (widget.returnAuthorOnlyIfChanged) {
      authorAccountId = _selectedAuthorAccountId != _initialAuthorAccountId
          ? _selectedAuthorAccountId
          : null;
    } else {
      authorAccountId = _selectedAuthorAccountId;
    }
    Navigator.of(context).pop((
      body: _isBodyLocked ? widget.initialBody : body,
      labelValueIds: replacePrimaryLabelValueId(
        widget.initialLabelValueIds,
        _selectedLabelValueId,
      ),
      authorAccountId: authorAccountId,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final hasSelected =
        _selectedLabelValueId.isEmpty ||
        _labelOptions.any(
          (item) => item.node.valueId == _selectedLabelValueId,
        );
    final comboValue = hasSelected ? _selectedLabelValueId : '';
    return ContentDialog(
      title: Text(widget.title),
      constraints: const BoxConstraints(maxWidth: 720, maxHeight: 640),
      content: SizedBox(
        width: 720,
        height: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.contextHint.isNotEmpty)
                Text(widget.contextHint, style: const TextStyle(fontSize: 12)),
              if (widget.isAutoBodyLocked) ...[
                const SizedBox(height: 8),
                const Text(
                  'AI가 만든 코멘트의 글은 고칠 수 없습니다. 라벨·작성자만 바꾸거나 답글로 남겨 주세요.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
              if (widget.isSttBodyLocked && !widget.isAutoBodyLocked) ...[
                const SizedBox(height: 8),
                const Text(
                  STT_BODY_LOCKED_MESSAGE,
                  style: TextStyle(fontSize: 12),
                ),
              ],
              if (widget.allowLabel) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('라벨', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ComboBox<String>(
                        isExpanded: true,
                        value: comboValue,
                        items: [
                          const ComboBoxItem<String>(
                            value: '',
                            child: Text('선택 안 함'),
                          ),
                          for (final item in _labelOptions)
                            ComboBoxItem<String>(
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
                            _selectedLabelValueId = value ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
              if (_authors.isNotEmpty) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Text('작성자', style: TextStyle(fontSize: 12)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ComboBox<String>(
                        isExpanded: true,
                        value: _selectedAuthorAccountId,
                        items: [
                          for (final author in _authors)
                            ComboBoxItem<String>(
                              value: '${author.accountId}',
                              child: Text(
                                author.displayName.trim().isEmpty
                                    ? '${author.accountId}'
                                    : author.displayName,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedAuthorAccountId = value ?? '';
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ],
              const SizedBox(height: 12),
              WaveformMaterialScope(
                child: TextField(
                  controller: _bodyController,
                  maxLines: 10,
                  enabled: !_isBodyLocked,
                  decoration: InputDecoration(
                    hintText: widget.isAutoBodyLocked
                        ? 'AI 코멘트 글은 수정할 수 없습니다'
                        : (widget.isSttBodyLocked
                              ? STT_BODY_LOCKED_MESSAGE
                              : '내용을 입력하세요'),
                    border: const OutlineInputBorder(),
                  ),
                ),
              ),
              if (_errorText.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  _errorText,
                  style: TextStyle(color: Colors.red.normal, fontSize: 12),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        Button(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
        FilledButton(onPressed: _didTapSave, child: const Text('저장')),
      ],
    );
  }
}

/// UpdateComment 실패 시 서버 원인을 보여 준다.
Future<void> showScreenCommentUpdateFailureDialog(
  BuildContext context,
  String message,
) {
  return showDialog<void>(
    context: context,
    builder: (dialogContext) => ContentDialog(
      title: const Text('저장 실패'),
      content: Text(message),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: const Text('확인'),
        ),
      ],
    ),
  );
}
