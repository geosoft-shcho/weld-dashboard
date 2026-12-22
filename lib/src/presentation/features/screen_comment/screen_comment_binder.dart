import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/screen_comment.dart';
import 'screen_comment_session.dart';

/// 활성 화면이 [ScreenCommentSession]에 job/pass/context를 등록한다.
class ScreenCommentBinder extends StatefulWidget {
  const ScreenCommentBinder({
    super.key,
    required this.screen,
    required this.child,
    this.jobId = '',
    this.passId = '',
    this.placesOnTimeline = false,
    this.capturesScreenComment = true,
    this.takeContext,
    this.takeTargets,
    this.canSelectCommentTargets,
    this.isCommentTargetSelectMode,
    this.onToggleCommentTargetSelect,
    this.onRemoveCommentTarget,
    this.onCommentComposeClosed,
    this.onRecordingStarted,
    this.onRecordingPlaced,
    this.onUploaded,
    this.onUploadCompleted,
    this.onCommentListReloaded,
  });

  final String screen;
  final String jobId;
  final String passId;
  final bool placesOnTimeline;
  final bool capturesScreenComment;
  final List<Map<String, Object?>> Function()? takeContext;
  final List<ScreenCommentTarget> Function()? takeTargets;
  final bool Function()? canSelectCommentTargets;
  final bool Function()? isCommentTargetSelectMode;
  final void Function()? onToggleCommentTargetSelect;
  final void Function(ScreenCommentTarget target)? onRemoveCommentTarget;
  final void Function()? onCommentComposeClosed;
  final void Function()? onRecordingStarted;
  final Future<void> Function({required String assetId, required bool isVideo})?
  onRecordingPlaced;
  final Future<void> Function()? onUploaded;
  final Future<void> Function()? onUploadCompleted;
  final void Function()? onCommentListReloaded;
  final Widget child;

  @override
  State<ScreenCommentBinder> createState() => _ScreenCommentBinderState();
}

class _ScreenCommentBinderState extends State<ScreenCommentBinder> {
  ScreenCommentSession? _session;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _session = context.read<ScreenCommentSession>();
    _bind();
  }

  @override
  void didUpdateWidget(covariant ScreenCommentBinder oldWidget) {
    super.didUpdateWidget(oldWidget);
    _bind();
  }

  @override
  void dispose() {
    _session?.unbind(this);
    super.dispose();
  }

  void _bind() {
    _session?.bind(
      owner: this,
      screen: widget.screen,
      jobId: widget.jobId,
      passId: widget.passId,
      placesOnTimeline: widget.placesOnTimeline,
      capturesScreenComment: widget.capturesScreenComment,
      takeContext: widget.takeContext,
      takeTargets: widget.takeTargets,
      canSelectCommentTargets: widget.canSelectCommentTargets,
      isCommentTargetSelectMode: widget.isCommentTargetSelectMode,
      onToggleCommentTargetSelect: widget.onToggleCommentTargetSelect,
      onRemoveCommentTarget: widget.onRemoveCommentTarget,
      onCommentComposeClosed: widget.onCommentComposeClosed,
      onRecordingStarted: widget.onRecordingStarted,
      onRecordingPlaced: widget.onRecordingPlaced,
      onUploaded: widget.onUploaded,
      onUploadCompleted: widget.onUploadCompleted,
      onCommentListReloaded: widget.onCommentListReloaded,
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
