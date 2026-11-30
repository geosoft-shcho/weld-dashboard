import 'dart:convert';

import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/material.dart'
    show InputDecoration, OutlineInputBorder, TextField;
import 'package:provider/provider.dart';

import '../../../domain/entities/asset_lookup_kind.dart';
import '../../../domain/entities/asset_lookup_row.dart';
import '../../core/authenticated_media.dart';
import '../../core/browser_open_url.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/themes/app_theme.dart';
import '../../core/widgets/author_display.dart';
import '../../core/widgets/lookup_detail_scaffold.dart';
import '../../core/widgets/query_failure_pane.dart';
import '../../core/widgets/waveform_material_scope.dart';
import '../../navigation/app_coordinator.dart';
import '../screen_comment/screen_comment_binder.dart';
import '../screen_comment/screen_comment_session.dart';
import '../screen_comment/simple_screen_comment_panel.dart';
import 'asset_lookup_detail_view_model.dart';
import 'widgets/asset_preview_pane.dart';

class AssetLookupDetailScreen extends StatelessWidget {
  const AssetLookupDetailScreen({super.key, required this.assetId});

  final String assetId;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          locator<AssetLookupDetailViewModel>(param1: assetId)..load(),
      child: const _AssetLookupDetailBody(),
    );
  }
}

class _AssetLookupDetailBody extends StatelessWidget {
  const _AssetLookupDetailBody();

  Future<void> _didTapDelete(
    BuildContext context,
    AssetLookupRow asset,
    AssetLookupDetailViewModel viewModel,
    AppCoordinator coordinator,
  ) async {
    var error = '';
    var busy = false;
    final deleted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return ContentDialog(
              title: Text(
                '파일 ${asset.assetId}를 지울까요?',
                style: const TextStyle(fontSize: 16),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text('행과 저장된 파일이 지워집니다. 되돌릴 수 없습니다.'),
                  if (error.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(error, style: TextStyle(color: Colors.red)),
                  ],
                ],
              ),
              actions: [
                Button(
                  onPressed: busy
                      ? null
                      : () => Navigator.of(dialogContext).pop(false),
                  child: const Text('취소'),
                ),
                FilledButton(
                  onPressed: busy
                      ? null
                      : () async {
                          setDialogState(() {
                            busy = true;
                            error = '';
                          });
                          try {
                            await viewModel.deleteAsset();
                            if (dialogContext.mounted) {
                              Navigator.of(dialogContext).pop(true);
                            }
                          } catch (e) {
                            setDialogState(() {
                              busy = false;
                              error = '$e';
                            });
                          }
                        },
                  child: const Text('지우기'),
                ),
              ],
            );
          },
        );
      },
    );
    if (deleted == true && context.mounted) {
      coordinator.didTapBackFromLookupDetail();
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AssetLookupDetailViewModel>();
    final coordinator = context.read<AppCoordinator>();
    final asset = viewModel.asset;
    final kindLabel = asset == null
        ? '파일'
        : AssetLookupKindOption.labelOf(asset.kindCode);
    final assetId = viewModel.assetId;
    return ScreenCommentBinder(
      screen: 'asset',
      takeContext: () {
        final row = <String, Object?>{'t_ms': 0, 'screen': 'asset'};
        final id = int.tryParse(assetId);
        if (id != null && id != 0) {
          row['media'] = {'asset_id': id};
        }
        return [row];
      },
      child: LookupDetailScaffold(
        title: asset == null ? '파일 상세' : '$kindLabel ${asset.assetId}',
        subtitle: '',
        onBack: coordinator.didTapBackFromLookupDetail,
        actions: [
        if (asset != null && asset.contentUrl.isNotEmpty)
          Button(
            onPressed: () async {
              FocusManager.instance.primaryFocus?.unfocus();
              final name = asset.fileName.trim().isEmpty
                  ? asset.assetId
                  : asset.fileName;
              if (isWebInMemoryMediaTooLarge(asset.sizeBytes)) {
                if (!context.mounted) {
                  return;
                }
                await displayInfoBar(
                  context,
                  builder: (context, close) {
                    return InfoBar(
                      title: const Text('내려받기'),
                      content: Text(
                        webInMemoryMediaTooLargeMessage(asset.sizeBytes),
                      ),
                      severity: InfoBarSeverity.warning,
                      onClose: close,
                    );
                  },
                );
                return;
              }
              final error = await downloadBrowserUrl(
                asset.contentUrl,
                fileName: name,
              );
              if (error == null || !context.mounted) {
                return;
              }
              await displayInfoBar(
                context,
                builder: (context, close) {
                  return InfoBar(
                    title: const Text('내려받기'),
                    content: Text(error),
                    severity: InfoBarSeverity.warning,
                    onClose: close,
                  );
                },
              );
            },
            child: const Text('내려받기'),
          ),
        const SizedBox(width: 8),
        Button(
          onPressed: asset == null
              ? null
              : () => _didTapDelete(context, asset, viewModel, coordinator),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(AppTheme.STATUS_ERROR),
          ),
          child: const Text('지우기'),
        ),
      ],
        body: _body(context, viewModel, coordinator),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    AssetLookupDetailViewModel viewModel,
    AppCoordinator coordinator,
  ) {
    if (viewModel.isLoading && viewModel.asset == null) {
      return const Center(child: ProgressRing());
    }
    if (viewModel.hasError) {
      return QueryFailurePane(
        title: '조회 실패',
        message: viewModel.errorMessage,
        onRetry: viewModel.load,
      );
    }
    final asset = viewModel.asset;
    if (asset == null) {
      return const InfoBar(
        title: Text('파일 없음'),
        severity: InfoBarSeverity.warning,
      );
    }
    return ListView(
      children: [
        Text(
          asset.fileName,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 12),
        AssetPreviewPane(asset: asset, readContent: viewModel.readContent),
        const SizedBox(height: 12),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppTheme.SURFACE_RAISED,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: const Color(0xFF3E424A)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Text(
                      '주제·상황',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Tooltip(
                      message: '주제·상황·기록 시각 수정',
                      child: IconButton(
                        icon: const Icon(FluentIcons.edit, size: 14),
                        onPressed: () =>
                            _didTapEditSubjectSituation(context, asset),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _LabeledTextBlock(label: '주제', value: asset.subject),
                const SizedBox(height: 12),
                _LabeledTextBlock(label: '상황', value: asset.situation),
                const SizedBox(height: 12),
                _LabeledTextBlock(
                  label: '기록 시작 시각',
                  value: asset.recordedAt == null
                      ? '—'
                      : DashboardFormatters.dateTime(asset.recordedAt!),
                ),
                const SizedBox(height: 12),
                LookupDetailKvGrid(
                  entries: [
                    (
                      '작성자',
                      authorDisplayLabel(asset.createdByDisplayName),
                    ),
                    (
                      '수정자',
                      authorDisplayLabel(asset.updatedByDisplayName),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        LookupDetailSectionTitle(
          '후처리',
          trailing: asset.postprocess.isFailed
              ? Button(
                  onPressed: viewModel.isRetryingPostprocess
                      ? null
                      : () => _didTapRetryPostprocess(context, viewModel),
                  child: Text(
                    viewModel.isRetryingPostprocess ? '다시 거는 중…' : '후처리 다시 걸기',
                  ),
                )
              : null,
        ),
        if (asset.postprocess.isEmpty)
          Text(
            '후처리 없음',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          )
        else
          LookupDetailKvGrid(
            entries: [
              (
                '상태',
                AssetPostprocessStatusOption.labelOf(
                  asset.postprocess.statusCode,
                ),
              ),
              (
                '실행 번호',
                asset.postprocess.runId.isEmpty ? '—' : asset.postprocess.runId,
              ),
              if (asset.postprocess.errorMessage.isNotEmpty)
                ('사유', asset.postprocess.errorMessage),
            ],
          ),
        if (asset.displayFields.isNotEmpty) ...[
          const LookupDetailSectionTitle('정보'),
          LookupDetailKvGrid(
            entries: [
              for (final field in asset.displayFields)
                (field.label, field.value),
            ],
          ),
        ],
        if (asset.propertiesJson.isNotEmpty) ...[
          const SizedBox(height: 8),
          Expander(
            header: const Text('원래 properties 보기'),
            content: SelectableText(
              _prettyPropertiesJson(asset.propertiesJson),
              style: const TextStyle(fontSize: 12, fontFamily: 'monospace'),
            ),
          ),
        ],
        const SizedBox(height: 8),
        if (asset.provenanceSummary.isNotEmpty)
          InfoBar(
            title: const Text('만든 경위'),
            content: Text(
              '${asset.provenanceSummary}'
              '${asset.parentAssetId.isEmpty ? '' : '\n부모 ${asset.parentAssetId}'}',
            ),
            severity: InfoBarSeverity.info,
          )
        else
          Text(
            '원본 업로드(만든 경위 없음)',
            style: TextStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
        LookupDetailSectionTitle(
          '붙은 작업',
          trailing: viewModel.jobs.isEmpty
              ? Button(onPressed: null, child: const Text('작업에 붙이기'))
              : null,
        ),
        LookupDetailPlainTable(
          headers: const ['공통키', '이음부', '작업일시', '패스'],
          emptyText: '작업 미지정',
          rows: [
            for (final job in viewModel.jobs)
              [
                job.commonKey,
                job.jointNo,
                DashboardFormatters.dateTime(job.workedAt),
                '—',
              ],
          ],
          onRowTap: (index) {
            coordinator.didTapOpenWorkDetail(
              context,
              jobId: viewModel.jobs[index].jobId,
            );
          },
        ),
        const SizedBox(height: 16),
        SimpleScreenCommentPanel(
          assetId: viewModel.assetId,
          reloadCount: context.select<ScreenCommentSession, int>(
            (session) => session.listReloadToken,
          ),
          listHeight: 240,
        ),
      ],
    );
  }
}

Future<void> _didTapRetryPostprocess(
  BuildContext context,
  AssetLookupDetailViewModel viewModel,
) async {
  final notice = await viewModel.retryPostprocess();
  if (notice == null || !context.mounted) {
    return;
  }
  await displayInfoBar(
    context,
    builder: (context, close) {
      return InfoBar(
        title: Text(notice.title),
        content: Text(notice.message),
        severity: notice.severity,
        onClose: close,
      );
    },
  );
}

Future<void> _didTapEditSubjectSituation(
  BuildContext context,
  AssetLookupRow asset,
) async {
  final viewModel = context.read<AssetLookupDetailViewModel>();
  final subjectController = TextEditingController(text: asset.subject);
  final situationController = TextEditingController(text: asset.situation);
  final recordedController = TextEditingController(
    text: asset.recordedAt == null
        ? ''
        : DashboardFormatters.dateTime(asset.recordedAt!),
  );
  var error = '';
  var busy = false;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return ContentDialog(
            title: const Text('주제·상황·기록 시각'),
            content: SizedBox(
              width: 420,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  InfoLabel(
                    label: '주제',
                    child: _MultilineTextInput(
                      controller: subjectController,
                      enabled: !busy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InfoLabel(
                    label: '상황',
                    child: _MultilineTextInput(
                      controller: situationController,
                      enabled: !busy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  InfoLabel(
                    label: '기록 시작 시각',
                    child: _MultilineTextInput(
                      controller: recordedController,
                      enabled: !busy,
                      minLines: 1,
                      maxLines: 1,
                      hintText: '2026-09-16 13:38:53',
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '시각을 고치면 자동 배치 클립을 다시 놓습니다(사람이 손댄 클립은 그대로).',
                    style: TextStyle(fontSize: 12),
                  ),
                  if (error.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(error, style: TextStyle(color: Colors.red)),
                  ],
                ],
              ),
            ),
            actions: [
              Button(
                onPressed: busy
                    ? null
                    : () => Navigator.of(dialogContext).pop(),
                child: const Text('취소'),
              ),
              FilledButton(
                onPressed: busy
                    ? null
                    : () async {
                        FocusManager.instance.primaryFocus?.unfocus();
                        setDialogState(() {
                          busy = true;
                          error = '';
                        });
                        try {
                          final timeText = recordedController.text.trim();
                          DateTime? recordedAt;
                          if (timeText.isNotEmpty) {
                            recordedAt = DateTime.tryParse(
                              timeText.contains('T')
                                  ? timeText
                                  : timeText.replaceFirst(' ', 'T'),
                            );
                            if (recordedAt == null) {
                              throw ArgumentError('기록 시각 형식이 올바르지 않습니다.');
                            }
                          }
                          await viewModel.updateSubjectSituation(
                            subject: subjectController.text.trim(),
                            situation: situationController.text.trim(),
                            recordedAt: recordedAt,
                          );
                          if (dialogContext.mounted) {
                            Navigator.of(dialogContext).pop();
                          }
                        } catch (e) {
                          setDialogState(() {
                            busy = false;
                            error = e.toString();
                          });
                        }
                      },
                child: const Text('저장'),
              ),
            ],
          );
        },
      );
    },
  );
  subjectController.dispose();
  situationController.dispose();
  recordedController.dispose();
}

class _LabeledTextBlock extends StatelessWidget {
  const _LabeledTextBlock({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: AppTheme.STATUS_OFF),
        ),
        const SizedBox(height: 2),
        SelectableText(
          value.isEmpty ? '—' : value,
          style: const TextStyle(fontSize: 13),
        ),
      ],
    );
  }
}

class _MultilineTextInput extends StatelessWidget {
  const _MultilineTextInput({
    required this.controller,
    required this.enabled,
    this.minLines = 2,
    this.maxLines = 6,
    this.hintText,
  });

  final TextEditingController controller;
  final bool enabled;
  final int minLines;
  final int maxLines;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return WaveformMaterialScope(
      child: TextField(
        controller: controller,
        enabled: enabled,
        minLines: minLines,
        maxLines: maxLines,
        style: const TextStyle(color: AppTheme.INK, fontSize: 13),
        cursorColor: AppTheme.ACCENT_STEEL,
        decoration: InputDecoration(
          isDense: true,
          hintText: hintText,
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
    );
  }
}

String _prettyPropertiesJson(String propertiesJson) {
  try {
    final decoded = jsonDecode(propertiesJson);
    return const JsonEncoder.withIndent('  ').convert(decoded);
  } on FormatException {
    return propertiesJson;
  }
}
