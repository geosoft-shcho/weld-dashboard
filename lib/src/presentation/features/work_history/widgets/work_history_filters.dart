import 'package:fluent_ui/fluent_ui.dart';

import '../../../../domain/entities/work_history_board.dart';
import '../../../core/formatters/dashboard_formatters.dart';
import '../../../core/widgets/lookup_search_field.dart';
import '../work_history_view_model.dart';
import 'work_job_create_dialog.dart';

/// 작업 관리 [CatalogLookupFrame]용 필터 칸.
class WorkHistoryFilters extends StatelessWidget {
  const WorkHistoryFilters({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final WorkHistoryViewModel viewModel;
  final WorkHistoryBoard board;

  @override
  Widget build(BuildContext context) {
    final query = viewModel.query;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        InfoLabel(
          label: '공통키',
          child: SizedBox(
            width: 200,
            child: LookupSearchField(
              value: query.commonKey,
              hintText: '공통키',
              onChanged: viewModel.didChangeCommonKey,
              onSubmitted: (_) => viewModel.didTapQuery(),
            ),
          ),
        ),
        InfoLabel(
          label: '공사',
          child: SizedBox(
            width: 220,
            child: ComboBox<String>(
              isExpanded: true,
              value: _selectedOrAll(query.projectNo, [
                for (final project in board.projects) project.projectNo,
              ]),
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final project in board.projects)
                  ComboBoxItem(
                    value: project.projectNo,
                    child: Text(
                      project.projectName.isEmpty
                          ? project.projectNo
                          : project.projectName,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  viewModel.didSelectProject(value);
                }
              },
            ),
          ),
        ),
        InfoLabel(
          label: '호기',
          child: SizedBox(
            width: 120,
            child: ComboBox<String>(
              isExpanded: true,
              value: _selectedOrAll(query.unitNo, [
                for (final unit in viewModel.unitOptions) unit.unitNo,
              ]),
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final unit in viewModel.unitOptions)
                  ComboBoxItem(
                    value: unit.unitNo,
                    child: Text(workHistoryUnitLabel(unit.unitNo)),
                  ),
              ],
              onChanged: query.projectNo.isEmpty
                  ? null
                  : (value) {
                      if (value != null) {
                        viewModel.didSelectUnit(value);
                      }
                    },
            ),
          ),
        ),
        InfoLabel(
          label: '품목',
          child: SizedBox(
            width: 140,
            child: ComboBox<String>(
              isExpanded: true,
              value: _selectedOrAll(query.itemCode, viewModel.itemCodes),
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final itemCode in viewModel.itemCodes)
                  ComboBoxItem(value: itemCode, child: Text(itemCode)),
              ],
              onChanged: query.unitNo.isEmpty
                  ? null
                  : (value) {
                      if (value != null) {
                        viewModel.didSelectItem(value);
                      }
                    },
            ),
          ),
        ),
        if (viewModel.jointNos.isNotEmpty)
          InfoLabel(
            label: '이음부',
            child: SizedBox(
              width: 160,
              child: ComboBox<String>(
                isExpanded: true,
                value: _selectedOrAll(query.jointNo, viewModel.jointNos),
                items: [
                  const ComboBoxItem(value: '', child: Text('전체')),
                  for (final jointNo in viewModel.jointNos)
                    ComboBoxItem(value: jointNo, child: Text(jointNo)),
                ],
                onChanged: (value) {
                  if (value != null) {
                    viewModel.didSelectJoint(value);
                  }
                },
              ),
            ),
          ),
        if (viewModel.passNos.isNotEmpty)
          InfoLabel(
            label: '패스',
            child: SizedBox(
              width: 120,
              child: ComboBox<int>(
                isExpanded: true,
                value: viewModel.passNos.contains(query.passNo)
                    ? query.passNo
                    : 0,
                items: [
                  const ComboBoxItem(value: 0, child: Text('전체')),
                  for (final passNo in viewModel.passNos)
                    ComboBoxItem(value: passNo, child: Text('$passNo')),
                ],
                onChanged: (value) {
                  if (value != null) {
                    viewModel.didSelectPass(value);
                  }
                },
              ),
            ),
          ),
        InfoLabel(
          label: '작업자',
          child: SizedBox(
            width: 140,
            child: ComboBox<String>(
              isExpanded: true,
              value: query.workerId,
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final worker in board.workers)
                  ComboBoxItem(
                    value: worker.workerId,
                    child: Text(worker.workerName),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  viewModel.didSelectWorker(value);
                }
              },
            ),
          ),
        ),
        InfoLabel(
          label: '장비',
          child: SizedBox(
            width: 160,
            child: ComboBox<String>(
              isExpanded: true,
              value: query.equipmentId,
              items: [
                const ComboBoxItem(value: '', child: Text('전체')),
                for (final equipment in board.equipments)
                  ComboBoxItem(
                    value: equipment.equipmentId,
                    child: Text(equipment.equipmentName),
                  ),
              ],
              onChanged: (value) {
                if (value != null) {
                  viewModel.didSelectEquipment(value);
                }
              },
            ),
          ),
        ),
        InfoLabel(
          label: '시작일',
          child: SizedBox(
            width: 148,
            child: DatePicker(
              selected: query.fromDate,
              startDate: DateTime(2025, 1, 1),
              endDate: DateTime(2027, 12, 31),
              onChanged: viewModel.didSelectFromDate,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: Button(
            onPressed: query.fromDate == null
                ? null
                : () => viewModel.didSelectFromDate(null),
            child: const Text('시작 해제'),
          ),
        ),
        InfoLabel(
          label: '종료일',
          child: SizedBox(
            width: 148,
            child: DatePicker(
              selected: query.toDate,
              startDate: DateTime(2025, 1, 1),
              endDate: DateTime(2027, 12, 31),
              onChanged: viewModel.didSelectToDate,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 0),
          child: Button(
            onPressed: query.toDate == null
                ? null
                : () => viewModel.didSelectToDate(null),
            child: const Text('종료 해제'),
          ),
        ),
      ],
    );
  }
}

/// 작업 관리 조회·초기화. 미적용 필터가 있으면 조회 문구에 표시한다.
class WorkHistoryFilterActions extends StatelessWidget {
  const WorkHistoryFilterActions({super.key, required this.viewModel});

  final WorkHistoryViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        FilledButton(
          onPressed: viewModel.didTapQuery,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(FluentIcons.search, size: 14),
              const SizedBox(width: 6),
              Text(viewModel.doesHavePendingFilters ? '조회 · 미적용' : '조회'),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Button(
          onPressed: viewModel.didTapReset,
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

String workHistoryUnitLabel(String unitNo) {
  return DashboardFormatters.unitNo(unitNo);
}

String _selectedOrAll(String value, List<String> options) {
  if (value.isNotEmpty && options.contains(value)) {
    return value;
  }
  return '';
}

class WorkHistoryFilterChips extends StatelessWidget {
  const WorkHistoryFilterChips({
    super.key,
    required this.viewModel,
    required this.board,
  });

  final WorkHistoryViewModel viewModel;
  final WorkHistoryBoard board;

  @override
  Widget build(BuildContext context) {
    final query = viewModel.query;
    final chips = <Widget>[];
    if (query.commonKey.trim().isNotEmpty) {
      chips.add(_chip('공통키 ${query.commonKey.trim()}'));
    }
    if (query.projectNo.isNotEmpty) {
      var label = query.projectNo;
      for (final project in board.projects) {
        if (project.projectNo == query.projectNo &&
            project.projectName.isNotEmpty) {
          label = project.projectName;
        }
      }
      chips.add(_chip('공사 $label'));
    }
    if (query.unitNo.isNotEmpty) {
      chips.add(_chip('호기 ${workHistoryUnitLabel(query.unitNo)}'));
    }
    if (query.itemCode.isNotEmpty) {
      chips.add(_chip('품목 ${query.itemCode}'));
    }
    if (query.jointNo.isNotEmpty) {
      chips.add(_chip('이음부 ${query.jointNo}'));
    }
    if (query.passNo != 0) {
      chips.add(_chip('패스 ${query.passNo}'));
    }
    if (query.workerId.isNotEmpty) {
      var label = query.workerId;
      for (final worker in board.workers) {
        if (worker.workerId == query.workerId) {
          label = worker.workerName;
        }
      }
      chips.add(_chip('작업자 $label'));
    }
    if (query.equipmentId.isNotEmpty) {
      var label = query.equipmentId;
      for (final equipment in board.equipments) {
        if (equipment.equipmentId == query.equipmentId) {
          label = equipment.equipmentName;
        }
      }
      chips.add(
        Button(
          onPressed: viewModel.didClearEquipment,
          child: Text('장비 $label  해제'),
        ),
      );
    }
    if (query.fromDate != null || query.toDate != null) {
      chips.add(
        _chip(
          '기간 ${DashboardFormatters.date(query.fromDate)} ~ ${DashboardFormatters.date(query.toDate)}',
        ),
      );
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
              Text(
                '작업 검색 결과 ${DashboardFormatters.count(board.totalCount)}건',
                style: const TextStyle(fontSize: 12),
              ),
              const Text('|', style: TextStyle(fontSize: 12)),
              const Text('필터', style: TextStyle(fontSize: 12)),
              ...chips,
            ],
          ),
        ),
        FilledButton(
          onPressed: () => showWorkJobCreateDialog(context, viewModel),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [Text('+ 새 작업')],
          ),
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
