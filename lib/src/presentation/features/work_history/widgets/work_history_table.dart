import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../../domain/entities/work_history_board.dart';
import '../../../../domain/entities/work_history_item.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../../../core/themes/app_theme.dart';
import '../../../navigation/app_coordinator.dart';
import '../../auth/auth_session_view_model.dart';
import '../work_history_view_model.dart';

class WorkHistoryTable extends StatefulWidget {
  const WorkHistoryTable({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final WorkHistoryViewModel viewModel;
  final WorkHistoryBoard board;

  @override
  State<WorkHistoryTable> createState() => _WorkHistoryTableState();
}

class _WorkHistoryTableState extends State<WorkHistoryTable> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _tryLoadMore());
  }

  @override
  void didUpdateWidget(covariant WorkHistoryTable oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.board.visibleRows.length != widget.board.visibleRows.length ||
        oldWidget.board.totalCount != widget.board.totalCount) {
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
    if (!_scrollController.hasClients) {
      return;
    }
    if (_scrollController.position.extentAfter < 120) {
      widget.viewModel.didScrollNearEnd();
    }
  }

  void _tryLoadMore() {
    if (!mounted || !_scrollController.hasClients) {
      return;
    }
    if (widget.board.doesHaveMore &&
        _scrollController.position.maxScrollExtent <= 0) {
      widget.viewModel.didScrollNearEnd();
    }
  }

  @override
  Widget build(BuildContext context) {
    final board = widget.board;
    final viewModel = widget.viewModel;
    if (board.query.doesHaveInvalidDateRange) {
      return const Align(
        alignment: Alignment.topCenter,
        child: InfoBar(
          title: Text('기간 오류'),
          content: Text('시작일이 종료일보다 늦습니다.'),
          severity: InfoBarSeverity.error,
        ),
      );
    }
    if (board.totalCount == 0) {
      return Align(
        alignment: Alignment.topCenter,
        child: InfoBar(
          title: const Text('조건에 맞는 작업이 없습니다'),
          action: Button(
            onPressed: viewModel.didTapReset,
            child: const Text('필터 초기화'),
          ),
          severity: InfoBarSeverity.warning,
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _HeaderRow(),
        Expanded(
          child: ListView.builder(
            controller: _scrollController,
            itemCount: board.visibleRows.length + 1,
            itemBuilder: (context, index) {
              if (index == board.visibleRows.length) {
                return _Footer(
                  board: board,
                  isLoadingMore: viewModel.isLoadingMore,
                );
              }
              return _DataRow(
                index: index,
                item: board.visibleRows[index],
                isSelected:
                    board.visibleRows[index].jobId == board.query.selectedJobId,
                viewModel: viewModel,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        color: Color(0xFF32363C),
        border: Border(bottom: BorderSide(color: Color(0xFF3E424A))),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Row(
          children: [
            _Cell('공통키', flex: 13, isHeader: true),
            _Cell('품목', flex: 13, isHeader: true),
            _Cell('이음부', flex: 11, isHeader: true),
            _Cell('작업자', flex: 8, isHeader: true),
            _Cell('작업일시', flex: 11, isHeader: true),
            _Cell('패스', flex: 5, isHeader: true),
            _Cell('첨부', flex: 5, isHeader: true),
            _Cell('성적서', flex: 6, isHeader: true),
            _Cell('바로가기', flex: 28, isHeader: true),
          ],
        ),
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({
    required this.index,
    required this.item,
    required this.isSelected,
    required this.viewModel,
  });

  final int index;
  final WorkHistoryItem item;
  final bool isSelected;
  final WorkHistoryViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onSecondaryTap: () => _showMenu(context),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppTheme.tableRowColor(index: index, selected: isSelected),
          border: const Border(bottom: BorderSide(color: Color(0xFF3E424A))),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              Expanded(
                flex: 72,
                child: HoverButton(
                  onPressed: () => viewModel.didSelectRow(item.jobId),
                  builder: (context, states) {
                    final hovered = states.contains(WidgetState.hovered);
                    return ColoredBox(
                      color: AppTheme.tableRowColor(
                        index: index,
                        hovered: hovered,
                        selected: isSelected,
                      ),
                      child: Row(
                        children: [
                          _Cell(item.commonKey, flex: 13),
                          _Cell(_itemCell(item), flex: 13),
                          _Cell(item.jointNo, flex: 11),
                          _Cell(item.workerName, flex: 8),
                          _Cell(
                            DashboardFormatters.dateTime(item.workedAt),
                            flex: 11,
                          ),
                          _Cell('${item.passCount}', flex: 5),
                          _Cell(
                            item.doesHaveAttachments
                                ? '${item.attachmentCount}건'
                                : '—',
                            flex: 5,
                          ),
                          _Cell(item.hasReport ? '있음' : '—', flex: 6),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Expanded(
                flex: 28,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: [
                      _ActionIcon(
                        label: '작업 상세',
                        icon: FluentIcons.red_eye,
                        onPressed: () => _openDetail(context),
                      ),
                      _ActionIcon(
                        label: '패스 프로파일',
                        icon: FluentIcons.line_chart,
                        onPressed: () => _openPassProfile(context),
                      ),
                      _ActionIcon(
                        label: '품질 이슈',
                        icon: FluentIcons.report_document,
                        onPressed: () => _openQuality(context),
                      ),
                      if (context.select<AuthSessionViewModel, bool>(
                        (auth) => auth.canAccessVideoMultimodal,
                      ))
                        _ActionIcon(
                          label: '멀티모달',
                          icon: FluentIcons.video,
                          onPressed: () => _openVideoMultimodal(context),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context) {
    viewModel.didSelectRow(item.jobId);
    context.read<AppCoordinator>().didTapOpenWorkDetail(
      context,
      jobId: item.jobId,
    );
  }

  void _openPassProfile(BuildContext context) {
    viewModel.didSelectRow(item.jobId);
    context.read<AppCoordinator>().didTapOpenPassProfile(
      commonKey: item.commonKey,
      jobId: item.jobId,
    );
  }

  void _openQuality(BuildContext context) {
    viewModel.didSelectRow(item.jobId);
    context.read<AppCoordinator>().didTapOpenQualityIssue(
      commonKey: item.commonKey,
      jobId: item.jobId,
    );
  }

  void _openVideoMultimodal(BuildContext context) {
    viewModel.didSelectRow(item.jobId);
    context.read<AppCoordinator>().didTapOpenVideoMultimodal(
      context,
      jobId: item.jobId,
    );
  }

  void _showMenu(BuildContext context) {
    final canOpenVideo = context
        .read<AuthSessionViewModel>()
        .canAccessVideoMultimodal;
    showDialog(
      context: context,
      builder: (dialogContext) {
        return ContentDialog(
          title: Text(item.commonKey),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Button(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  _openDetail(context);
                },
                child: const Text('상세'),
              ),
              const SizedBox(height: 8),
              Button(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  _openPassProfile(context);
                },
                child: const Text('프로파일'),
              ),
              const SizedBox(height: 8),
              Button(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  _openQuality(context);
                },
                child: const Text('품질'),
              ),
              if (canOpenVideo) ...[
                const SizedBox(height: 8),
                Button(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _openVideoMultimodal(context);
                  },
                  child: const Text('비디오 멀티모달'),
                ),
              ],
            ],
          ),
          actions: [
            Button(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('닫기'),
            ),
          ],
        );
      },
    );
  }
}

class _ActionIcon extends StatelessWidget {
  const _ActionIcon({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Button(
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}

String _itemCell(WorkHistoryItem item) {
  final unit = DashboardFormatters.unitNo(item.unitNo);
  final name = item.itemName.isEmpty ? item.itemCode : item.itemName;
  if (name.isEmpty) {
    return unit;
  }
  return '$unit\n$name';
}

class _Footer extends StatelessWidget {
  const _Footer({required this.board, required this.isLoadingMore});

  final WorkHistoryBoard board;
  final bool isLoadingMore;

  @override
  Widget build(BuildContext context) {
    final loaded = DashboardFormatters.count(board.visibleRows.length);
    final total = DashboardFormatters.count(board.totalCount);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: isLoadingMore
            ? const SizedBox(width: 20, height: 20, child: ProgressRing())
            : Text(
                board.doesHaveMore
                    ? '$loaded / $total건 · 스크롤하면 더 불러옵니다'
                    : '$total건 모두 표시',
                style: const TextStyle(fontSize: 12),
              ),
      ),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell(this.text, {required this.flex, this.isHeader = false});

  final String text;
  final int flex;
  final bool isHeader;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Text(
        text,
        maxLines: isHeader ? 1 : 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isHeader ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}
