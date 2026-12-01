import 'package:fluent_ui/fluent_ui.dart';
import 'package:provider/provider.dart';

import '../../../../domain/entities/collected_node.dart';
import '../../../../domain/entities/collection_board.dart';
import '../../../../domain/entities/collection_board_query.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../collection_monitoring_view_model.dart';
import '../pipeline_trace_view_model.dart';

class CollectionCommandBar extends StatefulWidget {
  const CollectionCommandBar({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final CollectionMonitoringViewModel viewModel;
  final CollectionBoard? board;

  @override
  State<CollectionCommandBar> createState() => _CollectionCommandBarState();
}

class _CollectionCommandBarState extends State<CollectionCommandBar> {
  static const double _gap = 8;

  bool _doesShowAdvanced = false;

  @override
  Widget build(BuildContext context) {
    final query = widget.viewModel.query;
    return CommandBarCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: _wrapFields(_timeFields(query))),
              const SizedBox(width: _gap),
              Padding(
                padding: const EdgeInsets.only(top: 24),
                child: _buildActionButtons(context),
              ),
            ],
          ),
          if (_doesShowAdvanced) ...[
            const SizedBox(height: _gap),
            _wrapFields(_advancedFields()),
          ],
        ],
      ),
    );
  }

  List<({double width, Widget child})> _timeFields(
    CollectionBoardQuery query,
  ) {
    return [
      (width: 200, child: _buildDateNavigationField(query)),
      (
        width: 120,
        child: InfoLabel(
          label: '시작',
          child: TimePicker(
            hourFormat: HourFormat.HH,
            selected: _clock(query.selectedDate, query.startMinutes),
            onChanged: widget.viewModel.didSelectStartTime,
          ),
        ),
      ),
      (
        width: 120,
        child: InfoLabel(
          label: '종료',
          child: TimePicker(
            hourFormat: HourFormat.HH,
            selected: _clock(
              query.selectedDate,
              query.endMinutes >= 1440 ? 23 * 60 + 59 : query.endMinutes,
            ),
            onChanged: widget.viewModel.didSelectEndTime,
          ),
        ),
      ),
      (
        width: 120,
        child: InfoLabel(
          label: '새로고침 주기',
          child: ComboBox<int>(
            isExpanded: true,
            value: query.refreshIntervalSeconds,
            items: const [
              ComboBoxItem(value: 0, child: Text('끔')),
              ComboBoxItem(value: 1, child: Text('1초')),
              ComboBoxItem(value: 5, child: Text('5초')),
              ComboBoxItem(value: 60, child: Text('1분')),
            ],
            onChanged: (value) {
              if (value != null) {
                widget.viewModel.didSelectRefreshInterval(value);
              }
            },
          ),
        ),
      ),
    ];
  }

  List<({double width, Widget child})> _advancedFields() {
    return [
      (width: 120, child: InfoLabel(label: '기준', child: _buildBasisComboBox())),
      (
        width: 120,
        child: InfoLabel(label: '막대 단위', child: _buildSegmentUnitComboBox()),
      ),
      (
        width: 140,
        child: InfoLabel(label: '작업자', child: _buildWorkerFilterComboBox()),
      ),
      (
        width: 240,
        child: InfoLabel(
          label: '공사',
          child: _buildLevelComboBox(CollectedNodeLevel.project),
        ),
      ),
      (
        width: 260,
        child: InfoLabel(
          label: '품목',
          child: _buildLevelComboBox(CollectedNodeLevel.item),
        ),
      ),
      (
        width: 280,
        child: InfoLabel(
          label: '작업',
          child: _buildLevelComboBox(CollectedNodeLevel.job),
        ),
      ),
    ];
  }

  Widget _wrapFields(List<({double width, Widget child})> fields) {
    return Wrap(
      spacing: _gap,
      runSpacing: _gap,
      crossAxisAlignment: WrapCrossAlignment.start,
      children: [
        for (final field in fields)
          SizedBox(width: field.width, child: field.child),
      ],
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Button(
          onPressed: () {
            setState(() {
              _doesShowAdvanced = !_doesShowAdvanced;
            });
          },
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('고급 옵션'),
              const SizedBox(width: 6),
              Icon(
                _doesShowAdvanced
                    ? FluentIcons.chevron_up
                    : FluentIcons.chevron_down,
                size: 12,
              ),
            ],
          ),
        ),
        const SizedBox(width: _gap),
        FilledButton(
          onPressed: widget.viewModel.didTapQuery,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.search, size: 14),
              SizedBox(width: 6),
              Text('조회'),
            ],
          ),
        ),
        const SizedBox(width: _gap),
        Button(
          onPressed: widget.viewModel.didTapReset,
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.clear_filter, size: 14),
              SizedBox(width: 6),
              Text('초기화'),
            ],
          ),
        ),
        const SizedBox(width: _gap),
        Button(
          onPressed: () {
            widget.viewModel.didTapReload();
            context.read<PipelineTraceViewModel>().refresh();
          },
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(FluentIcons.refresh, size: 14),
              SizedBox(width: 6),
              Text('새로고침'),
            ],
          ),
        ),
      ],
    );
  }

  DateTime _clock(DateTime date, int minutes) {
    return DateTime(
      date.year,
      date.month,
      date.day,
      minutes ~/ 60,
      minutes % 60,
    );
  }

  Widget _buildDateNavigationField(CollectionBoardQuery query) {
    return InfoLabel(
      label: '일자',
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 28,
              child: IconButton(
                icon: const Icon(FluentIcons.chevron_left, size: 12),
                onPressed: widget.viewModel.didTapPreviousDate,
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              child: DatePicker(
                selected: query.selectedDate,
                onChanged: widget.viewModel.didSelectDate,
                startDate: DateTime(2025, 1, 1),
                endDate: DateTime(2027, 12, 31),
              ),
            ),
            const SizedBox(width: 4),
            SizedBox(
              width: 28,
              child: IconButton(
                icon: const Icon(FluentIcons.chevron_right, size: 12),
                onPressed: widget.viewModel.didTapNextDate,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkerFilterComboBox() {
    final workers = widget.viewModel.workerOptions;
    final selected = widget.viewModel.workerId;
    final hasSelected =
        selected.isEmpty ||
        workers.any((worker) => worker.workerId == selected);
    return ComboBox<String>(
      isExpanded: true,
      value: hasSelected ? (selected.isEmpty ? 'all' : selected) : 'all',
      items: [
        const ComboBoxItem(value: 'all', child: Text('전체')),
        for (final worker in workers)
          ComboBoxItem(
            value: worker.workerId,
            child: Text(
              worker.workerName.isEmpty ? worker.workerId : worker.workerName,
            ),
          ),
      ],
      onChanged: (value) {
        if (value == null) {
          return;
        }
        widget.viewModel.didSelectWorkerFilter(value == 'all' ? '' : value);
      },
    );
  }

  Widget _buildBasisComboBox() {
    return ComboBox<CollectedTimeBasis>(
      isExpanded: true,
      value: widget.viewModel.timeBasis,
      items: const [
        ComboBoxItem(value: CollectedTimeBasis.work, child: Text('작업 구간')),
        ComboBoxItem(
          value: CollectedTimeBasis.collection,
          child: Text('수집 구간'),
        ),
      ],
      onChanged: (value) {
        if (value != null) {
          widget.viewModel.didSelectTimeBasis(value);
        }
      },
    );
  }

  Widget _buildSegmentUnitComboBox() {
    final isWorkBasis = widget.viewModel.timeBasis == CollectedTimeBasis.work;
    return ComboBox<CollectedSegmentUnit>(
      isExpanded: true,
      value: widget.viewModel.segmentUnit,
      items: const [
        ComboBoxItem(value: CollectedSegmentUnit.job, child: Text('작업')),
        ComboBoxItem(value: CollectedSegmentUnit.pass, child: Text('패스')),
      ],
      onChanged: isWorkBasis
          ? (value) {
              if (value != null) {
                widget.viewModel.didSelectSegmentUnit(value);
              }
            }
          : null,
    );
  }

  Widget _buildLevelComboBox(CollectedNodeLevel level) {
    final nodes = widget.viewModel.nodesForLevel(level);
    final selected = widget.viewModel.ancestorAt(level);
    final selectedKey = selected == null ? 'all' : selected.nodeKey;
    final hasSelected = nodes.any((node) => node.nodeKey == selectedKey);
    return ComboBox<String>(
      isExpanded: true,
      value: hasSelected ? selectedKey : 'all',
      items: [
        const ComboBoxItem(value: 'all', child: Text('전체')),
        for (final node in nodes)
          ComboBoxItem(
            value: node.nodeKey,
            child: Text(node.label.isEmpty ? '미지정' : node.label),
          ),
      ],
      onChanged: (value) {
        if (value == null) {
          return;
        }
        widget.viewModel.didSelectLevelNode(
          level,
          value == 'all' ? null : value,
        );
      },
    );
  }
}

class CollectionFilterChips extends StatelessWidget {
  const CollectionFilterChips({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final CollectionMonitoringViewModel viewModel;
  final CollectionBoard? board;

  @override
  Widget build(BuildContext context) {
    final query = viewModel.query;
    final chips = <Widget>[];

    chips.add(_chip('일자 ${DashboardFormatters.date(query.selectedDate)}'));

    if (query.startMinutes > 0 || query.endMinutes < 1440) {
      chips.add(
        _chip(
          '시간 ${DashboardFormatters.clockMinutes(query.startMinutes)} ~ ${query.endMinutes >= 1440 ? '23:59' : DashboardFormatters.clockMinutes(query.endMinutes)}',
        ),
      );
    }

    if (query.isUnassignedOnly) {
      chips.add(_chip('미배정'));
    } else if (query.projectIds.isNotEmpty) {
      for (final projectId in query.projectIds) {
        var label = projectId;
        for (final project in board?.options.projects ?? const []) {
          if (project.projectId == projectId) {
            label = project.projectName;
            break;
          }
        }
        chips.add(_chip('공사 $label'));
      }
    }

    if (query.lineNames.isNotEmpty) {
      for (final lineName in query.lineNames) {
        chips.add(_chip('라인 $lineName'));
      }
    }

    if (query.equipmentIds.isNotEmpty) {
      for (final equipmentId in query.equipmentIds) {
        chips.add(_chip('장비 $equipmentId'));
      }
    }

    if (query.workerIds.isNotEmpty) {
      for (final workerId in query.workerIds) {
        var label = workerId;
        for (final worker in board?.options.workers ?? const []) {
          if (worker.workerId == workerId) {
            label = worker.workerName;
            break;
          }
        }
        chips.add(_chip('작업자 $label'));
      }
    }

    if (query.connectionStatuses.isNotEmpty) {
      for (final status in query.connectionStatuses) {
        chips.add(_chip(status.label));
      }
    }

    if (query.refreshIntervalSeconds > 0) {
      final label = query.refreshIntervalSeconds == 5
          ? '5초'
          : query.refreshIntervalSeconds == 60
          ? '1분'
          : '${query.refreshIntervalSeconds}초';
      chips.add(_chip('자동갱신 $label'));
    }

    if (chips.isEmpty) {
      chips.add(_chip('필터 없음'));
    }

    return Row(
      children: [
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text('필터', style: TextStyle(fontSize: 12)),
              ...chips,
            ],
          ),
        ),
        Text(
          '검색 결과 ${DashboardFormatters.count(board?.rows.length ?? 0)}건',
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }

  Widget _chip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF32363C),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }
}
