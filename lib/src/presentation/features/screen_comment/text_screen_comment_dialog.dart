import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField, WidgetsBinding;
import 'package:provider/provider.dart';

import '../../../domain/entities/asset_upload.dart';
import '../../../domain/entities/auth_user.dart';
import '../../../domain/entities/label_vocab.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/timeline_time.dart';
import '../../../domain/use_cases/create_screen_comment_use_case.dart';
import '../../../domain/use_cases/label_use_case.dart';
import '../../../domain/use_cases/list_assignable_authors_use_case.dart';
import '../../../domain/use_cases/update_screen_comment_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../../navigation/app_coordinator.dart';
import '../auth/auth_session_view_model.dart';
import 'edit_screen_comment_dialog.dart';
import 'screen_comment_session.dart';

Future<bool> showTextScreenCommentDialog(BuildContext context) {
  final session = context.read<ScreenCommentSession>();
  final coordinator = context.read<AppCoordinator>();
  if (kIsWeb) {
    FocusManager.instance.primaryFocus?.unfocus();
  }
  return session.openCommentOverlay(coordinator: coordinator);
}

class ScreenCommentOverlay extends StatefulWidget {
  const ScreenCommentOverlay({
    super.key,
    required this.session,
    required this.commentId,
    required this.width,
    required this.height,
    required this.isMinimized,
    required this.onMove,
    required this.onResize,
    required this.onToggleMinimized,
    required this.onClose,
  });

  final ScreenCommentSession session;
  final String commentId;
  final double width;
  final double height;
  final bool isMinimized;
  final void Function(double dx, double dy) onMove;
  final void Function(double dx, double dy) onResize;
  final VoidCallback onToggleMinimized;
  final VoidCallback onClose;

  @override
  State<ScreenCommentOverlay> createState() => _ScreenCommentOverlayState();
}

class _ScreenCommentOverlayState extends State<ScreenCommentOverlay> {
  late final TextEditingController _bodyController;
  late final DateTime _startedAt;
  List<({LabelNode node, String path})> _labelOptions = const [];
  List<AssignableAuthor> _authors = const [];
  String _selectedLabelValueId = '';
  String _selectedAuthorAccountId = '';
  bool _isSaving = false;
  String _errorText = '';
  String _statusText = '';

  bool get _isLinkedToRecording => widget.commentId.isNotEmpty;

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController(
      text: widget.session.commentDraftBody,
    );
    _startedAt = DateTime.now();
    _loadLabels();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadAuthorsIfAllowed();
    });
  }

  Future<void> _loadLabels() async {
    try {
      final nodes = await locator<LabelUseCase>().listLabels();
      if (!mounted) {
        return;
      }
      setState(() {
        _labelOptions = flattenLabelNodes(nodes);
      });
    } catch (_) {
      // 라벨 조회 실패 시에도 코멘트 등록은 유지.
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
      setState(() {
        _authors = authors;
        _selectedAuthorAccountId = selfId == 0 ? '' : '$selfId';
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

  Future<void> _didTapSave() async {
    final body = _bodyController.text.trim();
    if (body.isEmpty || _isSaving) {
      setState(() {
        _errorText = body.isEmpty ? '글을 입력하세요.' : _errorText;
      });
      return;
    }
    setState(() {
      _isSaving = true;
      _errorText = '';
      _statusText = '';
    });
    try {
      if (_isLinkedToRecording) {
        final mask = <String>['body', 'label_value_ids'];
        final authorId = _authors.isNotEmpty ? _selectedAuthorAccountId : '';
        if (authorId.isNotEmpty) {
          mask.add('author_account_id');
        }
        await locator<UpdateScreenCommentUseCase>().execute(
          commentId: widget.commentId,
          body: body,
          labelValueIds: [
            if (_selectedLabelValueId.isNotEmpty) _selectedLabelValueId,
          ],
          authorAccountId: authorId.isEmpty ? null : authorId,
          updateMask: mask,
        );
        if (!mounted) {
          return;
        }
        widget.session.didChangeCommentDraft(body);
        widget.session.markActiveCommentSaved();
        widget.session.didReloadCommentList();
        setState(() {
          _isSaving = false;
          _statusText = '코멘트를 저장했습니다.';
        });
        return;
      }

      final contextRows = widget.session.takeContext();
      await locator<CreateScreenCommentUseCase>().execute(
        jobId: widget.session.jobId,
        passId: widget.session.passId,
        body: body,
        startedAt: contextRows.isEmpty ? null : _startedAt,
        context: contextRows,
        targets: widget.session.takeTargets(),
        labelValueIds: [
          if (_selectedLabelValueId.isNotEmpty) _selectedLabelValueId,
        ],
        authorAccountId: _authors.isEmpty ? '' : _selectedAuthorAccountId,
      );
      if (!mounted) {
        return;
      }
      // 화면 보드 재조회는 바인더의 onCommentListReloaded가 맡는다(호출 위젯 unmount와 무관).
      widget.session.didReloadCommentList();
      if (!mounted) {
        return;
      }
      widget.session.closeCommentOverlay(didSave: true);
    } on AssetUploadException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorText = error.message;
      });
      if (_isLinkedToRecording) {
        await showScreenCommentUpdateFailureDialog(context, error.message);
      }
    } catch (error) {
      if (!mounted) {
        return;
      }
      final message = error.toString();
      setState(() {
        _isSaving = false;
        _errorText = message;
      });
      if (_isLinkedToRecording) {
        await showScreenCommentUpdateFailureDialog(context, message);
      }
    }
  }

  String _contextHint() {
    final rows = widget.session.takeContext();
    final screen = widget.session.screen;
    final jobId = widget.session.jobId;
    final parts = <String>['화면: $screen'];
    if (jobId.isNotEmpty) {
      parts.add('작업 $jobId');
    }
    final mediaId = _mediaAssetId(rows);
    if (mediaId.isNotEmpty) {
      parts.add('에셋 $mediaId');
    }
    final playback = screenCommentPlayback(rows);
    if (playback.clipId.isNotEmpty) {
      parts.add('위치 클립 ${playback.clipId}');
    }
    final timeLabel = _playheadTimeLabel(playback.playheadNs);
    if (timeLabel.isNotEmpty) {
      parts.add('시간 $timeLabel');
    }
    final chartHint = _chartHint(rows);
    if (chartHint.isNotEmpty) {
      parts.add(chartHint);
    }
    final locatorHint = _locatorHint(widget.session.takeTargets());
    if (locatorHint.isNotEmpty) {
      parts.add(locatorHint);
    }
    return parts.join(' · ');
  }

  Widget _commentTargetEditor() {
    final targets = widget.session.takeTargets();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '대상 ${targets.length}개',
                style: const TextStyle(fontSize: 12),
              ),
            ),
            Button(
              onPressed: _isSaving
                  ? null
                  : widget.session.didTapToggleCommentTargetSelect,
              child: Text(
                widget.session.isCommentTargetSelectMode ? '대상 선택 중' : '대상 선택',
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
        if (targets.isNotEmpty) ...[
          const SizedBox(height: 6),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 72),
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: targets.length,
              separatorBuilder: (context, index) => const SizedBox(height: 4),
              itemBuilder: (context, index) {
                final target = targets[index];
                return Row(
                  children: [
                    Expanded(
                      child: Text(
                        _commentTargetLabel(target),
                        style: const TextStyle(fontSize: 11),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(FluentIcons.chrome_close, size: 10),
                      onPressed: _isSaving
                          ? null
                          : () => widget.session.didRemoveCommentTarget(target),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ],
    );
  }

  String _commentTargetLabel(ScreenCommentTarget target) {
    final parts = <String>[
      if (target.clipId.isNotEmpty) '클립 ${target.clipId}',
      if (target.jobId.isNotEmpty) '작업 ${target.jobId}',
      if (target.commentId.isNotEmpty) '코멘트 ${target.commentId}',
      if (target.assetId.isNotEmpty) '파일 ${target.assetId}',
    ];
    final startNs = target.startNs;
    if (startNs != null) {
      final endNs = target.endNs ?? startNs;
      parts.add(
        endNs > startNs
            ? '구간 ${_playheadTimeLabel(startNs)} ~ ${_playheadTimeLabel(endNs)}'
            : '시각 ${_playheadTimeLabel(startNs)}',
      );
    }
    final x = target.locator['x'];
    final y = target.locator['y'];
    final width = target.locator['width'];
    final height = target.locator['height'];
    if (x is num && y is num && width is num && height is num) {
      parts.add(
        '영역 ${(x * 100).round()}%,${(y * 100).round()}% '
        '${(width * 100).round()}x${(height * 100).round()}%',
      );
    }
    if (parts.isEmpty) {
      return target.kind.name;
    }
    return parts.join(' · ');
  }

  String _locatorHint(List<ScreenCommentTarget> targets) {
    for (final target in targets) {
      if (target.kind != ScreenCommentTargetKind.clipRange ||
          target.locator.isEmpty) {
        continue;
      }
      final x = target.locator['x'];
      final y = target.locator['y'];
      final width = target.locator['width'];
      final height = target.locator['height'];
      if (x is num && y is num && width is num && height is num) {
        return '영역 '
            '${(x * 100).round()}%,${(y * 100).round()}% '
            '${(width * 100).round()}x${(height * 100).round()}%';
      }
    }
    return '';
  }

  String _chartHint(List<Map<String, Object?>> rows) {
    for (final row in rows) {
      final view = row['view'];
      if (view is! Map) {
        continue;
      }
      final chart = view['chart'];
      if (chart is! Map) {
        continue;
      }
      final channel = '${chart['channel'] ?? ''}'.trim();
      final unit = '${chart['unit'] ?? ''}'.trim();
      final value = chart['value'];
      if (channel.isEmpty) {
        continue;
      }
      final parts = <String>['차트 $channel'];
      if (value is num) {
        parts.add(
          unit.isEmpty ? '$value' : '${value.toStringAsFixed(1)} $unit',
        );
      } else if (unit.isNotEmpty) {
        parts.add(unit);
      }
      return parts.join(' ');
    }
    return '';
  }

  String _playheadTimeLabel(int? playheadNs) {
    if (playheadNs == null) {
      return '';
    }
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

  String _mediaAssetId(List<Map<String, Object?>> rows) {
    for (final row in rows) {
      final media = row['media'];
      if (media is! Map) {
        continue;
      }
      final raw = media['asset_id'] ?? media['assetId'];
      if (raw is int && raw != 0) {
        return '$raw';
      }
      if (raw is String && raw.trim().isNotEmpty) {
        return raw.trim();
      }
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final title = _isLinkedToRecording
        ? '코멘트 작성 · #${widget.commentId}'
        : '코멘트 등록';
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: ColoredBox(
          color: theme.resources.solidBackgroundFillColorBase,
          child: SizedBox(
            width: widget.width,
            height: widget.isMinimized ? null : widget.height,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: widget.isMinimized
                      ? MainAxisSize.min
                      : MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GestureDetector(
                      onPanUpdate: (details) =>
                          widget.onMove(details.delta.dx, details.delta.dy),
                      child: ColoredBox(
                        color: theme.resources.cardBackgroundFillColorSecondary,
                        child: SizedBox(
                          height: 40,
                          child: Row(
                            children: [
                              const SizedBox(width: 8),
                              const Icon(
                                FluentIcons.gripper_dots_vertical,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  title,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  widget.isMinimized
                                      ? FluentIcons.chevron_down
                                      : FluentIcons.chevron_up,
                                  size: 12,
                                ),
                                onPressed: widget.onToggleMinimized,
                              ),
                              IconButton(
                                icon: const Icon(
                                  FluentIcons.chrome_close,
                                  size: 12,
                                ),
                                onPressed: _isSaving ? null : widget.onClose,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!widget.isMinimized)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                _contextHint(),
                                style: const TextStyle(fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (!_isLinkedToRecording &&
                                  widget.session.canSelectCommentTargets) ...[
                                const SizedBox(height: 8),
                                _commentTargetEditor(),
                              ],
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Text(
                                    '라벨',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: ComboBox<String>(
                                      isExpanded: true,
                                      value: _selectedLabelValueId,
                                      items: [
                                        const ComboBoxItem<String>(
                                          value: '',
                                          child: Text('선택 안 함'),
                                        ),
                                        for (final item in _labelOptions)
                                          ComboBoxItem<String>(
                                            value: item.node.valueId,
                                            child: Text(
                                              item.path,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                      ],
                                      onChanged: _isSaving
                                          ? null
                                          : (value) {
                                              setState(() {
                                                _selectedLabelValueId =
                                                    value ?? '';
                                              });
                                            },
                                    ),
                                  ),
                                ],
                              ),
                              if (_authors.isNotEmpty) ...[
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Text(
                                      '작성자',
                                      style: TextStyle(fontSize: 12),
                                    ),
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
                                                author.displayName
                                                        .trim()
                                                        .isEmpty
                                                    ? '${author.accountId}'
                                                    : author.displayName,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                        ],
                                        onChanged: _isSaving
                                            ? null
                                            : (value) {
                                                setState(() {
                                                  _selectedAuthorAccountId =
                                                      value ?? '';
                                                });
                                              },
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                              const SizedBox(height: 8),
                              Expanded(
                                child: WaveformMaterialScope(
                                  child: TextField(
                                    controller: _bodyController,
                                    enabled: !_isSaving,
                                    expands: true,
                                    maxLines: null,
                                    minLines: null,
                                    textAlignVertical: TextAlignVertical.top,
                                    onChanged: (value) {
                                      widget.session.didChangeCommentDraft(
                                        value,
                                      );
                                      if (_statusText.isNotEmpty) {
                                        setState(() => _statusText = '');
                                      }
                                    },
                                    decoration: const InputDecoration(
                                      hintText: '내용을 입력하세요',
                                      border: OutlineInputBorder(),
                                    ),
                                  ),
                                ),
                              ),
                              MouseRegion(
                                cursor: SystemMouseCursors.resizeRow,
                                child: GestureDetector(
                                  behavior: HitTestBehavior.opaque,
                                  onVerticalDragUpdate: _isSaving
                                      ? null
                                      : (details) => widget.onResize(
                                          0,
                                          details.delta.dy,
                                        ),
                                  child: SizedBox(
                                    height: 10,
                                    child: Center(
                                      child: Container(
                                        width: 36,
                                        height: 3,
                                        decoration: BoxDecoration(
                                          color: theme
                                              .resources
                                              .textFillColorSecondary,
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              if (_errorText.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  _errorText,
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                              if (_statusText.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  _statusText,
                                  style: TextStyle(
                                    color:
                                        theme.resources.textFillColorSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Button(
                                    onPressed: _isSaving
                                        ? null
                                        : widget.onClose,
                                    child: Text(
                                      _isLinkedToRecording ? '닫기' : '취소',
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  FilledButton(
                                    onPressed: _isSaving ? null : _didTapSave,
                                    child: _isSaving
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: ProgressRing(strokeWidth: 2),
                                          )
                                        : Text(
                                            _isLinkedToRecording ? '저장' : '등록',
                                          ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
                if (!widget.isMinimized)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: MouseRegion(
                      cursor: SystemMouseCursors.resizeUpLeftDownRight,
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onPanUpdate: (details) =>
                            widget.onResize(details.delta.dx, details.delta.dy),
                        child: const SizedBox(
                          width: 20,
                          height: 20,
                          child: Align(
                            alignment: Alignment.bottomRight,
                            child: Padding(
                              padding: EdgeInsets.all(3),
                              child: Icon(
                                FluentIcons.gripper_bar_horizontal,
                                size: 10,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
