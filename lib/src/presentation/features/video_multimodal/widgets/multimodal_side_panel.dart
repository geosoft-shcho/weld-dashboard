import 'package:flutter/material.dart';

import '../../../core/widgets/waveform_material_scope.dart';
import '../video_multimodal_view_model.dart';
import 'ask_side_body.dart';
import 'assets_side_body.dart';
import 'comments_side_body.dart';
import 'labels_side_body.dart';
import 'multimodal_studio_palette.dart';
import 'properties_side_body.dart';

class MultimodalSidePanel extends StatelessWidget {
  const MultimodalSidePanel({
    super.key,
    required this.viewModel,
    required this.onClose,
  });

  final VideoMultimodalViewModel viewModel;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final width = switch (viewModel.side) {
      VideoMultimodalSide.ask => 440.0,
      VideoMultimodalSide.assets => 440.0,
      VideoMultimodalSide.properties => 440.0,
      VideoMultimodalSide.comments => 440.0,
      _ => 320.0,
    };
    return WaveformMaterialScope(
      child: Material(
        color: MultimodalStudioPalette.PANEL_PAGE,
        child: SizedBox(
          width: width,
          child: switch (viewModel.side) {
            VideoMultimodalSide.assets => AssetsSideBody(
              viewModel: viewModel,
              onClose: onClose,
            ),
            VideoMultimodalSide.properties => PropertiesSideBody(
              viewModel: viewModel,
              onClose: onClose,
            ),
            VideoMultimodalSide.ask => AskSideBody(
              viewModel: viewModel,
              onClose: onClose,
            ),
            VideoMultimodalSide.labels => LabelsSideBody(
              viewModel: viewModel,
              onClose: onClose,
            ),
            VideoMultimodalSide.comments => CommentsSideBody(
              viewModel: viewModel,
              onClose: onClose,
            ),
            VideoMultimodalSide.none => const SizedBox.shrink(),
          },
        ),
      ),
    );
  }
}
