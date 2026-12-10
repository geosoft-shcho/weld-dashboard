import '../../../domain/entities/job_detail.dart';
import '../../../domain/entities/pass_joint_context.dart';
import '../../../domain/entities/worker_kind.dart';
import '../formatters/dashboard_formatters.dart';
import 'author_display.dart';

List<(String, String)> jobContextEntries(PassJointContext data) {
  return _buildJobContextEntries(
    commonKey: data.commonKey,
    jobKey: data.jobKey,
    projectNo: data.projectNo,
    unitNo: data.unitNo,
    itemCode: data.itemCode,
    itemName: data.itemName,
    jointNo: data.jointNo,
    workerName: data.workerName,
    workerKind: data.workerKind,
    equipmentName: data.equipmentName,
    startedAt: data.startedAt,
    material: data.material,
    outerDiameterMm: data.outerDiameterMm,
    thicknessMm: data.thicknessMm,
    createdByDisplayName: data.createdByDisplayName,
    updatedByDisplayName: data.updatedByDisplayName,
  );
}

List<(String, String)> jobDetailContextEntries(JobDetail detail) {
  return _buildJobContextEntries(
    commonKey: detail.commonKey,
    jobKey: detail.jobKey,
    projectNo: detail.projectNo,
    unitNo: detail.unitNo,
    itemCode: detail.itemCode,
    itemName: detail.itemName,
    jointNo: detail.jointNo,
    workerName: detail.workerName,
    workerKind: detail.workerKind,
    equipmentName: detail.equipmentNames.join(', '),
    startedAt: detail.startedAt,
    material: detail.material,
    outerDiameterMm: detail.outerDiameterMm,
    thicknessMm: detail.thicknessMm,
    createdByDisplayName: detail.createdByDisplayName,
    updatedByDisplayName: detail.updatedByDisplayName,
  );
}

List<(String, String)> _buildJobContextEntries({
  required String commonKey,
  required String jobKey,
  required String projectNo,
  required String unitNo,
  required String itemCode,
  required String itemName,
  required String jointNo,
  required String workerName,
  required WorkerKind workerKind,
  required String equipmentName,
  required DateTime? startedAt,
  required String material,
  required double? outerDiameterMm,
  required double? thicknessMm,
  required String createdByDisplayName,
  required String updatedByDisplayName,
}) {
  return [
    ('공통키', commonKey),
    ('작업키', jobKey),
    ('공사', projectNo),
    ('호기', DashboardFormatters.unitNo(unitNo)),
    ('품목', itemName.isEmpty ? itemCode : itemName),
    ('이음부', jointNo),
    ('작업자', workerName),
    ('구분', DashboardFormatters.workerKindLabel(workerKind)),
    ('장비', equipmentName),
    ('작업날짜', DashboardFormatters.dateTime(startedAt)),
    ('재질', material),
    ('외경', _mmLabel(outerDiameterMm)),
    ('두께', _mmLabel(thicknessMm)),
    ('작성자', authorDisplayLabel(createdByDisplayName)),
    ('수정자', authorDisplayLabel(updatedByDisplayName)),
  ];
}

String _mmLabel(double? value) {
  if (value == null) {
    return '';
  }
  final text = value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toString();
  return '$text mm';
}
