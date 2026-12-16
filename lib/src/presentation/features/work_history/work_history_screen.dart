import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../domain/entities/work_history_item.dart';
import '../../core/di/locator.dart';
import '../../core/formatters/dashboard_formatters.dart';
import '../../core/widgets/catalog_lookup_table.dart';
import '../../core/widgets/query_failure_pane.dart';
import '../../navigation/app_coordinator.dart';
import '../auth/auth_session_view_model.dart';
import 'work_history_view_model.dart';
import 'widgets/work_history_filters.dart';

class WorkHistoryScreen extends StatelessWidget {
  const WorkHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => locator<WorkHistoryViewModel>()..loadBoard(),
      child: const _WorkHistoryBody(),
    );
  }
}

class _WorkHistoryBody extends StatelessWidget {
  const _WorkHistoryBody();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<WorkHistoryViewModel>();
    final incomingEquipmentId = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pendingHistoryEquipmentId,
    );
    final incomingWorkerId = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pendingHistoryWorkerId,
    );
    final incomingProjectNo = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pendingHistoryProjectNo,
    );
    final incomingUnitNo = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pendingHistoryUnitNo,
    );
    final incomingItemCode = context.select<AppCoordinator, String>(
      (coordinator) => coordinator.pendingHistoryItemCode,
    );
    if (incomingEquipmentId.isNotEmpty ||
        incomingWorkerId.isNotEmpty ||
        incomingProjectNo.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!context.mounted) {
          return;
        }
        context.read<WorkHistoryViewModel>().didApplyIncomingFilter(
          equipmentId: incomingEquipmentId,
          workerId: incomingWorkerId,
          projectNo: incomingProjectNo,
          unitNo: incomingUnitNo,
          itemCode: incomingItemCode,
        );
        context.read<AppCoordinator>().didConsumePendingHistoryFilter();
      });
    }
    return ScaffoldPage(
      padding: EdgeInsets.zero,
      content: Padding(
        padding: const EdgeInsets.all(16),
        child: _content(context, viewModel),
      ),
    );
  }

  Widget _content(BuildContext context, WorkHistoryViewModel viewModel) {
    if (viewModel.isLoading && viewModel.board == null) {
      return const Center(child: ProgressRing());
    }
    if (viewModel.hasError) {
      return QueryFailurePane(
        title: '조회 실패',
        message: viewModel.errorMessage,
        onRetry: viewModel.didTapReload,
      );
    }
    final board = viewModel.board;
    if (board == null) {
      return const InfoBar(
        title: Text('이력 없음'),
        content: Text('아직 조회되지 않았습니다.'),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (viewModel.doesHavePendingFilters)
          const Padding(
            padding: EdgeInsets.only(bottom: 8),
            child: InfoBar(
              title: Text('필터 미적용'),
              content: Text('필터가 변경되었습니다. 조회를 눌러 반영하세요.'),
              severity: InfoBarSeverity.warning,
            ),
          ),
        Expanded(
          child: CatalogLookupFrame(
            filters: [
              WorkHistoryFilters(viewModel: viewModel, board: board),
            ],
            filterActions: WorkHistoryFilterActions(viewModel: viewModel),
            tableHeader: WorkHistoryFilterChips(
              viewModel: viewModel,
              board: board,
            ),
            body: board.query.doesHaveInvalidDateRange
                ? const Align(
                    alignment: Alignment.topCenter,
                    child: InfoBar(
                      title: Text('기간 오류'),
                      content: Text('시작일이 종료일보다 늦습니다.'),
                      severity: InfoBarSeverity.error,
                    ),
                  )
                : CatalogLookupTable(
                    headers: const [
                      '공통키',
                      '품목',
                      '이음부',
                      '작업자',
                      '작업일시',
                      '패스',
                      '첨부',
                      '성적서',
                    ],
                    columnFlexes: const [13, 13, 11, 8, 11, 5, 5, 6],
                    emptyTitle: '조건에 맞는 작업이 없습니다',
                    isLoadingMore: viewModel.isLoadingMore,
                    onNearEnd: viewModel.didScrollNearEnd,
                    actionsHeader: '바로가기',
                    actionsBuilder: (context, index) {
                      return _WorkHistoryRowActions(
                        item: board.visibleRows[index],
                      );
                    },
                    cellBuilder: (context, rowIndex, columnIndex) {
                      if (columnIndex != 1) {
                        return null;
                      }
                      return Text(
                        _itemCell(board.visibleRows[rowIndex]),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 13),
                      );
                    },
                    rows: [
                      for (final item in board.visibleRows)
                        [
                          item.commonKey,
                          _itemCell(item),
                          item.jointNo,
                          item.workerName,
                          DashboardFormatters.dateTime(item.workedAt),
                          '${item.passCount}',
                          item.doesHaveAttachments
                              ? '${item.attachmentCount}건'
                              : '—',
                          item.hasReport ? '있음' : '—',
                        ],
                    ],
                    onRowTap: (index) {
                      final item = board.visibleRows[index];
                      context.read<AppCoordinator>().didTapOpenWorkDetail(
                        context,
                        jobId: item.jobId,
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}

class _WorkHistoryRowActions extends StatelessWidget {
  const _WorkHistoryRowActions({required this.item});

  final WorkHistoryItem item;

  @override
  Widget build(BuildContext context) {
    final canOpenVideo = context.select<AuthSessionViewModel, bool>(
      (auth) => auth.canAccessVideoMultimodal,
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _ActionButton(
          label: '패스 프로파일',
          icon: FluentIcons.line_chart,
          onPressed: () {
            context.read<AppCoordinator>().didTapOpenPassProfile(
              commonKey: item.commonKey,
              jobId: item.jobId,
            );
          },
        ),
        const SizedBox(width: 4),
        _ActionButton(
          label: '품질 이슈',
          icon: FluentIcons.report_document,
          onPressed: () {
            context.read<AppCoordinator>().didTapOpenQualityIssue(
              commonKey: item.commonKey,
              jobId: item.jobId,
            );
          },
        ),
        if (canOpenVideo) ...[
          const SizedBox(width: 4),
          _ActionButton(
            label: '멀티모달',
            icon: FluentIcons.video,
            onPressed: () {
              context.read<AppCoordinator>().didTapOpenVideoMultimodal(
                context,
                jobId: item.jobId,
              );
            },
          ),
        ],
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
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
