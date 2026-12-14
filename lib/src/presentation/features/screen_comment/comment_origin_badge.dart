import 'package:fluent_ui/fluent_ui.dart';

import '../../core/themes/app_theme.dart';

/// 코멘트 origin 표시 뱃지. `_SttStatusBadge`와 같은 테두리·배경 패턴.
class CommentOriginBadge extends StatelessWidget {
  const CommentOriginBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final trimmed = label.trim();
    if (trimmed.isEmpty) {
      return const SizedBox.shrink();
    }
    final color = switch (trimmed) {
      '사람' => AppTheme.ACCENT_STEEL,
      'AI' => AppTheme.CHART_ROBOT,
      'AI · 사람 수정' => AppTheme.STATUS_WARN,
      _ => AppTheme.STATUS_OFF,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        border: Border.all(color: color.withValues(alpha: 0.55)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
        child: Text(
          trimmed,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}
