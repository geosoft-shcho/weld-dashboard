import 'package:flutter/material.dart';

import '../video_multimodal_view_model.dart';
import 'screen_comment_list.dart';
import 'side_panel_chrome.dart';

class CommentsSideBody extends StatefulWidget {
  const CommentsSideBody({
    super.key,
    required this.viewModel,
    required this.onClose,
  });

  final VideoMultimodalViewModel viewModel;
  final VoidCallback onClose;

  @override
  State<CommentsSideBody> createState() => _CommentsSideBodyState();
}

class _CommentsSideBodyState extends State<CommentsSideBody> {
  @override
  void initState() {
    super.initState();
    if (widget.viewModel.labelRoots.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        widget.viewModel.loadLabelSections();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = widget.viewModel;
    return SidePanelFrame(
      head: SidePanelHead(title: '코멘트', onClose: widget.onClose),
      body: ScreenCommentList(
        jobId: viewModel.jobId,
        onTimeline: true,
        includePlacements: true,
        reloadCount: viewModel.commentListReloadCount,
        selectedCommentId: viewModel.selectedCommentId,
        labelRoots: viewModel.labelRoots,
        onSelect: viewModel.didSelectSideComment,
        onPlay: viewModel.didSelectSideComment,
      ),
    );
  }
}
