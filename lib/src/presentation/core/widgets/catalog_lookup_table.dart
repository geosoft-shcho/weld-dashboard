import 'package:fluent_ui/fluent_ui.dart';

import '../themes/app_theme.dart';

class CatalogLookupFrame extends StatelessWidget {
  const CatalogLookupFrame({
    super.key,
    required this.filters,
    required this.body,
    this.tableHeader,
    this.filterActions,
  });

  final List<Widget> filters;
  final Widget body;
  final Widget? tableHeader;

  /// 조회·초기화 등. [CollectionCommandBar]처럼 필터 왼쪽·버튼 오른쪽에 둔다.
  final Widget? filterActions;

  static const double _gap = 8;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _filtersBar(),
        if (tableHeader != null) ...[const SizedBox(height: 12), tableHeader!],
        const SizedBox(height: 12),
        Expanded(child: body),
      ],
    );
  }

  Widget _filtersBar() {
    final filtersWrap = Wrap(
      spacing: _gap,
      runSpacing: _gap,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: filters,
    );
    final actions = filterActions;
    final content = actions == null
        ? filtersWrap
        : Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: filtersWrap),
              const SizedBox(width: _gap),
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: actions,
              ),
            ],
          );
    return CommandBarCard(
      padding: const EdgeInsets.all(12),
      child: content,
    );
  }
}

/// 카탈로그 조회 필터 줄 끝의 조회·초기화. pending/미적용 표시는 두지 않는다.
class CatalogLookupFilterActions extends StatelessWidget {
  const CatalogLookupFilterActions({
    super.key,
    required this.onQuery,
    required this.onReset,
  });

  final VoidCallback onQuery;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton(
          onPressed: onQuery,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.search, size: 14),
              SizedBox(width: 6),
              Text('조회'),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Button(
          onPressed: onReset,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.clear_filter, size: 14),
              SizedBox(width: 6),
              Text('초기화'),
            ],
          ),
        ),
      ],
    );
  }
}

class LookupTableHeader extends StatelessWidget {
  const LookupTableHeader({
    super.key,
    required this.label,
    required this.count,
    required this.actionText,
    this.onAction,
    this.secondaryActionText,
    this.onSecondaryAction,
  });

  final String label;
  final int count;
  final String actionText;
  final VoidCallback? onAction;
  final String? secondaryActionText;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('$label 검색 결과 $count건', style: const TextStyle(fontSize: 12)),
        const Spacer(),
        if (secondaryActionText != null && onSecondaryAction != null) ...[
          Button(
            onPressed: onSecondaryAction,
            child: Text(secondaryActionText!),
          ),
          const SizedBox(width: 8),
        ],
        FilledButton(onPressed: onAction, child: Text(actionText)),
      ],
    );
  }
}

class CatalogLookupTable extends StatefulWidget {
  const CatalogLookupTable({
    super.key,
    required this.headers,
    required this.columnFlexes,
    required this.rows,
    required this.emptyTitle,
    this.onRowTap,
    this.onNearEnd,
    this.isLoadingMore = false,
    this.actionsHeader = '동작',
    this.actionsBuilder,
    this.leadingHeader,
    this.leadingBuilder,
    this.cellBuilder,
  });

  final List<String> headers;
  final List<int> columnFlexes;
  final List<List<String>> rows;
  final String emptyTitle;
  final ValueChanged<int>? onRowTap;
  final VoidCallback? onNearEnd;
  final bool isLoadingMore;

  /// [actionsBuilder]가 있을 때만 헤더·행 오른쪽에 쓴다.
  /// 열 너비는 flex가 아니라 본문 동작 위젯 컨텐츠 너비다.
  final String actionsHeader;
  final Widget? Function(BuildContext context, int index)? actionsBuilder;

  /// [leadingBuilder]가 있을 때만 헤더·행 왼쪽에 쓴다.
  /// 열 너비는 flex가 아니라 헤더·행 공통 고정 슬롯이다.
  final Widget? leadingHeader;
  final Widget? Function(BuildContext context, int index)? leadingBuilder;

  /// non-null이면 해당 셀은 문자열 대신 이 위젯을 쓴다(헤더 제외).
  final Widget? Function(BuildContext context, int rowIndex, int columnIndex)?
  cellBuilder;

  @override
  State<CatalogLookupTable> createState() => _CatalogLookupTableState();
}

class _CatalogLookupTableState extends State<CatalogLookupTable> {
  final ScrollController _scrollController = ScrollController();

  bool get _hasActions => widget.actionsBuilder != null;

  bool get _hasLeading => widget.leadingBuilder != null;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryLoadMore());
  }

  @override
  void didUpdateWidget(covariant CatalogLookupTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.rows.length != widget.rows.length ||
        oldWidget.isLoadingMore != widget.isLoadingMore) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _tryLoadMore());
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (widget.onNearEnd == null || !_scrollController.hasClients) {
      return;
    }
    if (_scrollController.position.extentAfter < 120) {
      widget.onNearEnd!();
    }
  }

  /// 첫 페이지가 뷰포트에 다 들어가면 스크롤이 생기지 않아 이어받기가 멈춘다.
  void _tryLoadMore() {
    if (!mounted ||
        widget.onNearEnd == null ||
        !_scrollController.hasClients ||
        widget.isLoadingMore) {
      return;
    }
    if (_scrollController.position.maxScrollExtent <= 0) {
      widget.onNearEnd!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LookupRow(
          cells: widget.headers,
          flexes: widget.columnFlexes,
          isHeader: true,
          leading: _hasLeading ? widget.leadingHeader : null,
          actionsHeader: _hasActions ? widget.actionsHeader : null,
          actions: _hasActions && widget.rows.isNotEmpty
              ? (widget.actionsBuilder!(context, 0) ?? const SizedBox.shrink())
              : null,
        ),
        if (widget.rows.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: InfoBar(
              title: Text(widget.emptyTitle),
              severity: InfoBarSeverity.warning,
            ),
          )
        else
          Expanded(
            child: Scrollbar(
              controller: _scrollController,
              child: ListView.builder(
                controller: _scrollController,
                primary: false,
                itemCount: widget.rows.length + 1,
                itemBuilder: (context, index) {
                  if (index == widget.rows.length) {
                    if (!widget.isLoadingMore) {
                      return const SizedBox(height: 8);
                    }
                    return const Padding(
                      padding: EdgeInsets.all(12),
                      child: Center(child: ProgressRing(strokeWidth: 2)),
                    );
                  }
                  final leading = _hasLeading
                      ? (widget.leadingBuilder!(context, index) ??
                            const SizedBox.shrink())
                      : null;
                  final actions = _hasActions
                      ? (widget.actionsBuilder!(context, index) ??
                            const SizedBox.shrink())
                      : null;
                  return ColoredBox(
                    color: AppTheme.tableRowColor(index: index, hovered: false),
                    child: _LookupRow(
                      cells: widget.rows[index],
                      flexes: widget.columnFlexes,
                      onCellsTap: widget.onRowTap == null
                          ? null
                          : () => widget.onRowTap!(index),
                      leading: leading,
                      actions: actions,
                      cellBuilder: widget.cellBuilder == null
                          ? null
                          : (columnIndex) => widget.cellBuilder!(
                              context,
                              index,
                              columnIndex,
                            ),
                    ),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}

class _LookupRow extends StatelessWidget {
  const _LookupRow({
    required this.cells,
    required this.flexes,
    this.isHeader = false,
    this.onCellsTap,
    this.leading,
    this.actions,
    this.actionsHeader,
    this.cellBuilder,
  });

  static const double _leadingSlotWidth = 32;

  final List<String> cells;
  final List<int> flexes;
  final bool isHeader;
  final VoidCallback? onCellsTap;
  final Widget? leading;
  final Widget? actions;
  final String? actionsHeader;
  final Widget? Function(int columnIndex)? cellBuilder;

  @override
  Widget build(BuildContext context) {
    final showLeading = leading != null;
    final showActions = actions != null || actionsHeader != null;
    var cellsFlex = 0;
    for (var index = 0; index < cells.length; index++) {
      cellsFlex += index < flexes.length ? flexes[index] : 1;
    }
    if (cellsFlex < 1) {
      cellsFlex = 1;
    }

    final textCells = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (var index = 0; index < cells.length; index++)
          Expanded(
            flex: index < flexes.length ? flexes[index] : 1,
            child: _cellAt(index),
          ),
      ],
    );

    final textArea = isHeader || onCellsTap == null
        ? textCells
        : HoverButton(
            onPressed: onCellsTap,
            builder: (context, states) {
              return ColoredBox(
                color: states.contains(WidgetState.hovered)
                    ? AppTheme.SURFACE_RAISED.withValues(alpha: 0.35)
                    : const Color(0x00000000),
                child: textCells,
              );
            },
          );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isHeader ? const Color(0xFF32363C) : const Color(0x00000000),
        border: const Border(bottom: BorderSide(color: Color(0xFF3E424A))),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (showLeading)
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: SizedBox(
                  width: _leadingSlotWidth,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: leading ?? const SizedBox.shrink(),
                  ),
                ),
              ),
            Expanded(flex: cellsFlex, child: textArea),
            if (showActions) _actionsCell(),
          ],
        ),
      ),
    );
  }

  Widget _cellAt(int index) {
    final custom = isHeader ? null : cellBuilder?.call(index);
    if (custom != null) {
      return Align(alignment: Alignment.centerLeft, child: custom);
    }
    return Text(
      cells[index].isEmpty ? '—' : cells[index],
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 13,
        fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
      ),
    );
  }

  Widget _actionsCell() {
    if (!isHeader) {
      return Padding(
        padding: const EdgeInsets.only(left: 8),
        child: actions ?? const SizedBox.shrink(),
      );
    }

    final label = Text(
      actionsHeader ?? '',
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      overflow: TextOverflow.ellipsis,
    );
    final sample = actions;
    if (sample == null) {
      return Padding(padding: const EdgeInsets.only(left: 8), child: label);
    }

    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Stack(
        children: [
          IgnorePointer(child: Opacity(opacity: 0, child: sample)),
          Positioned.fill(
            child: Align(alignment: Alignment.centerLeft, child: label),
          ),
        ],
      ),
    );
  }
}
