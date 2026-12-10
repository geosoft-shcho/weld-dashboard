import 'package:fluent_ui/fluent_ui.dart';

import '../themes/app_theme.dart';
import 'section_empty_placeholder.dart';

/// 공통 컨텍스트 카드 UI: 각 상세 화면이 전달한 `(라벨, 값)` 목록을 카드 형태로 표시한다.
class ContextSummaryBar extends StatelessWidget {
  const ContextSummaryBar({
    super.key,
    required this.entries,
    this.emptyTitle = '컨텍스트 없음',
    this.emptyMessage = '이 작업에 표시할 공사·작업자·장비 정보가 없습니다.',
  });

  final List<(String, String)>? entries;
  final String emptyTitle;
  final String emptyMessage;

  static const Color _BORDER = Color(0xFF3E424A);

  @override
  Widget build(BuildContext context) {
    final entries = this.entries;
    if (entries == null || entries.isEmpty) {
      return SectionEmptyPlaceholder(
        title: emptyTitle,
        message: emptyMessage,
      );
    }
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.SURFACE_RAISED,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: _BORDER),
      ),
      child: Wrap(
        spacing: 24,
        runSpacing: 12,
        children: [for (final entry in entries) _pair(entry.$1, entry.$2)],
      ),
    );
  }

  Widget _pair(String label, String value) {
    final trimmed = value.trim();
    return SizedBox(
      width: 280,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: AppTheme.STATUS_OFF),
          ),
          const SizedBox(height: 2),
          Text(
            trimmed.isEmpty ? '—' : trimmed,
            style: const TextStyle(fontSize: 13),
          ),
        ],
      ),
    );
  }
}
