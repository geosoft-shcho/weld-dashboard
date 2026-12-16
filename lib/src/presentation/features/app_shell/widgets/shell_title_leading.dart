import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../navigation/app_coordinator.dart';

/// Leading chrome for [ShellScreen]: menu toggle + app title on one row.
class ShellTitleLeading extends StatelessWidget {
  const ShellTitleLeading({super.key, required this.onTogglePane});

  final VoidCallback onTogglePane;

  static const String APP_TITLE = 'tks.faivv.ai';

  @override
  Widget build(BuildContext context) {
    final theme = FluentTheme.of(context);
    final pageTitle = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pageTitle,
    );
    final view = NavigationView.dataOf(context);
    final paneItemHeight =
        (kPaneItemMinHeight + theme.visualDensity.baseSizeAdjustment.dy)
            .clamp(0.0, double.infinity);
    final toggleWidth =
        view.pane?.size?.compactWidth ?? kCompactNavigationPaneWidth;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsetsDirectional.symmetric(horizontal: 6),
          constraints: BoxConstraints(
            minWidth: toggleWidth,
            maxWidth: toggleWidth,
            maxHeight: paneItemHeight,
          ),
          child: Tooltip(
            message: '메뉴 보기',
            child: IconButton(
              icon: const Icon(WindowsIcons.global_nav_button),
              onPressed: onTogglePane,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          pageTitle,
          style: theme.typography.body?.copyWith(
            color: theme.resources.textFillColorPrimary,
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
