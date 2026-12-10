import 'worker_kind.dart';

class PassJointContext {
  const PassJointContext({
    required this.commonKey,
    this.jobKey = '',
    required this.projectNo,
    required this.unitNo,
    required this.itemCode,
    required this.itemName,
    this.jointNo = '',
    required this.workerName,
    this.workerKind = WorkerKind.unknown,
    required this.equipmentName,
    this.startedAt,
    this.material = '',
    this.outerDiameterMm,
    this.thicknessMm,
    this.createdByDisplayName = '',
    this.updatedByDisplayName = '',
  });

  final String commonKey;
  final String jobKey;
  final String projectNo;
  final String unitNo;
  final String itemCode;
  final String itemName;
  final String jointNo;
  final String workerName;
  final WorkerKind workerKind;
  final String equipmentName;
  final DateTime? startedAt;
  final String material;
  final double? outerDiameterMm;
  final double? thicknessMm;
  final String createdByDisplayName;
  final String updatedByDisplayName;
}
