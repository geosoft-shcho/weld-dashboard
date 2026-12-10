import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/asset_upload.dart';
import '../../../domain/entities/screen_comment.dart';
import '../../../domain/timeline_time.dart';
import '../../../domain/use_cases/create_screen_comment_use_case.dart';
import '../../core/di/locator.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../../navigation/app_coordinator.dart';
import 'screen_comment_session.dart';

Future<bool> showTextScreenCommentDialog(BuildContext context) async {
  final session = context.read<ScreenCommentSession>();
  final coordinator = context.read<AppCoordinator>();
  session.didSyncFromCoordinator(coordinator);
  if (kIsWeb) {
    FocusManager.instance.primaryFocus?.unfocus();
  }
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _TextScreenCommentDialog(session: session),
  );
  return result == true;
}

class _TextScreenCommentDialog extends StatefulWidget {
  const _TextScreenCommentDialog({required this.session});

  final ScreenCommentSession session;

  @override
  State<_TextScreenCommentDialog> createState() =>
      _TextScreenCommentDialogState();
}

class _TextScreenCommentDialogState extends State<_TextScreenCommentDialog> {
  late final TextEditingController _bodyController;
  late final DateTime _startedAt;
  bool _isSaving = false;
  String _errorText = '';

  @override
  void initState() {
    super.initState();
    _bodyController = TextEditingController();
    _startedAt = DateTime.now();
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
    });
    try {
      await locator<CreateScreenCommentUseCase>().execute(
        jobId: widget.session.jobId,
        passId: widget.session.passId,
        body: body,
        startedAt: _startedAt,
        context: widget.session.takeContext(),
        targets: widget.session.takeTargets(),
      );
      if (!mounted) {
        return;
      }
      widget.session.didReloadCommentList();
      await widget.session.didUploadCompleted();
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop(true);
    } on AssetUploadException catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorText = error.message;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() {
        _isSaving = false;
        _errorText = error.toString();
      });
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
    return ContentDialog(
      title: const Text('코멘트 등록'),
      constraints: const BoxConstraints(maxWidth: 720),
      content: SizedBox(
        width: 720,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_contextHint(), style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 12),
            WaveformMaterialScope(
              child: TextField(
                controller: _bodyController,
                enabled: !_isSaving,
                maxLines: 16,
                decoration: const InputDecoration(
                  hintText: '내용을 입력하세요',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            if (_errorText.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(_errorText, style: TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
      actions: [
        Button(
          onPressed: _isSaving ? null : () => Navigator.of(context).pop(false),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: _isSaving ? null : _didTapSave,
          child: _isSaving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: ProgressRing(strokeWidth: 2),
                )
              : const Text('등록'),
        ),
      ],
    );
  }
}
