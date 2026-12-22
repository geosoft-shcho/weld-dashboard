import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/themes/app_theme.dart';
import '../../screen_comment/screen_comment_session.dart';
import '../../screen_comment/text_screen_comment_dialog.dart';
import '../video_caption.dart';
import '../video_multimodal_view_model.dart';
import '../video_overlay_frame.dart';
import 'multimodal_audio_player.dart';
import 'multimodal_video_player.dart';

class MultimodalVideoStage extends StatelessWidget {
  const MultimodalVideoStage({super.key, required this.viewModel});

  final VideoMultimodalViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        _stageBody(context),
        MultimodalAudioPlayer(
          mediaUrl: viewModel.coveringAudioMediaUrl,
          seekToMs: viewModel.coveringAudioSeekMilliseconds,
          playbackRate: viewModel.coveringAudioPlaybackRate,
          seekToken: viewModel.seekToken,
          playbackToken: viewModel.playbackToken,
          wantsPlayback: viewModel.wantsPlayback,
          isMuted: viewModel.isCoveringAudioMuted,
        ),
      ],
    );
  }

  Future<void> _didCommentAtPlayhead(
    BuildContext context, {
    required String clipId,
  }) async {
    final resolvedClipId = clipId.isNotEmpty
        ? clipId
        : viewModel.selectedClipId;
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didTogglePendingPointTarget(
        clipId: resolvedClipId,
        seconds: viewModel.playheadSeconds,
      );
      context.read<ScreenCommentSession>().didChangeCommentTargets();
      return;
    }
    viewModel.preparePointCommentContext(
      clipId: resolvedClipId,
      seconds: viewModel.playheadSeconds,
    );
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }

  Future<void> _didCommitStubBox(
    BuildContext context,
    StubVideoCommentBox box, {
    required String clipId,
  }) async {
    final resolvedClipId = clipId.isNotEmpty
        ? clipId
        : viewModel.selectedClipId;
    if (viewModel.isCommentTargetSelectMode) {
      viewModel.didAddPendingStageBoxTarget(clipId: resolvedClipId, box: box);
      context.read<ScreenCommentSession>().didChangeCommentTargets();
      return;
    }
    viewModel.prepareStageBoxCommentContext(
      clipId: resolvedClipId,
      seconds: box.playheadSeconds,
      box: box,
    );
    final didSave = await showTextScreenCommentDialog(context);
    if (!didSave) {
      viewModel.clearPendingCommentContext();
    }
  }

  Widget _stageBody(BuildContext context) {
    final theme = FluentTheme.of(context);
    if (viewModel.isLoading) {
      return const ColoredBox(
        color: AppTheme.SURFACE,
        child: Center(child: ProgressRing()),
      );
    }
    final monitoredTrackIds = viewModel.monitoredTrackIds;
    if (monitoredTrackIds.isEmpty) {
      return _singleLegacy(theme);
    }
    return ColoredBox(color: AppTheme.SURFACE, child: _grid(monitoredTrackIds));
  }

  /// 모니터 미선택 시: 기존과 같이 활성 트랙 영상 1칸.
  Widget _singleLegacy(FluentThemeData theme) {
    final video = viewModel.activeVideoBar;
    final trackId = viewModel.activeVideoTrackId;
    final showBanner = viewModel.showsMissingTargetVideoBanner || video == null;
    return ColoredBox(
      color: AppTheme.SURFACE,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (video != null)
            _player(
              trackId: trackId,
              clipId: video.attachmentId,
              mediaUrl: video.mediaUrl,
              seekToMs: viewModel.fileSeekMilliseconds(video),
              playbackRate: viewModel.playbackRateFor(video),
              contentEndMs: viewModel.fileContentEndMilliseconds(video),
              usesStepSeek: viewModel.doesPlaybackUseStepSeek(video),
              captions: viewModel.activeVideoCaptions,
              frames: viewModel.activeVideoOverlayFrames,
            ),
          if (showBanner)
            Positioned(
              left: 12,
              right: 12,
              bottom: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppTheme.SURFACE.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFF3E424A)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Text(
                    '고른 트랙에서 이 시각을 덮는 영상이 없습니다. '
                    '${viewModel.playheadLabel}',
                    style: theme.typography.caption,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _grid(List<String> trackIds) {
    final count = trackIds.length;
    if (count == 1) {
      return _slot(trackIds[0]);
    }
    if (count == 2) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _slot(trackIds[0])),
          Expanded(child: _slot(trackIds[1])),
        ],
      );
    }
    if (count == 3) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: _slot(trackIds[0])),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _slot(trackIds[1])),
                Expanded(child: _slot(trackIds[2])),
              ],
            ),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _slot(trackIds[0])),
              Expanded(child: _slot(trackIds[1])),
            ],
          ),
        ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: _slot(trackIds[2])),
              Expanded(child: _slot(trackIds[3])),
            ],
          ),
        ),
      ],
    );
  }

  Widget _slot(String trackId) {
    final focused = viewModel.isMonitorSlotFocused(trackId);
    final video = viewModel.videoBarForTrack(trackId);
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => viewModel.didTapFocusMonitorSlot(trackId),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(
            color: focused ? AppTheme.ACCENT_STEEL : const Color(0xFF3E424A),
            width: focused ? 2 : 1,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (video == null)
              ColoredBox(
                color: AppTheme.SURFACE,
                child: Center(
                  child: Text(
                    '이 시각에 영상 없음 · ${viewModel.playheadLabel}',
                    style: const TextStyle(color: AppTheme.INK, fontSize: 12),
                  ),
                ),
              )
            else
              _player(
                trackId: trackId,
                clipId: video.attachmentId,
                mediaUrl: video.mediaUrl,
                seekToMs: viewModel.fileSeekMilliseconds(video),
                playbackRate: viewModel.playbackRateFor(video),
                contentEndMs: viewModel.fileContentEndMilliseconds(video),
                usesStepSeek: viewModel.doesPlaybackUseStepSeek(video),
                captions: viewModel.captionsForTrack(trackId),
                frames: viewModel.overlayFramesForTrack(trackId),
              ),
            Positioned(
              left: 6,
              top: 6,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppTheme.SURFACE.withValues(alpha: 0.75),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  child: Text(
                    viewModel.monitorTrackLabel(trackId),
                    style: const TextStyle(color: AppTheme.INK, fontSize: 11),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _player({
    required String trackId,
    required String clipId,
    required String mediaUrl,
    required int seekToMs,
    required double playbackRate,
    required int? contentEndMs,
    required bool usesStepSeek,
    required List<VideoCaption> captions,
    required List<VideoOverlayFrame> frames,
  }) {
    return ColoredBox(
      color: AppTheme.SURFACE,
      child: Builder(
        builder: (context) {
          return MultimodalVideoPlayer(
            key: ValueKey(trackId.isEmpty ? 'legacy' : trackId),
            mediaUrl: mediaUrl,
            seekToMs: seekToMs,
            playbackRate: playbackRate,
            contentEndMs: contentEndMs,
            usesStepSeek: usesStepSeek,
            isAudioMuted: viewModel.isTrackAudioMuted(trackId),
            seekToken: viewModel.seekToken,
            playbackToken: viewModel.playbackToken,
            wantsPlayback: viewModel.wantsPlayback,
            captions: captions,
            frames: frames,
            stubCommentBoxes: viewModel.stageCommentBoxesForClip(clipId),
            stubCommentPlayheadSeconds: viewModel.playheadSeconds,
            onStubCommentBoxCommitted: (box) =>
                _didCommitStubBox(context, box, clipId: clipId),
            onStubCommentAtPlayhead: () =>
                _didCommentAtPlayhead(context, clipId: clipId),
            togglePlaybackHandler: viewModel.didTapTogglePlayback,
            onClock: (clock) {
              viewModel.didReceiveVideoClock(
                mediaUrl: mediaUrl,
                localSeconds: clock.position.inMilliseconds / 1000,
                isPlaying: clock.isPlaying,
                trackId: trackId,
              );
            },
          );
        },
      ),
    );
  }
}
