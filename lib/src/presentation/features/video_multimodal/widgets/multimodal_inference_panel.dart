import 'package:flutter/material.dart';

import '../../../core/themes/app_theme.dart';
import '../../../core/widgets/waveform_material_scope.dart';
import '../video_multimodal_view_model.dart';

class MultimodalInferencePanel extends StatelessWidget {
  const MultimodalInferencePanel({super.key, required this.viewModel});

  static const double PANEL_WIDTH = 340;

  final VideoMultimodalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    if (!viewModel.isInferenceVisible) {
      return const SizedBox.shrink();
    }
    final phase = viewModel.inferencePhase;
    final isBusy =
        phase == InferencePanelPhase.queued ||
        phase == InferencePanelPhase.running;
    final statusColor = _statusColor(phase);
    return Positioned(
      left: viewModel.inferenceOffsetX,
      top: viewModel.inferenceOffsetY,
      child: WaveformMaterialScope(
        child: Material(
          color: AppTheme.SURFACE_RAISED,
          elevation: 6,
          shadowColor: Colors.black.withValues(alpha: 0.45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: AppTheme.INK.withValues(alpha: 0.12),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: PANEL_WIDTH,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onPanUpdate: (details) => viewModel.didMoveInference(
                    details.delta.dx,
                    details.delta.dy,
                  ),
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.only(left: 10, right: 4),
                    decoration: BoxDecoration(
                      color: AppTheme.SURFACE,
                      border: Border(
                        bottom: BorderSide(
                          color: AppTheme.INK.withValues(alpha: 0.08),
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.drag_indicator,
                          size: 16,
                          color: AppTheme.INK.withValues(alpha: 0.45),
                        ),
                        const SizedBox(width: 6),
                        _StatusGlyph(
                          isBusy: isBusy,
                          color: statusColor,
                          failed: phase == InferencePanelPhase.failed,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '추론 진행',
                            style: TextStyle(
                              color: AppTheme.INK,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: viewModel.isInferenceMinimized
                              ? '펼치기'
                              : '접기',
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          onPressed: viewModel.didToggleInferenceMinimized,
                          icon: Icon(
                            viewModel.isInferenceMinimized
                                ? Icons.keyboard_arrow_down
                                : Icons.keyboard_arrow_up,
                            size: 18,
                            color: AppTheme.INK.withValues(alpha: 0.7),
                          ),
                        ),
                        IconButton(
                          tooltip: '닫기',
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(
                            minWidth: 32,
                            minHeight: 32,
                          ),
                          onPressed: viewModel.didCloseInference,
                          icon: Icon(
                            Icons.close,
                            size: 16,
                            color: AppTheme.INK.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (!viewModel.isInferenceMinimized)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          viewModel.inferenceModelName,
                          style: const TextStyle(
                            color: AppTheme.INK,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: _PhaseChip(
                            label: _phaseLabel(phase),
                            color: statusColor,
                          ),
                        ),
                        if (_caption(phase, viewModel).isNotEmpty) ...[
                          const SizedBox(height: 8),
                          Text(
                            _caption(phase, viewModel),
                            style: TextStyle(
                              color: AppTheme.INK.withValues(alpha: 0.62),
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ],
                        if (phase == InferencePanelPhase.running) ...[
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              value: viewModel.inferenceProgressValue,
                              minHeight: 3,
                              backgroundColor:
                                  AppTheme.INK.withValues(alpha: 0.1),
                              color: statusColor,
                            ),
                          ),
                          if (viewModel.inferenceRemainingLabel.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Text(
                              viewModel.inferenceRemainingLabel,
                              style: TextStyle(
                                color: AppTheme.INK.withValues(alpha: 0.55),
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ] else if (isBusy) ...[
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(2),
                            child: LinearProgressIndicator(
                              minHeight: 3,
                              backgroundColor:
                                  AppTheme.INK.withValues(alpha: 0.1),
                              color: statusColor,
                            ),
                          ),
                        ],
                        if (isBusy && viewModel.canCancelInference)
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: viewModel.didCancelInference,
                              style: TextButton.styleFrom(
                                foregroundColor: AppTheme.INK.withValues(
                                  alpha: 0.75,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                textStyle: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              child: const Text('취소'),
                            ),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Color _statusColor(InferencePanelPhase phase) {
    switch (phase) {
      case InferencePanelPhase.queued:
        return AppTheme.STATUS_WARN;
      case InferencePanelPhase.running:
        return AppTheme.ACCENT_STEEL;
      case InferencePanelPhase.failed:
        return AppTheme.STATUS_ERROR;
      case InferencePanelPhase.hidden:
        return AppTheme.STATUS_OFF;
    }
  }

  static String _phaseLabel(InferencePanelPhase phase) {
    switch (phase) {
      case InferencePanelPhase.queued:
        return '대기';
      case InferencePanelPhase.running:
        return '진행';
      case InferencePanelPhase.failed:
        return '실패';
      case InferencePanelPhase.hidden:
        return '';
    }
  }

  static String _caption(
    InferencePanelPhase phase,
    VideoMultimodalViewModel viewModel,
  ) {
    switch (phase) {
      case InferencePanelPhase.queued:
        return viewModel.inferenceMessage.trim();
      case InferencePanelPhase.failed:
        return viewModel.inferenceMessage.trim();
      case InferencePanelPhase.running:
      case InferencePanelPhase.hidden:
        return '';
    }
  }
}

class _StatusGlyph extends StatelessWidget {
  const _StatusGlyph({
    required this.isBusy,
    required this.color,
    required this.failed,
  });

  final bool isBusy;
  final Color color;
  final bool failed;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return SizedBox(
        width: 14,
        height: 14,
        child: CircularProgressIndicator(
          strokeWidth: 1.8,
          color: color,
        ),
      );
    }
    if (failed) {
      return Icon(Icons.error_outline, size: 15, color: color);
    }
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

class _PhaseChip extends StatelessWidget {
  const _PhaseChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
