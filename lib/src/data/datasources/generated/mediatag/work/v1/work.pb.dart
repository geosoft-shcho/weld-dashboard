// This is a generated file - do not edit.
//
// Generated from mediatag/work/v1/work.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../google/protobuf/field_mask.pb.dart' as $2;
import '../../../google/protobuf/timestamp.pb.dart' as $1;
import '../../asset/v1/asset.pb.dart' as $3;
import '../../auth/v1/auth.pb.dart' as $0;
import 'work.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'work.pbenum.dart';

/// 작업 공간 = 공사. PDF DB·CARO의 project_no와 같은 값.
class Project extends $pb.GeneratedMessage {
  factory Project({
    $core.String? projectNo,
    $core.String? projectName,
    $core.String? siteName,
    $core.String? customer,
    $fixnum.Int64? projectId,
    $0.Author? createdBy,
    $0.Author? updatedBy,
    $core.Iterable<$fixnum.Int64>? requiredDataTypeIds,
  }) {
    final result = create();
    if (projectNo != null) result.projectNo = projectNo;
    if (projectName != null) result.projectName = projectName;
    if (siteName != null) result.siteName = siteName;
    if (customer != null) result.customer = customer;
    if (projectId != null) result.projectId = projectId;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (requiredDataTypeIds != null)
      result.requiredDataTypeIds.addAll(requiredDataTypeIds);
    return result;
  }

  Project._();

  factory Project.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Project.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Project',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'projectNo')
    ..aOS(2, _omitFieldNames ? '' : 'projectName')
    ..aOS(3, _omitFieldNames ? '' : 'siteName')
    ..aOS(4, _omitFieldNames ? '' : 'customer')
    ..aInt64(5, _omitFieldNames ? '' : 'projectId')
    ..aOM<$0.Author>(6, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(7, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..p<$fixnum.Int64>(
        8, _omitFieldNames ? '' : 'requiredDataTypeIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Project clone() => Project()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Project copyWith(void Function(Project) updates) =>
      super.copyWith((message) => updates(message as Project)) as Project;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Project create() => Project._();
  @$core.override
  Project createEmptyInstance() => create();
  static $pb.PbList<Project> createRepeated() => $pb.PbList<Project>();
  @$core.pragma('dart2js:noInline')
  static Project getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Project>(create);
  static Project? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get projectName => $_getSZ(1);
  @$pb.TagNumber(2)
  set projectName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectName() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get siteName => $_getSZ(2);
  @$pb.TagNumber(3)
  set siteName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSiteName() => $_has(2);
  @$pb.TagNumber(3)
  void clearSiteName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get customer => $_getSZ(3);
  @$pb.TagNumber(4)
  set customer($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCustomer() => $_has(3);
  @$pb.TagNumber(4)
  void clearCustomer() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get projectId => $_getI64(4);
  @$pb.TagNumber(5)
  set projectId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectId() => $_has(4);
  @$pb.TagNumber(5)
  void clearProjectId() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Author get createdBy => $_getN(5);
  @$pb.TagNumber(6)
  set createdBy($0.Author value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedBy() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedBy() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Author ensureCreatedBy() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Author get updatedBy => $_getN(6);
  @$pb.TagNumber(7)
  set updatedBy($0.Author value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedBy() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedBy() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Author ensureUpdatedBy() => $_ensure(6);

  /// 필수 데이터 유형(ListDataTypes의 data_type_id) — 커버리지(GetCollectionSummaryResponse.data_type_coverage)는 이 유형만 센다.
  /// 비면 필수 없음. 조회 때 계산하므로 고치면 과거도 다시 계산된다. 고칠 때는 UpdateProject mask required_data_type_ids(목록 통째로 바꿈).
  @$pb.TagNumber(8)
  $pb.PbList<$fixnum.Int64> get requiredDataTypeIds => $_getList(7);
}

/// 작업자.
class Worker extends $pb.GeneratedMessage {
  factory Worker({
    $fixnum.Int64? workerId,
    $core.String? workerName,
    $core.String? employeeNo,
    $core.String? description,
    $core.bool? inactive,
    WorkerType? workerType,
    $0.Author? createdBy,
    $0.Author? updatedBy,
  }) {
    final result = create();
    if (workerId != null) result.workerId = workerId;
    if (workerName != null) result.workerName = workerName;
    if (employeeNo != null) result.employeeNo = employeeNo;
    if (description != null) result.description = description;
    if (inactive != null) result.inactive = inactive;
    if (workerType != null) result.workerType = workerType;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Worker._();

  factory Worker.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Worker.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Worker',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'workerId')
    ..aOS(2, _omitFieldNames ? '' : 'workerName')
    ..aOS(6, _omitFieldNames ? '' : 'employeeNo')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOB(8, _omitFieldNames ? '' : 'inactive')
    ..e<WorkerType>(9, _omitFieldNames ? '' : 'workerType', $pb.PbFieldType.OE,
        defaultOrMaker: WorkerType.WORKER_TYPE_UNSPECIFIED,
        valueOf: WorkerType.valueOf,
        enumValues: WorkerType.values)
    ..aOM<$0.Author>(10, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(11, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Worker clone() => Worker()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Worker copyWith(void Function(Worker) updates) =>
      super.copyWith((message) => updates(message as Worker)) as Worker;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Worker create() => Worker._();
  @$core.override
  Worker createEmptyInstance() => create();
  static $pb.PbList<Worker> createRepeated() => $pb.PbList<Worker>();
  @$core.pragma('dart2js:noInline')
  static Worker getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Worker>(create);
  static Worker? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get workerId => $_getI64(0);
  @$pb.TagNumber(1)
  set workerId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkerId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get workerName => $_getSZ(1);
  @$pb.TagNumber(2)
  set workerName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkerName() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkerName() => $_clearField(2);

  @$pb.TagNumber(6)
  $core.String get employeeNo => $_getSZ(2);
  @$pb.TagNumber(6)
  set employeeNo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(6)
  $core.bool hasEmployeeNo() => $_has(2);
  @$pb.TagNumber(6)
  void clearEmployeeNo() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get inactive => $_getBF(4);
  @$pb.TagNumber(8)
  set inactive($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(8)
  $core.bool hasInactive() => $_has(4);
  @$pb.TagNumber(8)
  void clearInactive() => $_clearField(8);

  @$pb.TagNumber(9)
  WorkerType get workerType => $_getN(5);
  @$pb.TagNumber(9)
  set workerType(WorkerType value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasWorkerType() => $_has(5);
  @$pb.TagNumber(9)
  void clearWorkerType() => $_clearField(9);

  @$pb.TagNumber(10)
  $0.Author get createdBy => $_getN(6);
  @$pb.TagNumber(10)
  set createdBy($0.Author value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasCreatedBy() => $_has(6);
  @$pb.TagNumber(10)
  void clearCreatedBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Author ensureCreatedBy() => $_ensure(6);

  @$pb.TagNumber(11)
  $0.Author get updatedBy => $_getN(7);
  @$pb.TagNumber(11)
  set updatedBy($0.Author value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedBy() => $_has(7);
  @$pb.TagNumber(11)
  void clearUpdatedBy() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Author ensureUpdatedBy() => $_ensure(7);
}

/// 수집 장비(카메라·마이크·센서·용접기 패널 등).
class Equipment extends $pb.GeneratedMessage {
  factory Equipment({
    $fixnum.Int64? equipmentId,
    $core.String? equipmentName,
    $core.String? equipmentCode,
    $core.String? description,
    $core.bool? inactive,
    $0.Author? createdBy,
    $0.Author? updatedBy,
  }) {
    final result = create();
    if (equipmentId != null) result.equipmentId = equipmentId;
    if (equipmentName != null) result.equipmentName = equipmentName;
    if (equipmentCode != null) result.equipmentCode = equipmentCode;
    if (description != null) result.description = description;
    if (inactive != null) result.inactive = inactive;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Equipment._();

  factory Equipment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Equipment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Equipment',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'equipmentId')
    ..aOS(2, _omitFieldNames ? '' : 'equipmentName')
    ..aOS(4, _omitFieldNames ? '' : 'equipmentCode')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aOB(6, _omitFieldNames ? '' : 'inactive')
    ..aOM<$0.Author>(7, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(8, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Equipment clone() => Equipment()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Equipment copyWith(void Function(Equipment) updates) =>
      super.copyWith((message) => updates(message as Equipment)) as Equipment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Equipment create() => Equipment._();
  @$core.override
  Equipment createEmptyInstance() => create();
  static $pb.PbList<Equipment> createRepeated() => $pb.PbList<Equipment>();
  @$core.pragma('dart2js:noInline')
  static Equipment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Equipment>(create);
  static Equipment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get equipmentId => $_getI64(0);
  @$pb.TagNumber(1)
  set equipmentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipmentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipmentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get equipmentName => $_getSZ(1);
  @$pb.TagNumber(2)
  set equipmentName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEquipmentName() => $_has(1);
  @$pb.TagNumber(2)
  void clearEquipmentName() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.String get equipmentCode => $_getSZ(2);
  @$pb.TagNumber(4)
  set equipmentCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasEquipmentCode() => $_has(2);
  @$pb.TagNumber(4)
  void clearEquipmentCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get inactive => $_getBF(4);
  @$pb.TagNumber(6)
  set inactive($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(6)
  $core.bool hasInactive() => $_has(4);
  @$pb.TagNumber(6)
  void clearInactive() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Author get createdBy => $_getN(5);
  @$pb.TagNumber(7)
  set createdBy($0.Author value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedBy() => $_has(5);
  @$pb.TagNumber(7)
  void clearCreatedBy() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Author ensureCreatedBy() => $_ensure(5);

  @$pb.TagNumber(8)
  $0.Author get updatedBy => $_getN(6);
  @$pb.TagNumber(8)
  set updatedBy($0.Author value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdatedBy() => $_has(6);
  @$pb.TagNumber(8)
  void clearUpdatedBy() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Author ensureUpdatedBy() => $_ensure(6);
}

/// 작업 1회 = 이력 1건 = 타임라인 1개.
class Job extends $pb.GeneratedMessage {
  factory Job({
    $fixnum.Int64? jobId,
    $core.String? commonKey,
    $core.String? projectNo,
    $core.String? unitNo,
    $core.String? itemCode,
    $core.String? itemName,
    $core.String? itemNo,
    $core.String? operationNo,
    $core.String? material,
    $core.double? outerDiameterMm,
    $core.double? thicknessMm,
    $fixnum.Int64? workerId,
    $1.Timestamp? startedAt,
    $1.Timestamp? endedAt,
    $core.String? jointNo,
    $core.String? jobKey,
    $fixnum.Int64? projectId,
    $core.String? jobName,
    $fixnum.Int64? projectItemId,
    $fixnum.Int64? reportSetId,
    $fixnum.Int64? activeReportSetId,
    $0.Author? createdBy,
    $0.Author? updatedBy,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (commonKey != null) result.commonKey = commonKey;
    if (projectNo != null) result.projectNo = projectNo;
    if (unitNo != null) result.unitNo = unitNo;
    if (itemCode != null) result.itemCode = itemCode;
    if (itemName != null) result.itemName = itemName;
    if (itemNo != null) result.itemNo = itemNo;
    if (operationNo != null) result.operationNo = operationNo;
    if (material != null) result.material = material;
    if (outerDiameterMm != null) result.outerDiameterMm = outerDiameterMm;
    if (thicknessMm != null) result.thicknessMm = thicknessMm;
    if (workerId != null) result.workerId = workerId;
    if (startedAt != null) result.startedAt = startedAt;
    if (endedAt != null) result.endedAt = endedAt;
    if (jointNo != null) result.jointNo = jointNo;
    if (jobKey != null) result.jobKey = jobKey;
    if (projectId != null) result.projectId = projectId;
    if (jobName != null) result.jobName = jobName;
    if (projectItemId != null) result.projectItemId = projectItemId;
    if (reportSetId != null) result.reportSetId = reportSetId;
    if (activeReportSetId != null) result.activeReportSetId = activeReportSetId;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Job._();

  factory Job.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Job.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Job',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aOS(2, _omitFieldNames ? '' : 'commonKey')
    ..aOS(3, _omitFieldNames ? '' : 'projectNo')
    ..aOS(4, _omitFieldNames ? '' : 'unitNo')
    ..aOS(5, _omitFieldNames ? '' : 'itemCode')
    ..aOS(6, _omitFieldNames ? '' : 'itemName')
    ..aOS(8, _omitFieldNames ? '' : 'itemNo')
    ..aOS(9, _omitFieldNames ? '' : 'operationNo')
    ..aOS(10, _omitFieldNames ? '' : 'material')
    ..a<$core.double>(
        11, _omitFieldNames ? '' : 'outerDiameterMm', $pb.PbFieldType.OD)
    ..a<$core.double>(
        12, _omitFieldNames ? '' : 'thicknessMm', $pb.PbFieldType.OD)
    ..aInt64(13, _omitFieldNames ? '' : 'workerId')
    ..aOM<$1.Timestamp>(14, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(15, _omitFieldNames ? '' : 'endedAt',
        subBuilder: $1.Timestamp.create)
    ..aOS(16, _omitFieldNames ? '' : 'jointNo')
    ..aOS(17, _omitFieldNames ? '' : 'jobKey')
    ..aInt64(18, _omitFieldNames ? '' : 'projectId')
    ..aOS(19, _omitFieldNames ? '' : 'jobName')
    ..aInt64(20, _omitFieldNames ? '' : 'projectItemId')
    ..aInt64(21, _omitFieldNames ? '' : 'reportSetId')
    ..aInt64(22, _omitFieldNames ? '' : 'activeReportSetId')
    ..aOM<$0.Author>(23, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(24, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Job clone() => Job()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Job copyWith(void Function(Job) updates) =>
      super.copyWith((message) => updates(message as Job)) as Job;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Job create() => Job._();
  @$core.override
  Job createEmptyInstance() => create();
  static $pb.PbList<Job> createRepeated() => $pb.PbList<Job>();
  @$core.pragma('dart2js:noInline')
  static Job getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Job>(create);
  static Job? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commonKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set commonKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommonKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommonKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get projectNo => $_getSZ(2);
  @$pb.TagNumber(3)
  set projectNo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasProjectNo() => $_has(2);
  @$pb.TagNumber(3)
  void clearProjectNo() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get unitNo => $_getSZ(3);
  @$pb.TagNumber(4)
  set unitNo($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasUnitNo() => $_has(3);
  @$pb.TagNumber(4)
  void clearUnitNo() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get itemCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set itemCode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasItemCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearItemCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get itemName => $_getSZ(5);
  @$pb.TagNumber(6)
  set itemName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasItemName() => $_has(5);
  @$pb.TagNumber(6)
  void clearItemName() => $_clearField(6);

  @$pb.TagNumber(8)
  $core.String get itemNo => $_getSZ(6);
  @$pb.TagNumber(8)
  set itemNo($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasItemNo() => $_has(6);
  @$pb.TagNumber(8)
  void clearItemNo() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get operationNo => $_getSZ(7);
  @$pb.TagNumber(9)
  set operationNo($core.String value) => $_setString(7, value);
  @$pb.TagNumber(9)
  $core.bool hasOperationNo() => $_has(7);
  @$pb.TagNumber(9)
  void clearOperationNo() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get material => $_getSZ(8);
  @$pb.TagNumber(10)
  set material($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasMaterial() => $_has(8);
  @$pb.TagNumber(10)
  void clearMaterial() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.double get outerDiameterMm => $_getN(9);
  @$pb.TagNumber(11)
  set outerDiameterMm($core.double value) => $_setDouble(9, value);
  @$pb.TagNumber(11)
  $core.bool hasOuterDiameterMm() => $_has(9);
  @$pb.TagNumber(11)
  void clearOuterDiameterMm() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.double get thicknessMm => $_getN(10);
  @$pb.TagNumber(12)
  set thicknessMm($core.double value) => $_setDouble(10, value);
  @$pb.TagNumber(12)
  $core.bool hasThicknessMm() => $_has(10);
  @$pb.TagNumber(12)
  void clearThicknessMm() => $_clearField(12);

  @$pb.TagNumber(13)
  $fixnum.Int64 get workerId => $_getI64(11);
  @$pb.TagNumber(13)
  set workerId($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(13)
  $core.bool hasWorkerId() => $_has(11);
  @$pb.TagNumber(13)
  void clearWorkerId() => $_clearField(13);

  @$pb.TagNumber(14)
  $1.Timestamp get startedAt => $_getN(12);
  @$pb.TagNumber(14)
  set startedAt($1.Timestamp value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasStartedAt() => $_has(12);
  @$pb.TagNumber(14)
  void clearStartedAt() => $_clearField(14);
  @$pb.TagNumber(14)
  $1.Timestamp ensureStartedAt() => $_ensure(12);

  @$pb.TagNumber(15)
  $1.Timestamp get endedAt => $_getN(13);
  @$pb.TagNumber(15)
  set endedAt($1.Timestamp value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasEndedAt() => $_has(13);
  @$pb.TagNumber(15)
  void clearEndedAt() => $_clearField(15);
  @$pb.TagNumber(15)
  $1.Timestamp ensureEndedAt() => $_ensure(13);

  /// 이음부 번호('DGT-ELA-01', 성적서 UT 표의 확인번호). 작업을 이음부(원주 이음 한 곳) 단위로 만든 경우에만 있다 —
  /// 비면 품목 전체 작업. 같은 common_key(품목) 아래에 이음부마다 작업이 하나씩 있다.
  @$pb.TagNumber(16)
  $core.String get jointNo => $_getSZ(14);
  @$pb.TagNumber(16)
  set jointNo($core.String value) => $_setString(14, value);
  @$pb.TagNumber(16)
  $core.bool hasJointNo() => $_has(14);
  @$pb.TagNumber(16)
  void clearJointNo() => $_clearField(16);

  /// 사람이 읽는 조합 키: JOB-{common_key}-[{이음부}-]{YYYYMMDD}_{hash4}. 공사·호기·품목·이음부가 바뀌면 다시 만들어진다 —
  /// 식별·저장에는 job_id를 쓰고, 이 값은 화면 표시와 외부 자료 대조에만 쓴다.
  @$pb.TagNumber(17)
  $core.String get jobKey => $_getSZ(15);
  @$pb.TagNumber(17)
  set jobKey($core.String value) => $_setString(15, value);
  @$pb.TagNumber(17)
  $core.bool hasJobKey() => $_has(15);
  @$pb.TagNumber(17)
  void clearJobKey() => $_clearField(17);

  /// 공사의 번호(project_no와 같은 공사). 만들거나 고칠 때 project_no 대신 이 값을 줘도 된다(둘 다 주면 이 값을 따른다).
  @$pb.TagNumber(18)
  $fixnum.Int64 get projectId => $_getI64(16);
  @$pb.TagNumber(18)
  set projectId($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(18)
  $core.bool hasProjectId() => $_has(16);
  @$pb.TagNumber(18)
  void clearProjectId() => $_clearField(18);

  @$pb.TagNumber(19)
  $core.String get jobName => $_getSZ(17);
  @$pb.TagNumber(19)
  set jobName($core.String value) => $_setString(17, value);
  @$pb.TagNumber(19)
  $core.bool hasJobName() => $_has(17);
  @$pb.TagNumber(19)
  void clearJobName() => $_clearField(19);

  /// 배정된 품목(공사·호기·품목)의 번호. 읽기 전용 — 만들거나 고칠 때는 project·unit_no·item_code로 정하고, 그 배정이
  /// 없으면 서버가 만든다. 0이면 배정이 아직 안 붙은 작업.
  @$pb.TagNumber(20)
  $fixnum.Int64 get projectItemId => $_getI64(18);
  @$pb.TagNumber(20)
  set projectItemId($fixnum.Int64 value) => $_setInt64(18, value);
  @$pb.TagNumber(20)
  $core.bool hasProjectItemId() => $_has(18);
  @$pb.TagNumber(20)
  void clearProjectItemId() => $_clearField(20);

  /// 이 작업이 고른 성적서 세트(지정). 0이면 지정하지 않음 — 본인 세트(세트의 common_key가 이 작업의 common_key와 같은 것,
  /// 여럿이면 가장 최근)를 쓴다. 고칠 때는 UpdateJob(update_mask: report_set_id), 0을 보내면 지정을 푼다.
  @$pb.TagNumber(21)
  $fixnum.Int64 get reportSetId => $_getI64(19);
  @$pb.TagNumber(21)
  set reportSetId($fixnum.Int64 value) => $_setInt64(19, value);
  @$pb.TagNumber(21)
  $core.bool hasReportSetId() => $_has(19);
  @$pb.TagNumber(21)
  void clearReportSetId() => $_clearField(21);

  /// 실제로 쓰는 세트(지정한 세트, 없으면 본인 세트). 읽기 전용, 없으면 0. ListReportSets(job_id) · ListQualityResults(job_id)가 이 세트다
  @$pb.TagNumber(22)
  $fixnum.Int64 get activeReportSetId => $_getI64(20);
  @$pb.TagNumber(22)
  set activeReportSetId($fixnum.Int64 value) => $_setInt64(20, value);
  @$pb.TagNumber(22)
  $core.bool hasActiveReportSetId() => $_has(20);
  @$pb.TagNumber(22)
  void clearActiveReportSetId() => $_clearField(22);

  @$pb.TagNumber(23)
  $0.Author get createdBy => $_getN(21);
  @$pb.TagNumber(23)
  set createdBy($0.Author value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasCreatedBy() => $_has(21);
  @$pb.TagNumber(23)
  void clearCreatedBy() => $_clearField(23);
  @$pb.TagNumber(23)
  $0.Author ensureCreatedBy() => $_ensure(21);

  @$pb.TagNumber(24)
  $0.Author get updatedBy => $_getN(22);
  @$pb.TagNumber(24)
  set updatedBy($0.Author value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasUpdatedBy() => $_has(22);
  @$pb.TagNumber(24)
  void clearUpdatedBy() => $_clearField(24);
  @$pb.TagNumber(24)
  $0.Author ensureUpdatedBy() => $_ensure(22);
}

/// 공사·호기에 배정한 품목 한 줄. (project_id, unit_no, item_code)가 유일하다. 이름은 배정 줄마다 따로 둔다.
class ItemAssignment extends $pb.GeneratedMessage {
  factory ItemAssignment({
    $fixnum.Int64? projectItemId,
    $fixnum.Int64? projectId,
    $core.String? unitNo,
    $core.String? itemCode,
    $core.String? itemName,
  }) {
    final result = create();
    if (projectItemId != null) result.projectItemId = projectItemId;
    if (projectId != null) result.projectId = projectId;
    if (unitNo != null) result.unitNo = unitNo;
    if (itemCode != null) result.itemCode = itemCode;
    if (itemName != null) result.itemName = itemName;
    return result;
  }

  ItemAssignment._();

  factory ItemAssignment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ItemAssignment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ItemAssignment',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'projectItemId')
    ..aInt64(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'unitNo')
    ..aOS(4, _omitFieldNames ? '' : 'itemCode')
    ..aOS(5, _omitFieldNames ? '' : 'itemName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ItemAssignment clone() => ItemAssignment()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ItemAssignment copyWith(void Function(ItemAssignment) updates) =>
      super.copyWith((message) => updates(message as ItemAssignment))
          as ItemAssignment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ItemAssignment create() => ItemAssignment._();
  @$core.override
  ItemAssignment createEmptyInstance() => create();
  static $pb.PbList<ItemAssignment> createRepeated() =>
      $pb.PbList<ItemAssignment>();
  @$core.pragma('dart2js:noInline')
  static ItemAssignment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ItemAssignment>(create);
  static ItemAssignment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get projectItemId => $_getI64(0);
  @$pb.TagNumber(1)
  set projectItemId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectItemId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get projectId => $_getI64(1);
  @$pb.TagNumber(2)
  set projectId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get unitNo => $_getSZ(2);
  @$pb.TagNumber(3)
  set unitNo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnitNo() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnitNo() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get itemCode => $_getSZ(3);
  @$pb.TagNumber(4)
  set itemCode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasItemCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearItemCode() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get itemName => $_getSZ(4);
  @$pb.TagNumber(5)
  set itemName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasItemName() => $_has(4);
  @$pb.TagNumber(5)
  void clearItemName() => $_clearField(5);
}

/// 품목 코드와 이름(ListItems). 같은 코드에 이름이 여러 개면 여러 줄로 나온다.
class Item extends $pb.GeneratedMessage {
  factory Item({
    $core.String? itemCode,
    $core.String? itemName,
  }) {
    final result = create();
    if (itemCode != null) result.itemCode = itemCode;
    if (itemName != null) result.itemName = itemName;
    return result;
  }

  Item._();

  factory Item.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Item.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Item',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'itemCode')
    ..aOS(2, _omitFieldNames ? '' : 'itemName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Item clone() => Item()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Item copyWith(void Function(Item) updates) =>
      super.copyWith((message) => updates(message as Item)) as Item;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Item create() => Item._();
  @$core.override
  Item createEmptyInstance() => create();
  static $pb.PbList<Item> createRepeated() => $pb.PbList<Item>();
  @$core.pragma('dart2js:noInline')
  static Item getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Item>(create);
  static Item? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get itemName => $_getSZ(1);
  @$pb.TagNumber(2)
  set itemName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasItemName() => $_has(1);
  @$pb.TagNumber(2)
  void clearItemName() => $_clearField(2);
}

class CreateProjectItemsRequest extends $pb.GeneratedMessage {
  factory CreateProjectItemsRequest({
    $fixnum.Int64? projectId,
    $core.Iterable<ItemAssignment>? items,
  }) {
    final result = create();
    if (projectId != null) result.projectId = projectId;
    if (items != null) result.items.addAll(items);
    return result;
  }

  CreateProjectItemsRequest._();

  factory CreateProjectItemsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateProjectItemsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectItemsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'projectId')
    ..pc<ItemAssignment>(2, _omitFieldNames ? '' : 'items', $pb.PbFieldType.PM,
        subBuilder: ItemAssignment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectItemsRequest clone() =>
      CreateProjectItemsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectItemsRequest copyWith(
          void Function(CreateProjectItemsRequest) updates) =>
      super.copyWith((message) => updates(message as CreateProjectItemsRequest))
          as CreateProjectItemsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateProjectItemsRequest create() => CreateProjectItemsRequest._();
  @$core.override
  CreateProjectItemsRequest createEmptyInstance() => create();
  static $pb.PbList<CreateProjectItemsRequest> createRepeated() =>
      $pb.PbList<CreateProjectItemsRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateProjectItemsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectItemsRequest>(create);
  static CreateProjectItemsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get projectId => $_getI64(0);
  @$pb.TagNumber(1)
  set projectId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<ItemAssignment> get items => $_getList(1);
}

class CreateProjectItemsResponse extends $pb.GeneratedMessage {
  factory CreateProjectItemsResponse({
    $core.Iterable<ItemAssignment>? items,
  }) {
    final result = create();
    if (items != null) result.items.addAll(items);
    return result;
  }

  CreateProjectItemsResponse._();

  factory CreateProjectItemsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateProjectItemsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectItemsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<ItemAssignment>(1, _omitFieldNames ? '' : 'items', $pb.PbFieldType.PM,
        subBuilder: ItemAssignment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectItemsResponse clone() =>
      CreateProjectItemsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectItemsResponse copyWith(
          void Function(CreateProjectItemsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CreateProjectItemsResponse))
          as CreateProjectItemsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateProjectItemsResponse create() => CreateProjectItemsResponse._();
  @$core.override
  CreateProjectItemsResponse createEmptyInstance() => create();
  static $pb.PbList<CreateProjectItemsResponse> createRepeated() =>
      $pb.PbList<CreateProjectItemsResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateProjectItemsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectItemsResponse>(create);
  static CreateProjectItemsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ItemAssignment> get items => $_getList(0);
}

class UpdateProjectItemRequest extends $pb.GeneratedMessage {
  factory UpdateProjectItemRequest({
    ItemAssignment? item,
  }) {
    final result = create();
    if (item != null) result.item = item;
    return result;
  }

  UpdateProjectItemRequest._();

  factory UpdateProjectItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateProjectItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateProjectItemRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<ItemAssignment>(1, _omitFieldNames ? '' : 'item',
        subBuilder: ItemAssignment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectItemRequest clone() =>
      UpdateProjectItemRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectItemRequest copyWith(
          void Function(UpdateProjectItemRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateProjectItemRequest))
          as UpdateProjectItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateProjectItemRequest create() => UpdateProjectItemRequest._();
  @$core.override
  UpdateProjectItemRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateProjectItemRequest> createRepeated() =>
      $pb.PbList<UpdateProjectItemRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateProjectItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateProjectItemRequest>(create);
  static UpdateProjectItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  ItemAssignment get item => $_getN(0);
  @$pb.TagNumber(1)
  set item(ItemAssignment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasItem() => $_has(0);
  @$pb.TagNumber(1)
  void clearItem() => $_clearField(1);
  @$pb.TagNumber(1)
  ItemAssignment ensureItem() => $_ensure(0);
}

class UpdateProjectItemResponse extends $pb.GeneratedMessage {
  factory UpdateProjectItemResponse({
    ItemAssignment? item,
  }) {
    final result = create();
    if (item != null) result.item = item;
    return result;
  }

  UpdateProjectItemResponse._();

  factory UpdateProjectItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateProjectItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateProjectItemResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<ItemAssignment>(1, _omitFieldNames ? '' : 'item',
        subBuilder: ItemAssignment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectItemResponse clone() =>
      UpdateProjectItemResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectItemResponse copyWith(
          void Function(UpdateProjectItemResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateProjectItemResponse))
          as UpdateProjectItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateProjectItemResponse create() => UpdateProjectItemResponse._();
  @$core.override
  UpdateProjectItemResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateProjectItemResponse> createRepeated() =>
      $pb.PbList<UpdateProjectItemResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateProjectItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateProjectItemResponse>(create);
  static UpdateProjectItemResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ItemAssignment get item => $_getN(0);
  @$pb.TagNumber(1)
  set item(ItemAssignment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasItem() => $_has(0);
  @$pb.TagNumber(1)
  void clearItem() => $_clearField(1);
  @$pb.TagNumber(1)
  ItemAssignment ensureItem() => $_ensure(0);
}

class DeleteProjectItemRequest extends $pb.GeneratedMessage {
  factory DeleteProjectItemRequest({
    $fixnum.Int64? projectItemId,
  }) {
    final result = create();
    if (projectItemId != null) result.projectItemId = projectItemId;
    return result;
  }

  DeleteProjectItemRequest._();

  factory DeleteProjectItemRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteProjectItemRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectItemRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'projectItemId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectItemRequest clone() =>
      DeleteProjectItemRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectItemRequest copyWith(
          void Function(DeleteProjectItemRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectItemRequest))
          as DeleteProjectItemRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteProjectItemRequest create() => DeleteProjectItemRequest._();
  @$core.override
  DeleteProjectItemRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteProjectItemRequest> createRepeated() =>
      $pb.PbList<DeleteProjectItemRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectItemRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectItemRequest>(create);
  static DeleteProjectItemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get projectItemId => $_getI64(0);
  @$pb.TagNumber(1)
  set projectItemId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectItemId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectItemId() => $_clearField(1);
}

class DeleteProjectItemResponse extends $pb.GeneratedMessage {
  factory DeleteProjectItemResponse() => create();

  DeleteProjectItemResponse._();

  factory DeleteProjectItemResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteProjectItemResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectItemResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectItemResponse clone() =>
      DeleteProjectItemResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectItemResponse copyWith(
          void Function(DeleteProjectItemResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectItemResponse))
          as DeleteProjectItemResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteProjectItemResponse create() => DeleteProjectItemResponse._();
  @$core.override
  DeleteProjectItemResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteProjectItemResponse> createRepeated() =>
      $pb.PbList<DeleteProjectItemResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectItemResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectItemResponse>(create);
  static DeleteProjectItemResponse? _defaultInstance;
}

class ListItemsRequest extends $pb.GeneratedMessage {
  factory ListItemsRequest({
    $fixnum.Int64? projectId,
  }) {
    final result = create();
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  ListItemsRequest._();

  factory ListItemsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListItemsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListItemsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItemsRequest clone() => ListItemsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItemsRequest copyWith(void Function(ListItemsRequest) updates) =>
      super.copyWith((message) => updates(message as ListItemsRequest))
          as ListItemsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListItemsRequest create() => ListItemsRequest._();
  @$core.override
  ListItemsRequest createEmptyInstance() => create();
  static $pb.PbList<ListItemsRequest> createRepeated() =>
      $pb.PbList<ListItemsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListItemsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListItemsRequest>(create);
  static ListItemsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get projectId => $_getI64(0);
  @$pb.TagNumber(1)
  set projectId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);
}

class ListItemsResponse extends $pb.GeneratedMessage {
  factory ListItemsResponse({
    $core.Iterable<Item>? items,
  }) {
    final result = create();
    if (items != null) result.items.addAll(items);
    return result;
  }

  ListItemsResponse._();

  factory ListItemsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListItemsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListItemsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<Item>(1, _omitFieldNames ? '' : 'items', $pb.PbFieldType.PM,
        subBuilder: Item.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItemsResponse clone() => ListItemsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListItemsResponse copyWith(void Function(ListItemsResponse) updates) =>
      super.copyWith((message) => updates(message as ListItemsResponse))
          as ListItemsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListItemsResponse create() => ListItemsResponse._();
  @$core.override
  ListItemsResponse createEmptyInstance() => create();
  static $pb.PbList<ListItemsResponse> createRepeated() =>
      $pb.PbList<ListItemsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListItemsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListItemsResponse>(create);
  static ListItemsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Item> get items => $_getList(0);
}

class Pass extends $pb.GeneratedMessage {
  factory Pass({
    $fixnum.Int64? passId,
    $fixnum.Int64? jobId,
    $core.int? passNo,
    $1.Timestamp? startedAt,
    $1.Timestamp? endedAt,
    PassType? passType,
    $0.Author? createdBy,
    $0.Author? updatedBy,
  }) {
    final result = create();
    if (passId != null) result.passId = passId;
    if (jobId != null) result.jobId = jobId;
    if (passNo != null) result.passNo = passNo;
    if (startedAt != null) result.startedAt = startedAt;
    if (endedAt != null) result.endedAt = endedAt;
    if (passType != null) result.passType = passType;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Pass._();

  factory Pass.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Pass.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Pass',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'passId')
    ..aInt64(2, _omitFieldNames ? '' : 'jobId')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'passNo', $pb.PbFieldType.O3)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'endedAt',
        subBuilder: $1.Timestamp.create)
    ..e<PassType>(6, _omitFieldNames ? '' : 'passType', $pb.PbFieldType.OE,
        defaultOrMaker: PassType.PASS_TYPE_UNSPECIFIED,
        valueOf: PassType.valueOf,
        enumValues: PassType.values)
    ..aOM<$0.Author>(7, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(8, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pass clone() => Pass()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Pass copyWith(void Function(Pass) updates) =>
      super.copyWith((message) => updates(message as Pass)) as Pass;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Pass create() => Pass._();
  @$core.override
  Pass createEmptyInstance() => create();
  static $pb.PbList<Pass> createRepeated() => $pb.PbList<Pass>();
  @$core.pragma('dart2js:noInline')
  static Pass getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Pass>(create);
  static Pass? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get passId => $_getI64(0);
  @$pb.TagNumber(1)
  set passId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPassId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get jobId => $_getI64(1);
  @$pb.TagNumber(2)
  set jobId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobId() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get passNo => $_getIZ(2);
  @$pb.TagNumber(3)
  set passNo($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassNo() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassNo() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.Timestamp get startedAt => $_getN(3);
  @$pb.TagNumber(4)
  set startedAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStartedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureStartedAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $1.Timestamp get endedAt => $_getN(4);
  @$pb.TagNumber(5)
  set endedAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEndedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureEndedAt() => $_ensure(4);

  @$pb.TagNumber(6)
  PassType get passType => $_getN(5);
  @$pb.TagNumber(6)
  set passType(PassType value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPassType() => $_has(5);
  @$pb.TagNumber(6)
  void clearPassType() => $_clearField(6);

  @$pb.TagNumber(7)
  $0.Author get createdBy => $_getN(6);
  @$pb.TagNumber(7)
  set createdBy($0.Author value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedBy() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedBy() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Author ensureCreatedBy() => $_ensure(6);

  @$pb.TagNumber(8)
  $0.Author get updatedBy => $_getN(7);
  @$pb.TagNumber(8)
  set updatedBy($0.Author value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdatedBy() => $_has(7);
  @$pb.TagNumber(8)
  void clearUpdatedBy() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Author ensureUpdatedBy() => $_ensure(7);
}

/// 목록 한 행. 이름·개수는 조인·집계한 표시용 값이다.
class JobSummary extends $pb.GeneratedMessage {
  factory JobSummary({
    Job? job,
    $core.String? workerName,
    $core.Iterable<$core.String>? equipmentNames,
    $core.int? passCount,
    $core.int? attachmentCount,
    $core.bool? hasReport,
    WorkerType? workerType,
    $core.Iterable<Pass>? passes,
  }) {
    final result = create();
    if (job != null) result.job = job;
    if (workerName != null) result.workerName = workerName;
    if (equipmentNames != null) result.equipmentNames.addAll(equipmentNames);
    if (passCount != null) result.passCount = passCount;
    if (attachmentCount != null) result.attachmentCount = attachmentCount;
    if (hasReport != null) result.hasReport = hasReport;
    if (workerType != null) result.workerType = workerType;
    if (passes != null) result.passes.addAll(passes);
    return result;
  }

  JobSummary._();

  factory JobSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JobSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..aOS(2, _omitFieldNames ? '' : 'workerName')
    ..pPS(4, _omitFieldNames ? '' : 'equipmentNames')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'passCount', $pb.PbFieldType.O3)
    ..a<$core.int>(
        6, _omitFieldNames ? '' : 'attachmentCount', $pb.PbFieldType.O3)
    ..aOB(7, _omitFieldNames ? '' : 'hasReport')
    ..e<WorkerType>(8, _omitFieldNames ? '' : 'workerType', $pb.PbFieldType.OE,
        defaultOrMaker: WorkerType.WORKER_TYPE_UNSPECIFIED,
        valueOf: WorkerType.valueOf,
        enumValues: WorkerType.values)
    ..pc<Pass>(9, _omitFieldNames ? '' : 'passes', $pb.PbFieldType.PM,
        subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobSummary clone() => JobSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobSummary copyWith(void Function(JobSummary) updates) =>
      super.copyWith((message) => updates(message as JobSummary)) as JobSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JobSummary create() => JobSummary._();
  @$core.override
  JobSummary createEmptyInstance() => create();
  static $pb.PbList<JobSummary> createRepeated() => $pb.PbList<JobSummary>();
  @$core.pragma('dart2js:noInline')
  static JobSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobSummary>(create);
  static JobSummary? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get workerName => $_getSZ(1);
  @$pb.TagNumber(2)
  set workerName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkerName() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkerName() => $_clearField(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get equipmentNames => $_getList(2);

  @$pb.TagNumber(5)
  $core.int get passCount => $_getIZ(3);
  @$pb.TagNumber(5)
  set passCount($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(5)
  $core.bool hasPassCount() => $_has(3);
  @$pb.TagNumber(5)
  void clearPassCount() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get attachmentCount => $_getIZ(4);
  @$pb.TagNumber(6)
  set attachmentCount($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(6)
  $core.bool hasAttachmentCount() => $_has(4);
  @$pb.TagNumber(6)
  void clearAttachmentCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get hasReport => $_getBF(5);
  @$pb.TagNumber(7)
  set hasReport($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(7)
  $core.bool hasHasReport() => $_has(5);
  @$pb.TagNumber(7)
  void clearHasReport() => $_clearField(7);

  @$pb.TagNumber(8)
  WorkerType get workerType => $_getN(6);
  @$pb.TagNumber(8)
  set workerType(WorkerType value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasWorkerType() => $_has(6);
  @$pb.TagNumber(8)
  void clearWorkerType() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<Pass> get passes => $_getList(7);
}

/// 관리 · 조회 목록. ListJobs처럼 검색어 · 페이지 · 전체 건수. project_no 오름차순.
class ListProjectsRequest extends $pb.GeneratedMessage {
  factory ListProjectsRequest({
    $core.String? query,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = create();
    if (query != null) result.query = query;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListProjectsRequest._();

  factory ListProjectsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListProjectsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProjectsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsRequest clone() => ListProjectsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsRequest copyWith(void Function(ListProjectsRequest) updates) =>
      super.copyWith((message) => updates(message as ListProjectsRequest))
          as ListProjectsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListProjectsRequest create() => ListProjectsRequest._();
  @$core.override
  ListProjectsRequest createEmptyInstance() => create();
  static $pb.PbList<ListProjectsRequest> createRepeated() =>
      $pb.PbList<ListProjectsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListProjectsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProjectsRequest>(create);
  static ListProjectsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$pb.TagNumber(1)
  set query($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$pb.TagNumber(1)
  void clearQuery() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(2)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageSize() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageToken() => $_clearField(3);
}

class ListProjectsResponse extends $pb.GeneratedMessage {
  factory ListProjectsResponse({
    $core.Iterable<Project>? projects,
    $core.String? nextPageToken,
    $core.int? totalCount,
    $core.Iterable<ProjectFilter>? projectDetails,
  }) {
    final result = create();
    if (projects != null) result.projects.addAll(projects);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    if (projectDetails != null) result.projectDetails.addAll(projectDetails);
    return result;
  }

  ListProjectsResponse._();

  factory ListProjectsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListProjectsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProjectsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<Project>(1, _omitFieldNames ? '' : 'projects', $pb.PbFieldType.PM,
        subBuilder: Project.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..pc<ProjectFilter>(
        4, _omitFieldNames ? '' : 'projectDetails', $pb.PbFieldType.PM,
        subBuilder: ProjectFilter.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsResponse clone() =>
      ListProjectsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProjectsResponse copyWith(void Function(ListProjectsResponse) updates) =>
      super.copyWith((message) => updates(message as ListProjectsResponse))
          as ListProjectsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListProjectsResponse create() => ListProjectsResponse._();
  @$core.override
  ListProjectsResponse createEmptyInstance() => create();
  static $pb.PbList<ListProjectsResponse> createRepeated() =>
      $pb.PbList<ListProjectsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListProjectsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProjectsResponse>(create);
  static ListProjectsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Project> get projects => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<ProjectFilter> get projectDetails => $_getList(3);
}

class GetProjectRequest extends $pb.GeneratedMessage {
  factory GetProjectRequest({
    $fixnum.Int64? projectId,
  }) {
    final result = create();
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  GetProjectRequest._();

  factory GetProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProjectRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectRequest clone() => GetProjectRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectRequest copyWith(void Function(GetProjectRequest) updates) =>
      super.copyWith((message) => updates(message as GetProjectRequest))
          as GetProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetProjectRequest create() => GetProjectRequest._();
  @$core.override
  GetProjectRequest createEmptyInstance() => create();
  static $pb.PbList<GetProjectRequest> createRepeated() =>
      $pb.PbList<GetProjectRequest>();
  @$core.pragma('dart2js:noInline')
  static GetProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProjectRequest>(create);
  static GetProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get projectId => $_getI64(0);
  @$pb.TagNumber(1)
  set projectId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectId() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectId() => $_clearField(1);
}

class GetProjectResponse extends $pb.GeneratedMessage {
  factory GetProjectResponse({
    ProjectFilter? project,
    $core.int? ragChunks,
  }) {
    final result = create();
    if (project != null) result.project = project;
    if (ragChunks != null) result.ragChunks = ragChunks;
    return result;
  }

  GetProjectResponse._();

  factory GetProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetProjectResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<ProjectFilter>(1, _omitFieldNames ? '' : 'project',
        subBuilder: ProjectFilter.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'ragChunks', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectResponse clone() => GetProjectResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetProjectResponse copyWith(void Function(GetProjectResponse) updates) =>
      super.copyWith((message) => updates(message as GetProjectResponse))
          as GetProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetProjectResponse create() => GetProjectResponse._();
  @$core.override
  GetProjectResponse createEmptyInstance() => create();
  static $pb.PbList<GetProjectResponse> createRepeated() =>
      $pb.PbList<GetProjectResponse>();
  @$core.pragma('dart2js:noInline')
  static GetProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetProjectResponse>(create);
  static GetProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ProjectFilter get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(ProjectFilter value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  ProjectFilter ensureProject() => $_ensure(0);

  /// RAG 색인 청크 수(RagService.GetIndexStats의 rag_chunks_by_project). 색인이 없으면 0.
  /// RAG 서버가 설정되지 않았거나 답하지 않으면 비어 있다(공사 조회는 실패하지 않는다).
  @$pb.TagNumber(2)
  $core.int get ragChunks => $_getIZ(1);
  @$pb.TagNumber(2)
  set ragChunks($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRagChunks() => $_has(1);
  @$pb.TagNumber(2)
  void clearRagChunks() => $_clearField(2);
}

class GetWorkerRequest extends $pb.GeneratedMessage {
  factory GetWorkerRequest({
    $fixnum.Int64? workerId,
  }) {
    final result = create();
    if (workerId != null) result.workerId = workerId;
    return result;
  }

  GetWorkerRequest._();

  factory GetWorkerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWorkerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWorkerRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'workerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWorkerRequest clone() => GetWorkerRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWorkerRequest copyWith(void Function(GetWorkerRequest) updates) =>
      super.copyWith((message) => updates(message as GetWorkerRequest))
          as GetWorkerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWorkerRequest create() => GetWorkerRequest._();
  @$core.override
  GetWorkerRequest createEmptyInstance() => create();
  static $pb.PbList<GetWorkerRequest> createRepeated() =>
      $pb.PbList<GetWorkerRequest>();
  @$core.pragma('dart2js:noInline')
  static GetWorkerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWorkerRequest>(create);
  static GetWorkerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get workerId => $_getI64(0);
  @$pb.TagNumber(1)
  set workerId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkerId() => $_clearField(1);
}

class GetWorkerResponse extends $pb.GeneratedMessage {
  factory GetWorkerResponse({
    Worker? worker,
    $core.int? jobCount,
  }) {
    final result = create();
    if (worker != null) result.worker = worker;
    if (jobCount != null) result.jobCount = jobCount;
    return result;
  }

  GetWorkerResponse._();

  factory GetWorkerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWorkerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWorkerResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Worker>(1, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'jobCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWorkerResponse clone() => GetWorkerResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWorkerResponse copyWith(void Function(GetWorkerResponse) updates) =>
      super.copyWith((message) => updates(message as GetWorkerResponse))
          as GetWorkerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWorkerResponse create() => GetWorkerResponse._();
  @$core.override
  GetWorkerResponse createEmptyInstance() => create();
  static $pb.PbList<GetWorkerResponse> createRepeated() =>
      $pb.PbList<GetWorkerResponse>();
  @$core.pragma('dart2js:noInline')
  static GetWorkerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWorkerResponse>(create);
  static GetWorkerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Worker get worker => $_getN(0);
  @$pb.TagNumber(1)
  set worker(Worker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorker() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorker() => $_clearField(1);
  @$pb.TagNumber(1)
  Worker ensureWorker() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get jobCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set jobCount($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobCount() => $_clearField(2);
}

class GetEquipmentRequest extends $pb.GeneratedMessage {
  factory GetEquipmentRequest({
    $fixnum.Int64? equipmentId,
  }) {
    final result = create();
    if (equipmentId != null) result.equipmentId = equipmentId;
    return result;
  }

  GetEquipmentRequest._();

  factory GetEquipmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetEquipmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEquipmentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'equipmentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEquipmentRequest clone() => GetEquipmentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEquipmentRequest copyWith(void Function(GetEquipmentRequest) updates) =>
      super.copyWith((message) => updates(message as GetEquipmentRequest))
          as GetEquipmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetEquipmentRequest create() => GetEquipmentRequest._();
  @$core.override
  GetEquipmentRequest createEmptyInstance() => create();
  static $pb.PbList<GetEquipmentRequest> createRepeated() =>
      $pb.PbList<GetEquipmentRequest>();
  @$core.pragma('dart2js:noInline')
  static GetEquipmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEquipmentRequest>(create);
  static GetEquipmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get equipmentId => $_getI64(0);
  @$pb.TagNumber(1)
  set equipmentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipmentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipmentId() => $_clearField(1);
}

class GetEquipmentResponse extends $pb.GeneratedMessage {
  factory GetEquipmentResponse({
    Equipment? equipment,
    $core.int? jobCount,
    $core.int? assetCount,
  }) {
    final result = create();
    if (equipment != null) result.equipment = equipment;
    if (jobCount != null) result.jobCount = jobCount;
    if (assetCount != null) result.assetCount = assetCount;
    return result;
  }

  GetEquipmentResponse._();

  factory GetEquipmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetEquipmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEquipmentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Equipment>(1, _omitFieldNames ? '' : 'equipment',
        subBuilder: Equipment.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'jobCount', $pb.PbFieldType.O3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'assetCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEquipmentResponse clone() =>
      GetEquipmentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEquipmentResponse copyWith(void Function(GetEquipmentResponse) updates) =>
      super.copyWith((message) => updates(message as GetEquipmentResponse))
          as GetEquipmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetEquipmentResponse create() => GetEquipmentResponse._();
  @$core.override
  GetEquipmentResponse createEmptyInstance() => create();
  static $pb.PbList<GetEquipmentResponse> createRepeated() =>
      $pb.PbList<GetEquipmentResponse>();
  @$core.pragma('dart2js:noInline')
  static GetEquipmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEquipmentResponse>(create);
  static GetEquipmentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Equipment get equipment => $_getN(0);
  @$pb.TagNumber(1)
  set equipment(Equipment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipment() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipment() => $_clearField(1);
  @$pb.TagNumber(1)
  Equipment ensureEquipment() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.int get jobCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set jobCount($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get assetCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set assetCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAssetCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAssetCount() => $_clearField(3);
}

class CreateProjectRequest extends $pb.GeneratedMessage {
  factory CreateProjectRequest({
    Project? project,
  }) {
    final result = create();
    if (project != null) result.project = project;
    return result;
  }

  CreateProjectRequest._();

  factory CreateProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Project>(1, _omitFieldNames ? '' : 'project',
        subBuilder: Project.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectRequest clone() =>
      CreateProjectRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectRequest copyWith(void Function(CreateProjectRequest) updates) =>
      super.copyWith((message) => updates(message as CreateProjectRequest))
          as CreateProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateProjectRequest create() => CreateProjectRequest._();
  @$core.override
  CreateProjectRequest createEmptyInstance() => create();
  static $pb.PbList<CreateProjectRequest> createRepeated() =>
      $pb.PbList<CreateProjectRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectRequest>(create);
  static CreateProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Project get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(Project value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  Project ensureProject() => $_ensure(0);
}

class CreateProjectResponse extends $pb.GeneratedMessage {
  factory CreateProjectResponse({
    Project? project,
  }) {
    final result = create();
    if (project != null) result.project = project;
    return result;
  }

  CreateProjectResponse._();

  factory CreateProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateProjectResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Project>(1, _omitFieldNames ? '' : 'project',
        subBuilder: Project.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectResponse clone() =>
      CreateProjectResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateProjectResponse copyWith(
          void Function(CreateProjectResponse) updates) =>
      super.copyWith((message) => updates(message as CreateProjectResponse))
          as CreateProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateProjectResponse create() => CreateProjectResponse._();
  @$core.override
  CreateProjectResponse createEmptyInstance() => create();
  static $pb.PbList<CreateProjectResponse> createRepeated() =>
      $pb.PbList<CreateProjectResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateProjectResponse>(create);
  static CreateProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Project get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(Project value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  Project ensureProject() => $_ensure(0);
}

class CreateWorkerRequest extends $pb.GeneratedMessage {
  factory CreateWorkerRequest({
    Worker? worker,
  }) {
    final result = create();
    if (worker != null) result.worker = worker;
    return result;
  }

  CreateWorkerRequest._();

  factory CreateWorkerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateWorkerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateWorkerRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Worker>(1, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorkerRequest clone() => CreateWorkerRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorkerRequest copyWith(void Function(CreateWorkerRequest) updates) =>
      super.copyWith((message) => updates(message as CreateWorkerRequest))
          as CreateWorkerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateWorkerRequest create() => CreateWorkerRequest._();
  @$core.override
  CreateWorkerRequest createEmptyInstance() => create();
  static $pb.PbList<CreateWorkerRequest> createRepeated() =>
      $pb.PbList<CreateWorkerRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateWorkerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateWorkerRequest>(create);
  static CreateWorkerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Worker get worker => $_getN(0);
  @$pb.TagNumber(1)
  set worker(Worker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorker() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorker() => $_clearField(1);
  @$pb.TagNumber(1)
  Worker ensureWorker() => $_ensure(0);
}

class CreateWorkerResponse extends $pb.GeneratedMessage {
  factory CreateWorkerResponse({
    Worker? worker,
  }) {
    final result = create();
    if (worker != null) result.worker = worker;
    return result;
  }

  CreateWorkerResponse._();

  factory CreateWorkerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateWorkerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateWorkerResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Worker>(1, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorkerResponse clone() =>
      CreateWorkerResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateWorkerResponse copyWith(void Function(CreateWorkerResponse) updates) =>
      super.copyWith((message) => updates(message as CreateWorkerResponse))
          as CreateWorkerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateWorkerResponse create() => CreateWorkerResponse._();
  @$core.override
  CreateWorkerResponse createEmptyInstance() => create();
  static $pb.PbList<CreateWorkerResponse> createRepeated() =>
      $pb.PbList<CreateWorkerResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateWorkerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateWorkerResponse>(create);
  static CreateWorkerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Worker get worker => $_getN(0);
  @$pb.TagNumber(1)
  set worker(Worker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorker() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorker() => $_clearField(1);
  @$pb.TagNumber(1)
  Worker ensureWorker() => $_ensure(0);
}

class UpdateWorkerRequest extends $pb.GeneratedMessage {
  factory UpdateWorkerRequest({
    Worker? worker,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (worker != null) result.worker = worker;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateWorkerRequest._();

  factory UpdateWorkerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateWorkerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateWorkerRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Worker>(1, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateWorkerRequest clone() => UpdateWorkerRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateWorkerRequest copyWith(void Function(UpdateWorkerRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateWorkerRequest))
          as UpdateWorkerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateWorkerRequest create() => UpdateWorkerRequest._();
  @$core.override
  UpdateWorkerRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateWorkerRequest> createRepeated() =>
      $pb.PbList<UpdateWorkerRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateWorkerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateWorkerRequest>(create);
  static UpdateWorkerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Worker get worker => $_getN(0);
  @$pb.TagNumber(1)
  set worker(Worker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorker() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorker() => $_clearField(1);
  @$pb.TagNumber(1)
  Worker ensureWorker() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateWorkerResponse extends $pb.GeneratedMessage {
  factory UpdateWorkerResponse({
    Worker? worker,
  }) {
    final result = create();
    if (worker != null) result.worker = worker;
    return result;
  }

  UpdateWorkerResponse._();

  factory UpdateWorkerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateWorkerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateWorkerResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Worker>(1, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateWorkerResponse clone() =>
      UpdateWorkerResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateWorkerResponse copyWith(void Function(UpdateWorkerResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateWorkerResponse))
          as UpdateWorkerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateWorkerResponse create() => UpdateWorkerResponse._();
  @$core.override
  UpdateWorkerResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateWorkerResponse> createRepeated() =>
      $pb.PbList<UpdateWorkerResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateWorkerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateWorkerResponse>(create);
  static UpdateWorkerResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Worker get worker => $_getN(0);
  @$pb.TagNumber(1)
  set worker(Worker value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasWorker() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorker() => $_clearField(1);
  @$pb.TagNumber(1)
  Worker ensureWorker() => $_ensure(0);
}

class DeleteWorkerRequest extends $pb.GeneratedMessage {
  factory DeleteWorkerRequest({
    $fixnum.Int64? workerId,
  }) {
    final result = create();
    if (workerId != null) result.workerId = workerId;
    return result;
  }

  DeleteWorkerRequest._();

  factory DeleteWorkerRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteWorkerRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteWorkerRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'workerId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkerRequest clone() => DeleteWorkerRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkerRequest copyWith(void Function(DeleteWorkerRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteWorkerRequest))
          as DeleteWorkerRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteWorkerRequest create() => DeleteWorkerRequest._();
  @$core.override
  DeleteWorkerRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteWorkerRequest> createRepeated() =>
      $pb.PbList<DeleteWorkerRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteWorkerRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteWorkerRequest>(create);
  static DeleteWorkerRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get workerId => $_getI64(0);
  @$pb.TagNumber(1)
  set workerId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasWorkerId() => $_has(0);
  @$pb.TagNumber(1)
  void clearWorkerId() => $_clearField(1);
}

class DeleteWorkerResponse extends $pb.GeneratedMessage {
  factory DeleteWorkerResponse() => create();

  DeleteWorkerResponse._();

  factory DeleteWorkerResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteWorkerResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteWorkerResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkerResponse clone() =>
      DeleteWorkerResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteWorkerResponse copyWith(void Function(DeleteWorkerResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteWorkerResponse))
          as DeleteWorkerResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteWorkerResponse create() => DeleteWorkerResponse._();
  @$core.override
  DeleteWorkerResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteWorkerResponse> createRepeated() =>
      $pb.PbList<DeleteWorkerResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteWorkerResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteWorkerResponse>(create);
  static DeleteWorkerResponse? _defaultInstance;
}

class CreateEquipmentRequest extends $pb.GeneratedMessage {
  factory CreateEquipmentRequest({
    Equipment? equipment,
  }) {
    final result = create();
    if (equipment != null) result.equipment = equipment;
    return result;
  }

  CreateEquipmentRequest._();

  factory CreateEquipmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateEquipmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateEquipmentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Equipment>(1, _omitFieldNames ? '' : 'equipment',
        subBuilder: Equipment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateEquipmentRequest clone() =>
      CreateEquipmentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateEquipmentRequest copyWith(
          void Function(CreateEquipmentRequest) updates) =>
      super.copyWith((message) => updates(message as CreateEquipmentRequest))
          as CreateEquipmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateEquipmentRequest create() => CreateEquipmentRequest._();
  @$core.override
  CreateEquipmentRequest createEmptyInstance() => create();
  static $pb.PbList<CreateEquipmentRequest> createRepeated() =>
      $pb.PbList<CreateEquipmentRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateEquipmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateEquipmentRequest>(create);
  static CreateEquipmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Equipment get equipment => $_getN(0);
  @$pb.TagNumber(1)
  set equipment(Equipment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipment() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipment() => $_clearField(1);
  @$pb.TagNumber(1)
  Equipment ensureEquipment() => $_ensure(0);
}

class CreateEquipmentResponse extends $pb.GeneratedMessage {
  factory CreateEquipmentResponse({
    Equipment? equipment,
  }) {
    final result = create();
    if (equipment != null) result.equipment = equipment;
    return result;
  }

  CreateEquipmentResponse._();

  factory CreateEquipmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateEquipmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateEquipmentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Equipment>(1, _omitFieldNames ? '' : 'equipment',
        subBuilder: Equipment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateEquipmentResponse clone() =>
      CreateEquipmentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateEquipmentResponse copyWith(
          void Function(CreateEquipmentResponse) updates) =>
      super.copyWith((message) => updates(message as CreateEquipmentResponse))
          as CreateEquipmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateEquipmentResponse create() => CreateEquipmentResponse._();
  @$core.override
  CreateEquipmentResponse createEmptyInstance() => create();
  static $pb.PbList<CreateEquipmentResponse> createRepeated() =>
      $pb.PbList<CreateEquipmentResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateEquipmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateEquipmentResponse>(create);
  static CreateEquipmentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Equipment get equipment => $_getN(0);
  @$pb.TagNumber(1)
  set equipment(Equipment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipment() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipment() => $_clearField(1);
  @$pb.TagNumber(1)
  Equipment ensureEquipment() => $_ensure(0);
}

class UpdateEquipmentRequest extends $pb.GeneratedMessage {
  factory UpdateEquipmentRequest({
    Equipment? equipment,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (equipment != null) result.equipment = equipment;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateEquipmentRequest._();

  factory UpdateEquipmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateEquipmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateEquipmentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Equipment>(1, _omitFieldNames ? '' : 'equipment',
        subBuilder: Equipment.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateEquipmentRequest clone() =>
      UpdateEquipmentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateEquipmentRequest copyWith(
          void Function(UpdateEquipmentRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateEquipmentRequest))
          as UpdateEquipmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateEquipmentRequest create() => UpdateEquipmentRequest._();
  @$core.override
  UpdateEquipmentRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateEquipmentRequest> createRepeated() =>
      $pb.PbList<UpdateEquipmentRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateEquipmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateEquipmentRequest>(create);
  static UpdateEquipmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Equipment get equipment => $_getN(0);
  @$pb.TagNumber(1)
  set equipment(Equipment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipment() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipment() => $_clearField(1);
  @$pb.TagNumber(1)
  Equipment ensureEquipment() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateEquipmentResponse extends $pb.GeneratedMessage {
  factory UpdateEquipmentResponse({
    Equipment? equipment,
  }) {
    final result = create();
    if (equipment != null) result.equipment = equipment;
    return result;
  }

  UpdateEquipmentResponse._();

  factory UpdateEquipmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateEquipmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateEquipmentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Equipment>(1, _omitFieldNames ? '' : 'equipment',
        subBuilder: Equipment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateEquipmentResponse clone() =>
      UpdateEquipmentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateEquipmentResponse copyWith(
          void Function(UpdateEquipmentResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateEquipmentResponse))
          as UpdateEquipmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateEquipmentResponse create() => UpdateEquipmentResponse._();
  @$core.override
  UpdateEquipmentResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateEquipmentResponse> createRepeated() =>
      $pb.PbList<UpdateEquipmentResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateEquipmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateEquipmentResponse>(create);
  static UpdateEquipmentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Equipment get equipment => $_getN(0);
  @$pb.TagNumber(1)
  set equipment(Equipment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipment() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipment() => $_clearField(1);
  @$pb.TagNumber(1)
  Equipment ensureEquipment() => $_ensure(0);
}

class DeleteEquipmentRequest extends $pb.GeneratedMessage {
  factory DeleteEquipmentRequest({
    $fixnum.Int64? equipmentId,
  }) {
    final result = create();
    if (equipmentId != null) result.equipmentId = equipmentId;
    return result;
  }

  DeleteEquipmentRequest._();

  factory DeleteEquipmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteEquipmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteEquipmentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'equipmentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteEquipmentRequest clone() =>
      DeleteEquipmentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteEquipmentRequest copyWith(
          void Function(DeleteEquipmentRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteEquipmentRequest))
          as DeleteEquipmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteEquipmentRequest create() => DeleteEquipmentRequest._();
  @$core.override
  DeleteEquipmentRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteEquipmentRequest> createRepeated() =>
      $pb.PbList<DeleteEquipmentRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteEquipmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteEquipmentRequest>(create);
  static DeleteEquipmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get equipmentId => $_getI64(0);
  @$pb.TagNumber(1)
  set equipmentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasEquipmentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearEquipmentId() => $_clearField(1);
}

class DeleteEquipmentResponse extends $pb.GeneratedMessage {
  factory DeleteEquipmentResponse() => create();

  DeleteEquipmentResponse._();

  factory DeleteEquipmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteEquipmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteEquipmentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteEquipmentResponse clone() =>
      DeleteEquipmentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteEquipmentResponse copyWith(
          void Function(DeleteEquipmentResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteEquipmentResponse))
          as DeleteEquipmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteEquipmentResponse create() => DeleteEquipmentResponse._();
  @$core.override
  DeleteEquipmentResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteEquipmentResponse> createRepeated() =>
      $pb.PbList<DeleteEquipmentResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteEquipmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteEquipmentResponse>(create);
  static DeleteEquipmentResponse? _defaultInstance;
}

class UpdateProjectRequest extends $pb.GeneratedMessage {
  factory UpdateProjectRequest({
    Project? project,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (project != null) result.project = project;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateProjectRequest._();

  factory UpdateProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateProjectRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Project>(1, _omitFieldNames ? '' : 'project',
        subBuilder: Project.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectRequest clone() =>
      UpdateProjectRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectRequest copyWith(void Function(UpdateProjectRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateProjectRequest))
          as UpdateProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateProjectRequest create() => UpdateProjectRequest._();
  @$core.override
  UpdateProjectRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateProjectRequest> createRepeated() =>
      $pb.PbList<UpdateProjectRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateProjectRequest>(create);
  static UpdateProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Project get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(Project value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  Project ensureProject() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateProjectResponse extends $pb.GeneratedMessage {
  factory UpdateProjectResponse({
    Project? project,
  }) {
    final result = create();
    if (project != null) result.project = project;
    return result;
  }

  UpdateProjectResponse._();

  factory UpdateProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateProjectResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Project>(1, _omitFieldNames ? '' : 'project',
        subBuilder: Project.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectResponse clone() =>
      UpdateProjectResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateProjectResponse copyWith(
          void Function(UpdateProjectResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateProjectResponse))
          as UpdateProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateProjectResponse create() => UpdateProjectResponse._();
  @$core.override
  UpdateProjectResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateProjectResponse> createRepeated() =>
      $pb.PbList<UpdateProjectResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateProjectResponse>(create);
  static UpdateProjectResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Project get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(Project value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  Project ensureProject() => $_ensure(0);
}

class DeleteProjectRequest extends $pb.GeneratedMessage {
  factory DeleteProjectRequest({
    $core.String? projectNo,
    $fixnum.Int64? projectId,
  }) {
    final result = create();
    if (projectNo != null) result.projectNo = projectNo;
    if (projectId != null) result.projectId = projectId;
    return result;
  }

  DeleteProjectRequest._();

  factory DeleteProjectRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteProjectRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'projectNo')
    ..aInt64(2, _omitFieldNames ? '' : 'projectId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectRequest clone() =>
      DeleteProjectRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectRequest copyWith(void Function(DeleteProjectRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectRequest))
          as DeleteProjectRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteProjectRequest create() => DeleteProjectRequest._();
  @$core.override
  DeleteProjectRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteProjectRequest> createRepeated() =>
      $pb.PbList<DeleteProjectRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectRequest>(create);
  static DeleteProjectRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get projectId => $_getI64(1);
  @$pb.TagNumber(2)
  set projectId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProjectId() => $_has(1);
  @$pb.TagNumber(2)
  void clearProjectId() => $_clearField(2);
}

class DeleteProjectResponse extends $pb.GeneratedMessage {
  factory DeleteProjectResponse() => create();

  DeleteProjectResponse._();

  factory DeleteProjectResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteProjectResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteProjectResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectResponse clone() =>
      DeleteProjectResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteProjectResponse copyWith(
          void Function(DeleteProjectResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteProjectResponse))
          as DeleteProjectResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteProjectResponse create() => DeleteProjectResponse._();
  @$core.override
  DeleteProjectResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteProjectResponse> createRepeated() =>
      $pb.PbList<DeleteProjectResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteProjectResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteProjectResponse>(create);
  static DeleteProjectResponse? _defaultInstance;
}

class CreateJobRequest extends $pb.GeneratedMessage {
  factory CreateJobRequest({
    Job? job,
    $core.Iterable<Pass>? passes,
  }) {
    final result = create();
    if (job != null) result.job = job;
    if (passes != null) result.passes.addAll(passes);
    return result;
  }

  CreateJobRequest._();

  factory CreateJobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateJobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateJobRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..pc<Pass>(2, _omitFieldNames ? '' : 'passes', $pb.PbFieldType.PM,
        subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateJobRequest clone() => CreateJobRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateJobRequest copyWith(void Function(CreateJobRequest) updates) =>
      super.copyWith((message) => updates(message as CreateJobRequest))
          as CreateJobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateJobRequest create() => CreateJobRequest._();
  @$core.override
  CreateJobRequest createEmptyInstance() => create();
  static $pb.PbList<CreateJobRequest> createRepeated() =>
      $pb.PbList<CreateJobRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateJobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateJobRequest>(create);
  static CreateJobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);

  /// 선택. 함께 만들 패스 — pass_no(1 이상, 서로 달라야 한다)만 필수이고 시각은 비워도 된다. pass_id·job_id는 무시한다.
  @$pb.TagNumber(2)
  $pb.PbList<Pass> get passes => $_getList(1);
}

class CreateJobResponse extends $pb.GeneratedMessage {
  factory CreateJobResponse({
    Job? job,
    $core.Iterable<Pass>? passes,
  }) {
    final result = create();
    if (job != null) result.job = job;
    if (passes != null) result.passes.addAll(passes);
    return result;
  }

  CreateJobResponse._();

  factory CreateJobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateJobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateJobResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..pc<Pass>(2, _omitFieldNames ? '' : 'passes', $pb.PbFieldType.PM,
        subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateJobResponse clone() => CreateJobResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateJobResponse copyWith(void Function(CreateJobResponse) updates) =>
      super.copyWith((message) => updates(message as CreateJobResponse))
          as CreateJobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateJobResponse create() => CreateJobResponse._();
  @$core.override
  CreateJobResponse createEmptyInstance() => create();
  static $pb.PbList<CreateJobResponse> createRepeated() =>
      $pb.PbList<CreateJobResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateJobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateJobResponse>(create);
  static CreateJobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Pass> get passes => $_getList(1);
}

class UpdateJobRequest extends $pb.GeneratedMessage {
  factory UpdateJobRequest({
    Job? job,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (job != null) result.job = job;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateJobRequest._();

  factory UpdateJobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateJobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateJobRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateJobRequest clone() => UpdateJobRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateJobRequest copyWith(void Function(UpdateJobRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateJobRequest))
          as UpdateJobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateJobRequest create() => UpdateJobRequest._();
  @$core.override
  UpdateJobRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateJobRequest> createRepeated() =>
      $pb.PbList<UpdateJobRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateJobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateJobRequest>(create);
  static UpdateJobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);

  /// project_no(또는 project_id), unit_no, item_code, job_name, item_no, joint_no, operation_no, material,
  /// outer_diameter_mm, thickness_mm, worker_id, started_at, ended_at
  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateJobResponse extends $pb.GeneratedMessage {
  factory UpdateJobResponse({
    Job? job,
  }) {
    final result = create();
    if (job != null) result.job = job;
    return result;
  }

  UpdateJobResponse._();

  factory UpdateJobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateJobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateJobResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateJobResponse clone() => UpdateJobResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateJobResponse copyWith(void Function(UpdateJobResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateJobResponse))
          as UpdateJobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateJobResponse create() => UpdateJobResponse._();
  @$core.override
  UpdateJobResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateJobResponse> createRepeated() =>
      $pb.PbList<UpdateJobResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateJobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateJobResponse>(create);
  static UpdateJobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);
}

class DeleteJobRequest extends $pb.GeneratedMessage {
  factory DeleteJobRequest({
    $fixnum.Int64? jobId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    return result;
  }

  DeleteJobRequest._();

  factory DeleteJobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteJobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteJobRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteJobRequest clone() => DeleteJobRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteJobRequest copyWith(void Function(DeleteJobRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteJobRequest))
          as DeleteJobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteJobRequest create() => DeleteJobRequest._();
  @$core.override
  DeleteJobRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteJobRequest> createRepeated() =>
      $pb.PbList<DeleteJobRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteJobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteJobRequest>(create);
  static DeleteJobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);
}

class DeleteJobResponse extends $pb.GeneratedMessage {
  factory DeleteJobResponse() => create();

  DeleteJobResponse._();

  factory DeleteJobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteJobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteJobResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteJobResponse clone() => DeleteJobResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteJobResponse copyWith(void Function(DeleteJobResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteJobResponse))
          as DeleteJobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteJobResponse create() => DeleteJobResponse._();
  @$core.override
  DeleteJobResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteJobResponse> createRepeated() =>
      $pb.PbList<DeleteJobResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteJobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteJobResponse>(create);
  static DeleteJobResponse? _defaultInstance;
}

class CreatePassRequest extends $pb.GeneratedMessage {
  factory CreatePassRequest({
    Pass? pass,
  }) {
    final result = create();
    if (pass != null) result.pass = pass;
    return result;
  }

  CreatePassRequest._();

  factory CreatePassRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreatePassRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreatePassRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Pass>(1, _omitFieldNames ? '' : 'pass', subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePassRequest clone() => CreatePassRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePassRequest copyWith(void Function(CreatePassRequest) updates) =>
      super.copyWith((message) => updates(message as CreatePassRequest))
          as CreatePassRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreatePassRequest create() => CreatePassRequest._();
  @$core.override
  CreatePassRequest createEmptyInstance() => create();
  static $pb.PbList<CreatePassRequest> createRepeated() =>
      $pb.PbList<CreatePassRequest>();
  @$core.pragma('dart2js:noInline')
  static CreatePassRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreatePassRequest>(create);
  static CreatePassRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Pass get pass => $_getN(0);
  @$pb.TagNumber(1)
  set pass(Pass value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPass() => $_has(0);
  @$pb.TagNumber(1)
  void clearPass() => $_clearField(1);
  @$pb.TagNumber(1)
  Pass ensurePass() => $_ensure(0);
}

class CreatePassResponse extends $pb.GeneratedMessage {
  factory CreatePassResponse({
    Pass? pass,
  }) {
    final result = create();
    if (pass != null) result.pass = pass;
    return result;
  }

  CreatePassResponse._();

  factory CreatePassResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreatePassResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreatePassResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Pass>(1, _omitFieldNames ? '' : 'pass', subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePassResponse clone() => CreatePassResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreatePassResponse copyWith(void Function(CreatePassResponse) updates) =>
      super.copyWith((message) => updates(message as CreatePassResponse))
          as CreatePassResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreatePassResponse create() => CreatePassResponse._();
  @$core.override
  CreatePassResponse createEmptyInstance() => create();
  static $pb.PbList<CreatePassResponse> createRepeated() =>
      $pb.PbList<CreatePassResponse>();
  @$core.pragma('dart2js:noInline')
  static CreatePassResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreatePassResponse>(create);
  static CreatePassResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Pass get pass => $_getN(0);
  @$pb.TagNumber(1)
  set pass(Pass value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPass() => $_has(0);
  @$pb.TagNumber(1)
  void clearPass() => $_clearField(1);
  @$pb.TagNumber(1)
  Pass ensurePass() => $_ensure(0);
}

class UpdatePassRequest extends $pb.GeneratedMessage {
  factory UpdatePassRequest({
    Pass? pass,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (pass != null) result.pass = pass;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdatePassRequest._();

  factory UpdatePassRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdatePassRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdatePassRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Pass>(1, _omitFieldNames ? '' : 'pass', subBuilder: Pass.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePassRequest clone() => UpdatePassRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePassRequest copyWith(void Function(UpdatePassRequest) updates) =>
      super.copyWith((message) => updates(message as UpdatePassRequest))
          as UpdatePassRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdatePassRequest create() => UpdatePassRequest._();
  @$core.override
  UpdatePassRequest createEmptyInstance() => create();
  static $pb.PbList<UpdatePassRequest> createRepeated() =>
      $pb.PbList<UpdatePassRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdatePassRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdatePassRequest>(create);
  static UpdatePassRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Pass get pass => $_getN(0);
  @$pb.TagNumber(1)
  set pass(Pass value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPass() => $_has(0);
  @$pb.TagNumber(1)
  void clearPass() => $_clearField(1);
  @$pb.TagNumber(1)
  Pass ensurePass() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdatePassResponse extends $pb.GeneratedMessage {
  factory UpdatePassResponse({
    Pass? pass,
  }) {
    final result = create();
    if (pass != null) result.pass = pass;
    return result;
  }

  UpdatePassResponse._();

  factory UpdatePassResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdatePassResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdatePassResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Pass>(1, _omitFieldNames ? '' : 'pass', subBuilder: Pass.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePassResponse clone() => UpdatePassResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdatePassResponse copyWith(void Function(UpdatePassResponse) updates) =>
      super.copyWith((message) => updates(message as UpdatePassResponse))
          as UpdatePassResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdatePassResponse create() => UpdatePassResponse._();
  @$core.override
  UpdatePassResponse createEmptyInstance() => create();
  static $pb.PbList<UpdatePassResponse> createRepeated() =>
      $pb.PbList<UpdatePassResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdatePassResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdatePassResponse>(create);
  static UpdatePassResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Pass get pass => $_getN(0);
  @$pb.TagNumber(1)
  set pass(Pass value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPass() => $_has(0);
  @$pb.TagNumber(1)
  void clearPass() => $_clearField(1);
  @$pb.TagNumber(1)
  Pass ensurePass() => $_ensure(0);
}

class DeletePassRequest extends $pb.GeneratedMessage {
  factory DeletePassRequest({
    $fixnum.Int64? passId,
  }) {
    final result = create();
    if (passId != null) result.passId = passId;
    return result;
  }

  DeletePassRequest._();

  factory DeletePassRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeletePassRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeletePassRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'passId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePassRequest clone() => DeletePassRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePassRequest copyWith(void Function(DeletePassRequest) updates) =>
      super.copyWith((message) => updates(message as DeletePassRequest))
          as DeletePassRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeletePassRequest create() => DeletePassRequest._();
  @$core.override
  DeletePassRequest createEmptyInstance() => create();
  static $pb.PbList<DeletePassRequest> createRepeated() =>
      $pb.PbList<DeletePassRequest>();
  @$core.pragma('dart2js:noInline')
  static DeletePassRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePassRequest>(create);
  static DeletePassRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get passId => $_getI64(0);
  @$pb.TagNumber(1)
  set passId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPassId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassId() => $_clearField(1);
}

class DeletePassResponse extends $pb.GeneratedMessage {
  factory DeletePassResponse() => create();

  DeletePassResponse._();

  factory DeletePassResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeletePassResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeletePassResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePassResponse clone() => DeletePassResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeletePassResponse copyWith(void Function(DeletePassResponse) updates) =>
      super.copyWith((message) => updates(message as DeletePassResponse))
          as DeletePassResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeletePassResponse create() => DeletePassResponse._();
  @$core.override
  DeletePassResponse createEmptyInstance() => create();
  static $pb.PbList<DeletePassResponse> createRepeated() =>
      $pb.PbList<DeletePassResponse>();
  @$core.pragma('dart2js:noInline')
  static DeletePassResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeletePassResponse>(create);
  static DeletePassResponse? _defaultInstance;
}

class ListJobFiltersRequest extends $pb.GeneratedMessage {
  factory ListJobFiltersRequest() => create();

  ListJobFiltersRequest._();

  factory ListJobFiltersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListJobFiltersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListJobFiltersRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobFiltersRequest clone() =>
      ListJobFiltersRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobFiltersRequest copyWith(
          void Function(ListJobFiltersRequest) updates) =>
      super.copyWith((message) => updates(message as ListJobFiltersRequest))
          as ListJobFiltersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListJobFiltersRequest create() => ListJobFiltersRequest._();
  @$core.override
  ListJobFiltersRequest createEmptyInstance() => create();
  static $pb.PbList<ListJobFiltersRequest> createRepeated() =>
      $pb.PbList<ListJobFiltersRequest>();
  @$core.pragma('dart2js:noInline')
  static ListJobFiltersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListJobFiltersRequest>(create);
  static ListJobFiltersRequest? _defaultInstance;
}

/// 드롭다운 값. 고른 값은 ListJobs의 project_no·unit_no·item_code·worker_id·equipment_id에 넣는다.
class ListJobFiltersResponse extends $pb.GeneratedMessage {
  factory ListJobFiltersResponse({
    $core.Iterable<ProjectFilter>? projects,
    $core.Iterable<Worker>? workers,
    $core.Iterable<Equipment>? equipment,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>? workerJobCounts,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>?
        equipmentJobCounts,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>?
        equipmentAssetCounts,
  }) {
    final result = create();
    if (projects != null) result.projects.addAll(projects);
    if (workers != null) result.workers.addAll(workers);
    if (equipment != null) result.equipment.addAll(equipment);
    if (workerJobCounts != null)
      result.workerJobCounts.addEntries(workerJobCounts);
    if (equipmentJobCounts != null)
      result.equipmentJobCounts.addEntries(equipmentJobCounts);
    if (equipmentAssetCounts != null)
      result.equipmentAssetCounts.addEntries(equipmentAssetCounts);
    return result;
  }

  ListJobFiltersResponse._();

  factory ListJobFiltersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListJobFiltersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListJobFiltersResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<ProjectFilter>(
        1, _omitFieldNames ? '' : 'projects', $pb.PbFieldType.PM,
        subBuilder: ProjectFilter.create)
    ..pc<Worker>(2, _omitFieldNames ? '' : 'workers', $pb.PbFieldType.PM,
        subBuilder: Worker.create)
    ..pc<Equipment>(3, _omitFieldNames ? '' : 'equipment', $pb.PbFieldType.PM,
        subBuilder: Equipment.create)
    ..m<$fixnum.Int64, $core.int>(4, _omitFieldNames ? '' : 'workerJobCounts',
        entryClassName: 'ListJobFiltersResponse.WorkerJobCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..m<$fixnum.Int64, $core.int>(
        5, _omitFieldNames ? '' : 'equipmentJobCounts',
        entryClassName: 'ListJobFiltersResponse.EquipmentJobCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..m<$fixnum.Int64, $core.int>(
        6, _omitFieldNames ? '' : 'equipmentAssetCounts',
        entryClassName: 'ListJobFiltersResponse.EquipmentAssetCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobFiltersResponse clone() =>
      ListJobFiltersResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobFiltersResponse copyWith(
          void Function(ListJobFiltersResponse) updates) =>
      super.copyWith((message) => updates(message as ListJobFiltersResponse))
          as ListJobFiltersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListJobFiltersResponse create() => ListJobFiltersResponse._();
  @$core.override
  ListJobFiltersResponse createEmptyInstance() => create();
  static $pb.PbList<ListJobFiltersResponse> createRepeated() =>
      $pb.PbList<ListJobFiltersResponse>();
  @$core.pragma('dart2js:noInline')
  static ListJobFiltersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListJobFiltersResponse>(create);
  static ListJobFiltersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProjectFilter> get projects => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<Worker> get workers => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Equipment> get equipment => $_getList(2);

  /// 개수 — ListJobs(같은 조건)의 total_count와 같다. 0인 것은 빠진다.
  @$pb.TagNumber(4)
  $pb.PbMap<$fixnum.Int64, $core.int> get workerJobCounts => $_getMap(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$fixnum.Int64, $core.int> get equipmentJobCounts => $_getMap(4);

  @$pb.TagNumber(6)
  $pb.PbMap<$fixnum.Int64, $core.int> get equipmentAssetCounts => $_getMap(5);
}

/// 공사 하나와 그 공사에 배정된 호기·품목(tacit.project_item). 작업이 없는 호기·품목도 나온다.
class ProjectFilter extends $pb.GeneratedMessage {
  factory ProjectFilter({
    Project? project,
    $core.Iterable<ProjectUnit>? units,
    $core.int? jobCount,
  }) {
    final result = create();
    if (project != null) result.project = project;
    if (units != null) result.units.addAll(units);
    if (jobCount != null) result.jobCount = jobCount;
    return result;
  }

  ProjectFilter._();

  factory ProjectFilter.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProjectFilter.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectFilter',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Project>(1, _omitFieldNames ? '' : 'project',
        subBuilder: Project.create)
    ..pc<ProjectUnit>(2, _omitFieldNames ? '' : 'units', $pb.PbFieldType.PM,
        subBuilder: ProjectUnit.create)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'jobCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectFilter clone() => ProjectFilter()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectFilter copyWith(void Function(ProjectFilter) updates) =>
      super.copyWith((message) => updates(message as ProjectFilter))
          as ProjectFilter;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProjectFilter create() => ProjectFilter._();
  @$core.override
  ProjectFilter createEmptyInstance() => create();
  static $pb.PbList<ProjectFilter> createRepeated() =>
      $pb.PbList<ProjectFilter>();
  @$core.pragma('dart2js:noInline')
  static ProjectFilter getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProjectFilter>(create);
  static ProjectFilter? _defaultInstance;

  @$pb.TagNumber(1)
  Project get project => $_getN(0);
  @$pb.TagNumber(1)
  set project(Project value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasProject() => $_has(0);
  @$pb.TagNumber(1)
  void clearProject() => $_clearField(1);
  @$pb.TagNumber(1)
  Project ensureProject() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ProjectUnit> get units => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get jobCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set jobCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasJobCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearJobCount() => $_clearField(3);
}

/// 품목은 호기 아래에 묶는다 — 호기마다 품목이 다르다(TP129 1호기엔 LD-D가 없음).
class ProjectUnit extends $pb.GeneratedMessage {
  factory ProjectUnit({
    $core.String? unitNo,
    $core.Iterable<$core.String>? itemCodes,
    $core.Iterable<ProjectItem>? items,
  }) {
    final result = create();
    if (unitNo != null) result.unitNo = unitNo;
    if (itemCodes != null) result.itemCodes.addAll(itemCodes);
    if (items != null) result.items.addAll(items);
    return result;
  }

  ProjectUnit._();

  factory ProjectUnit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProjectUnit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectUnit',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'unitNo')
    ..pPS(2, _omitFieldNames ? '' : 'itemCodes')
    ..pc<ProjectItem>(3, _omitFieldNames ? '' : 'items', $pb.PbFieldType.PM,
        subBuilder: ProjectItem.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectUnit clone() => ProjectUnit()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectUnit copyWith(void Function(ProjectUnit) updates) =>
      super.copyWith((message) => updates(message as ProjectUnit))
          as ProjectUnit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProjectUnit create() => ProjectUnit._();
  @$core.override
  ProjectUnit createEmptyInstance() => create();
  static $pb.PbList<ProjectUnit> createRepeated() => $pb.PbList<ProjectUnit>();
  @$core.pragma('dart2js:noInline')
  static ProjectUnit getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProjectUnit>(create);
  static ProjectUnit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get unitNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set unitNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUnitNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearUnitNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get itemCodes => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<ProjectItem> get items => $_getList(2);
}

/// 배정된 품목 하나와 그 품목 작업의 이음부. 작업이 없거나 이음부 단위 작업이 없는 품목은 joint_nos가 비어 있다.
class ProjectItem extends $pb.GeneratedMessage {
  factory ProjectItem({
    $core.String? itemCode,
    $core.Iterable<$core.String>? jointNos,
    $core.Iterable<ProjectJoint>? joints,
    $core.String? itemName,
    $fixnum.Int64? projectItemId,
  }) {
    final result = create();
    if (itemCode != null) result.itemCode = itemCode;
    if (jointNos != null) result.jointNos.addAll(jointNos);
    if (joints != null) result.joints.addAll(joints);
    if (itemName != null) result.itemName = itemName;
    if (projectItemId != null) result.projectItemId = projectItemId;
    return result;
  }

  ProjectItem._();

  factory ProjectItem.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProjectItem.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectItem',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'itemCode')
    ..pPS(2, _omitFieldNames ? '' : 'jointNos')
    ..pc<ProjectJoint>(3, _omitFieldNames ? '' : 'joints', $pb.PbFieldType.PM,
        subBuilder: ProjectJoint.create)
    ..aOS(4, _omitFieldNames ? '' : 'itemName')
    ..aInt64(5, _omitFieldNames ? '' : 'projectItemId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectItem clone() => ProjectItem()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectItem copyWith(void Function(ProjectItem) updates) =>
      super.copyWith((message) => updates(message as ProjectItem))
          as ProjectItem;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProjectItem create() => ProjectItem._();
  @$core.override
  ProjectItem createEmptyInstance() => create();
  static $pb.PbList<ProjectItem> createRepeated() => $pb.PbList<ProjectItem>();
  @$core.pragma('dart2js:noInline')
  static ProjectItem getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProjectItem>(create);
  static ProjectItem? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get itemCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set itemCode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasItemCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearItemCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get jointNos => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<ProjectJoint> get joints => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get itemName => $_getSZ(3);
  @$pb.TagNumber(4)
  set itemName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasItemName() => $_has(3);
  @$pb.TagNumber(4)
  void clearItemName() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get projectItemId => $_getI64(4);
  @$pb.TagNumber(5)
  set projectItemId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectItemId() => $_has(4);
  @$pb.TagNumber(5)
  void clearProjectItemId() => $_clearField(5);
}

/// 이음부 하나와 그 이음부 작업들에 있는 패스 번호. 패스가 없는 작업(성적서에서 만든 TP129 등)은 pass_nos가 비어 있다.
class ProjectJoint extends $pb.GeneratedMessage {
  factory ProjectJoint({
    $core.String? jointNo,
    $core.Iterable<$core.int>? passNos,
  }) {
    final result = create();
    if (jointNo != null) result.jointNo = jointNo;
    if (passNos != null) result.passNos.addAll(passNos);
    return result;
  }

  ProjectJoint._();

  factory ProjectJoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProjectJoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProjectJoint',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'jointNo')
    ..p<$core.int>(2, _omitFieldNames ? '' : 'passNos', $pb.PbFieldType.K3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectJoint clone() => ProjectJoint()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProjectJoint copyWith(void Function(ProjectJoint) updates) =>
      super.copyWith((message) => updates(message as ProjectJoint))
          as ProjectJoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProjectJoint create() => ProjectJoint._();
  @$core.override
  ProjectJoint createEmptyInstance() => create();
  static $pb.PbList<ProjectJoint> createRepeated() =>
      $pb.PbList<ProjectJoint>();
  @$core.pragma('dart2js:noInline')
  static ProjectJoint getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProjectJoint>(create);
  static ProjectJoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get jointNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set jointNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJointNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearJointNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.int> get passNos => $_getList(1);
}

/// worker_id 오름차순.
class ListWorkersRequest extends $pb.GeneratedMessage {
  factory ListWorkersRequest({
    $core.bool? includeInactive,
    $core.String? query,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = create();
    if (includeInactive != null) result.includeInactive = includeInactive;
    if (query != null) result.query = query;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListWorkersRequest._();

  factory ListWorkersRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListWorkersRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorkersRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeInactive')
    ..aOS(2, _omitFieldNames ? '' : 'query')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkersRequest clone() => ListWorkersRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkersRequest copyWith(void Function(ListWorkersRequest) updates) =>
      super.copyWith((message) => updates(message as ListWorkersRequest))
          as ListWorkersRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListWorkersRequest create() => ListWorkersRequest._();
  @$core.override
  ListWorkersRequest createEmptyInstance() => create();
  static $pb.PbList<ListWorkersRequest> createRepeated() =>
      $pb.PbList<ListWorkersRequest>();
  @$core.pragma('dart2js:noInline')
  static ListWorkersRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorkersRequest>(create);
  static ListWorkersRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeInactive => $_getBF(0);
  @$pb.TagNumber(1)
  set includeInactive($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeInactive() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeInactive() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get query => $_getSZ(1);
  @$pb.TagNumber(2)
  set query($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQuery() => $_has(1);
  @$pb.TagNumber(2)
  void clearQuery() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListWorkersResponse extends $pb.GeneratedMessage {
  factory ListWorkersResponse({
    $core.Iterable<Worker>? workers,
    $core.String? nextPageToken,
    $core.int? totalCount,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>? jobCounts,
  }) {
    final result = create();
    if (workers != null) result.workers.addAll(workers);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    if (jobCounts != null) result.jobCounts.addEntries(jobCounts);
    return result;
  }

  ListWorkersResponse._();

  factory ListWorkersResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListWorkersResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListWorkersResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<Worker>(1, _omitFieldNames ? '' : 'workers', $pb.PbFieldType.PM,
        subBuilder: Worker.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..m<$fixnum.Int64, $core.int>(4, _omitFieldNames ? '' : 'jobCounts',
        entryClassName: 'ListWorkersResponse.JobCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkersResponse clone() => ListWorkersResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListWorkersResponse copyWith(void Function(ListWorkersResponse) updates) =>
      super.copyWith((message) => updates(message as ListWorkersResponse))
          as ListWorkersResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListWorkersResponse create() => ListWorkersResponse._();
  @$core.override
  ListWorkersResponse createEmptyInstance() => create();
  static $pb.PbList<ListWorkersResponse> createRepeated() =>
      $pb.PbList<ListWorkersResponse>();
  @$core.pragma('dart2js:noInline')
  static ListWorkersResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListWorkersResponse>(create);
  static ListWorkersResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Worker> get workers => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbMap<$fixnum.Int64, $core.int> get jobCounts => $_getMap(3);
}

class DataType extends $pb.GeneratedMessage {
  factory DataType({
    $fixnum.Int64? dataTypeId,
    $core.String? dataTypeName,
    DataTypeJudge? judge,
    $core.String? docType,
    $3.AssetKind? matchKind,
    $core.String? matchFileName,
    $core.String? description,
    $core.bool? inactive,
    $0.Author? createdBy,
    $0.Author? updatedBy,
    DataTypePlacement? placement,
  }) {
    final result = create();
    if (dataTypeId != null) result.dataTypeId = dataTypeId;
    if (dataTypeName != null) result.dataTypeName = dataTypeName;
    if (judge != null) result.judge = judge;
    if (docType != null) result.docType = docType;
    if (matchKind != null) result.matchKind = matchKind;
    if (matchFileName != null) result.matchFileName = matchFileName;
    if (description != null) result.description = description;
    if (inactive != null) result.inactive = inactive;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (placement != null) result.placement = placement;
    return result;
  }

  DataType._();

  factory DataType.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DataType.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DataType',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'dataTypeId')
    ..aOS(2, _omitFieldNames ? '' : 'dataTypeName')
    ..e<DataTypeJudge>(3, _omitFieldNames ? '' : 'judge', $pb.PbFieldType.OE,
        defaultOrMaker: DataTypeJudge.DATA_TYPE_JUDGE_UNSPECIFIED,
        valueOf: DataTypeJudge.valueOf,
        enumValues: DataTypeJudge.values)
    ..aOS(4, _omitFieldNames ? '' : 'docType')
    ..e<$3.AssetKind>(5, _omitFieldNames ? '' : 'matchKind', $pb.PbFieldType.OE,
        defaultOrMaker: $3.AssetKind.ASSET_KIND_UNSPECIFIED,
        valueOf: $3.AssetKind.valueOf,
        enumValues: $3.AssetKind.values)
    ..aOS(6, _omitFieldNames ? '' : 'matchFileName')
    ..aOS(7, _omitFieldNames ? '' : 'description')
    ..aOB(8, _omitFieldNames ? '' : 'inactive')
    ..aOM<$0.Author>(9, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $0.Author.create)
    ..aOM<$0.Author>(10, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $0.Author.create)
    ..e<DataTypePlacement>(
        11, _omitFieldNames ? '' : 'placement', $pb.PbFieldType.OE,
        defaultOrMaker: DataTypePlacement.DATA_TYPE_PLACEMENT_UNSPECIFIED,
        valueOf: DataTypePlacement.valueOf,
        enumValues: DataTypePlacement.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataType clone() => DataType()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataType copyWith(void Function(DataType) updates) =>
      super.copyWith((message) => updates(message as DataType)) as DataType;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DataType create() => DataType._();
  @$core.override
  DataType createEmptyInstance() => create();
  static $pb.PbList<DataType> createRepeated() => $pb.PbList<DataType>();
  @$core.pragma('dart2js:noInline')
  static DataType getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DataType>(create);
  static DataType? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get dataTypeId => $_getI64(0);
  @$pb.TagNumber(1)
  set dataTypeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataTypeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataTypeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get dataTypeName => $_getSZ(1);
  @$pb.TagNumber(2)
  set dataTypeName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDataTypeName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDataTypeName() => $_clearField(2);

  @$pb.TagNumber(3)
  DataTypeJudge get judge => $_getN(2);
  @$pb.TagNumber(3)
  set judge(DataTypeJudge value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasJudge() => $_has(2);
  @$pb.TagNumber(3)
  void clearJudge() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get docType => $_getSZ(3);
  @$pb.TagNumber(4)
  set docType($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDocType() => $_has(3);
  @$pb.TagNumber(4)
  void clearDocType() => $_clearField(4);

  /// 맞춤 조건(데이터만 본다, 둘 다 선택 · 준 것은 다 맞아야) — 업로드 때 유형을 안 고르면 조건이 맞는 활성 유형이 하나뿐일 때 붙인다.
  /// 맞는 유형이 없거나 여럿이면 미지정(Asset.data_type_id = 0). 유형을 늘린 뒤 RematchDataTypes로 미지정을 채운다. 장비는 조건이 아니다.
  @$pb.TagNumber(5)
  $3.AssetKind get matchKind => $_getN(4);
  @$pb.TagNumber(5)
  set matchKind($3.AssetKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasMatchKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearMatchKind() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get matchFileName => $_getSZ(5);
  @$pb.TagNumber(6)
  set matchFileName($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMatchFileName() => $_has(5);
  @$pb.TagNumber(6)
  void clearMatchFileName() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get description => $_getSZ(6);
  @$pb.TagNumber(7)
  set description($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDescription() => $_has(6);
  @$pb.TagNumber(7)
  void clearDescription() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get inactive => $_getBF(7);
  @$pb.TagNumber(8)
  set inactive($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInactive() => $_has(7);
  @$pb.TagNumber(8)
  void clearInactive() => $_clearField(8);

  @$pb.TagNumber(9)
  $0.Author get createdBy => $_getN(8);
  @$pb.TagNumber(9)
  set createdBy($0.Author value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedBy() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedBy() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Author ensureCreatedBy() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Author get updatedBy => $_getN(9);
  @$pb.TagNumber(10)
  set updatedBy($0.Author value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedBy() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Author ensureUpdatedBy() => $_ensure(9);

  @$pb.TagNumber(11)
  DataTypePlacement get placement => $_getN(10);
  @$pb.TagNumber(11)
  set placement(DataTypePlacement value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasPlacement() => $_has(10);
  @$pb.TagNumber(11)
  void clearPlacement() => $_clearField(11);
}

class ListDataTypesRequest extends $pb.GeneratedMessage {
  factory ListDataTypesRequest({
    $core.bool? includeInactive,
  }) {
    final result = create();
    if (includeInactive != null) result.includeInactive = includeInactive;
    return result;
  }

  ListDataTypesRequest._();

  factory ListDataTypesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDataTypesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDataTypesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeInactive')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDataTypesRequest clone() =>
      ListDataTypesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDataTypesRequest copyWith(void Function(ListDataTypesRequest) updates) =>
      super.copyWith((message) => updates(message as ListDataTypesRequest))
          as ListDataTypesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDataTypesRequest create() => ListDataTypesRequest._();
  @$core.override
  ListDataTypesRequest createEmptyInstance() => create();
  static $pb.PbList<ListDataTypesRequest> createRepeated() =>
      $pb.PbList<ListDataTypesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListDataTypesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDataTypesRequest>(create);
  static ListDataTypesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeInactive => $_getBF(0);
  @$pb.TagNumber(1)
  set includeInactive($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeInactive() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeInactive() => $_clearField(1);
}

class ListDataTypesResponse extends $pb.GeneratedMessage {
  factory ListDataTypesResponse({
    $core.Iterable<DataType>? dataTypes,
  }) {
    final result = create();
    if (dataTypes != null) result.dataTypes.addAll(dataTypes);
    return result;
  }

  ListDataTypesResponse._();

  factory ListDataTypesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDataTypesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDataTypesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<DataType>(1, _omitFieldNames ? '' : 'dataTypes', $pb.PbFieldType.PM,
        subBuilder: DataType.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDataTypesResponse clone() =>
      ListDataTypesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDataTypesResponse copyWith(
          void Function(ListDataTypesResponse) updates) =>
      super.copyWith((message) => updates(message as ListDataTypesResponse))
          as ListDataTypesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDataTypesResponse create() => ListDataTypesResponse._();
  @$core.override
  ListDataTypesResponse createEmptyInstance() => create();
  static $pb.PbList<ListDataTypesResponse> createRepeated() =>
      $pb.PbList<ListDataTypesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListDataTypesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDataTypesResponse>(create);
  static ListDataTypesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DataType> get dataTypes => $_getList(0);
}

class CreateDataTypeRequest extends $pb.GeneratedMessage {
  factory CreateDataTypeRequest({
    DataType? dataType,
  }) {
    final result = create();
    if (dataType != null) result.dataType = dataType;
    return result;
  }

  CreateDataTypeRequest._();

  factory CreateDataTypeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateDataTypeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDataTypeRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<DataType>(1, _omitFieldNames ? '' : 'dataType',
        subBuilder: DataType.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDataTypeRequest clone() =>
      CreateDataTypeRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDataTypeRequest copyWith(
          void Function(CreateDataTypeRequest) updates) =>
      super.copyWith((message) => updates(message as CreateDataTypeRequest))
          as CreateDataTypeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateDataTypeRequest create() => CreateDataTypeRequest._();
  @$core.override
  CreateDataTypeRequest createEmptyInstance() => create();
  static $pb.PbList<CreateDataTypeRequest> createRepeated() =>
      $pb.PbList<CreateDataTypeRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateDataTypeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDataTypeRequest>(create);
  static CreateDataTypeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  DataType get dataType => $_getN(0);
  @$pb.TagNumber(1)
  set dataType(DataType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDataType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataType() => $_clearField(1);
  @$pb.TagNumber(1)
  DataType ensureDataType() => $_ensure(0);
}

class CreateDataTypeResponse extends $pb.GeneratedMessage {
  factory CreateDataTypeResponse({
    DataType? dataType,
  }) {
    final result = create();
    if (dataType != null) result.dataType = dataType;
    return result;
  }

  CreateDataTypeResponse._();

  factory CreateDataTypeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateDataTypeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDataTypeResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<DataType>(1, _omitFieldNames ? '' : 'dataType',
        subBuilder: DataType.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDataTypeResponse clone() =>
      CreateDataTypeResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDataTypeResponse copyWith(
          void Function(CreateDataTypeResponse) updates) =>
      super.copyWith((message) => updates(message as CreateDataTypeResponse))
          as CreateDataTypeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateDataTypeResponse create() => CreateDataTypeResponse._();
  @$core.override
  CreateDataTypeResponse createEmptyInstance() => create();
  static $pb.PbList<CreateDataTypeResponse> createRepeated() =>
      $pb.PbList<CreateDataTypeResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateDataTypeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDataTypeResponse>(create);
  static CreateDataTypeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  DataType get dataType => $_getN(0);
  @$pb.TagNumber(1)
  set dataType(DataType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDataType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataType() => $_clearField(1);
  @$pb.TagNumber(1)
  DataType ensureDataType() => $_ensure(0);
}

class UpdateDataTypeRequest extends $pb.GeneratedMessage {
  factory UpdateDataTypeRequest({
    DataType? dataType,
    $2.FieldMask? updateMask,
  }) {
    final result = create();
    if (dataType != null) result.dataType = dataType;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateDataTypeRequest._();

  factory UpdateDataTypeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateDataTypeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDataTypeRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<DataType>(1, _omitFieldNames ? '' : 'dataType',
        subBuilder: DataType.create)
    ..aOM<$2.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $2.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDataTypeRequest clone() =>
      UpdateDataTypeRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDataTypeRequest copyWith(
          void Function(UpdateDataTypeRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateDataTypeRequest))
          as UpdateDataTypeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateDataTypeRequest create() => UpdateDataTypeRequest._();
  @$core.override
  UpdateDataTypeRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateDataTypeRequest> createRepeated() =>
      $pb.PbList<UpdateDataTypeRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateDataTypeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDataTypeRequest>(create);
  static UpdateDataTypeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  DataType get dataType => $_getN(0);
  @$pb.TagNumber(1)
  set dataType(DataType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDataType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataType() => $_clearField(1);
  @$pb.TagNumber(1)
  DataType ensureDataType() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($2.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateDataTypeResponse extends $pb.GeneratedMessage {
  factory UpdateDataTypeResponse({
    DataType? dataType,
  }) {
    final result = create();
    if (dataType != null) result.dataType = dataType;
    return result;
  }

  UpdateDataTypeResponse._();

  factory UpdateDataTypeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateDataTypeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDataTypeResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<DataType>(1, _omitFieldNames ? '' : 'dataType',
        subBuilder: DataType.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDataTypeResponse clone() =>
      UpdateDataTypeResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDataTypeResponse copyWith(
          void Function(UpdateDataTypeResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateDataTypeResponse))
          as UpdateDataTypeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateDataTypeResponse create() => UpdateDataTypeResponse._();
  @$core.override
  UpdateDataTypeResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateDataTypeResponse> createRepeated() =>
      $pb.PbList<UpdateDataTypeResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateDataTypeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDataTypeResponse>(create);
  static UpdateDataTypeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  DataType get dataType => $_getN(0);
  @$pb.TagNumber(1)
  set dataType(DataType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDataType() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataType() => $_clearField(1);
  @$pb.TagNumber(1)
  DataType ensureDataType() => $_ensure(0);
}

class RematchDataTypesRequest extends $pb.GeneratedMessage {
  factory RematchDataTypesRequest({
    $core.bool? overwrite,
  }) {
    final result = create();
    if (overwrite != null) result.overwrite = overwrite;
    return result;
  }

  RematchDataTypesRequest._();

  factory RematchDataTypesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RematchDataTypesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RematchDataTypesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'overwrite')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RematchDataTypesRequest clone() =>
      RematchDataTypesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RematchDataTypesRequest copyWith(
          void Function(RematchDataTypesRequest) updates) =>
      super.copyWith((message) => updates(message as RematchDataTypesRequest))
          as RematchDataTypesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RematchDataTypesRequest create() => RematchDataTypesRequest._();
  @$core.override
  RematchDataTypesRequest createEmptyInstance() => create();
  static $pb.PbList<RematchDataTypesRequest> createRepeated() =>
      $pb.PbList<RematchDataTypesRequest>();
  @$core.pragma('dart2js:noInline')
  static RematchDataTypesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RematchDataTypesRequest>(create);
  static RematchDataTypesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get overwrite => $_getBF(0);
  @$pb.TagNumber(1)
  set overwrite($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOverwrite() => $_has(0);
  @$pb.TagNumber(1)
  void clearOverwrite() => $_clearField(1);
}

class RematchDataTypesResponse extends $pb.GeneratedMessage {
  factory RematchDataTypesResponse({
    $core.int? changedCount,
  }) {
    final result = create();
    if (changedCount != null) result.changedCount = changedCount;
    return result;
  }

  RematchDataTypesResponse._();

  factory RematchDataTypesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RematchDataTypesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RematchDataTypesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'changedCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RematchDataTypesResponse clone() =>
      RematchDataTypesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RematchDataTypesResponse copyWith(
          void Function(RematchDataTypesResponse) updates) =>
      super.copyWith((message) => updates(message as RematchDataTypesResponse))
          as RematchDataTypesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RematchDataTypesResponse create() => RematchDataTypesResponse._();
  @$core.override
  RematchDataTypesResponse createEmptyInstance() => create();
  static $pb.PbList<RematchDataTypesResponse> createRepeated() =>
      $pb.PbList<RematchDataTypesResponse>();
  @$core.pragma('dart2js:noInline')
  static RematchDataTypesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RematchDataTypesResponse>(create);
  static RematchDataTypesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get changedCount => $_getIZ(0);
  @$pb.TagNumber(1)
  set changedCount($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasChangedCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearChangedCount() => $_clearField(1);
}

/// equipment_id 오름차순.
class ListEquipmentRequest extends $pb.GeneratedMessage {
  factory ListEquipmentRequest({
    $core.bool? includeInactive,
    $core.String? query,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = create();
    if (includeInactive != null) result.includeInactive = includeInactive;
    if (query != null) result.query = query;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListEquipmentRequest._();

  factory ListEquipmentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListEquipmentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListEquipmentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeInactive')
    ..aOS(2, _omitFieldNames ? '' : 'query')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEquipmentRequest clone() =>
      ListEquipmentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEquipmentRequest copyWith(void Function(ListEquipmentRequest) updates) =>
      super.copyWith((message) => updates(message as ListEquipmentRequest))
          as ListEquipmentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListEquipmentRequest create() => ListEquipmentRequest._();
  @$core.override
  ListEquipmentRequest createEmptyInstance() => create();
  static $pb.PbList<ListEquipmentRequest> createRepeated() =>
      $pb.PbList<ListEquipmentRequest>();
  @$core.pragma('dart2js:noInline')
  static ListEquipmentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEquipmentRequest>(create);
  static ListEquipmentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeInactive => $_getBF(0);
  @$pb.TagNumber(1)
  set includeInactive($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeInactive() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeInactive() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get query => $_getSZ(1);
  @$pb.TagNumber(2)
  set query($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasQuery() => $_has(1);
  @$pb.TagNumber(2)
  void clearQuery() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(2);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(3);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListEquipmentResponse extends $pb.GeneratedMessage {
  factory ListEquipmentResponse({
    $core.Iterable<Equipment>? equipment,
    $core.String? nextPageToken,
    $core.int? totalCount,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>? jobCounts,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $core.int>>? assetCounts,
  }) {
    final result = create();
    if (equipment != null) result.equipment.addAll(equipment);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    if (jobCounts != null) result.jobCounts.addEntries(jobCounts);
    if (assetCounts != null) result.assetCounts.addEntries(assetCounts);
    return result;
  }

  ListEquipmentResponse._();

  factory ListEquipmentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListEquipmentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListEquipmentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<Equipment>(1, _omitFieldNames ? '' : 'equipment', $pb.PbFieldType.PM,
        subBuilder: Equipment.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..m<$fixnum.Int64, $core.int>(4, _omitFieldNames ? '' : 'jobCounts',
        entryClassName: 'ListEquipmentResponse.JobCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..m<$fixnum.Int64, $core.int>(5, _omitFieldNames ? '' : 'assetCounts',
        entryClassName: 'ListEquipmentResponse.AssetCountsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O3,
        packageName: const $pb.PackageName('mediatag.work.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEquipmentResponse clone() =>
      ListEquipmentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListEquipmentResponse copyWith(
          void Function(ListEquipmentResponse) updates) =>
      super.copyWith((message) => updates(message as ListEquipmentResponse))
          as ListEquipmentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListEquipmentResponse create() => ListEquipmentResponse._();
  @$core.override
  ListEquipmentResponse createEmptyInstance() => create();
  static $pb.PbList<ListEquipmentResponse> createRepeated() =>
      $pb.PbList<ListEquipmentResponse>();
  @$core.pragma('dart2js:noInline')
  static ListEquipmentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListEquipmentResponse>(create);
  static ListEquipmentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Equipment> get equipment => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCount() => $_clearField(3);

  /// 이 페이지의 equipment_id → 개수. 0인 것은 빠진다(ListJobFilters.equipment_job_counts · equipment_asset_counts와 같은 값)
  @$pb.TagNumber(4)
  $pb.PbMap<$fixnum.Int64, $core.int> get jobCounts => $_getMap(3);

  @$pb.TagNumber(5)
  $pb.PbMap<$fixnum.Int64, $core.int> get assetCounts => $_getMap(4);
}

/// 필터는 모두 선택이고 AND로 묶인다. 정렬은 started_at 내림차순, 같으면 job_id 내림차순.
class ListJobsRequest extends $pb.GeneratedMessage {
  factory ListJobsRequest({
    $core.String? projectNo,
    $core.String? commonKey,
    $core.String? itemCode,
    $fixnum.Int64? workerId,
    $fixnum.Int64? equipmentId,
    $1.Timestamp? startedFrom,
    $1.Timestamp? startedTo,
    $core.int? pageSize,
    $core.String? pageToken,
    $core.String? unitNo,
    $core.String? jointNo,
    $core.int? passNo,
    $fixnum.Int64? projectId,
    $fixnum.Int64? assetId,
    WorkerType? workerType,
    $fixnum.Int64? projectItemId,
  }) {
    final result = create();
    if (projectNo != null) result.projectNo = projectNo;
    if (commonKey != null) result.commonKey = commonKey;
    if (itemCode != null) result.itemCode = itemCode;
    if (workerId != null) result.workerId = workerId;
    if (equipmentId != null) result.equipmentId = equipmentId;
    if (startedFrom != null) result.startedFrom = startedFrom;
    if (startedTo != null) result.startedTo = startedTo;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (unitNo != null) result.unitNo = unitNo;
    if (jointNo != null) result.jointNo = jointNo;
    if (passNo != null) result.passNo = passNo;
    if (projectId != null) result.projectId = projectId;
    if (assetId != null) result.assetId = assetId;
    if (workerType != null) result.workerType = workerType;
    if (projectItemId != null) result.projectItemId = projectItemId;
    return result;
  }

  ListJobsRequest._();

  factory ListJobsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListJobsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListJobsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'projectNo')
    ..aOS(2, _omitFieldNames ? '' : 'commonKey')
    ..aOS(3, _omitFieldNames ? '' : 'itemCode')
    ..aInt64(4, _omitFieldNames ? '' : 'workerId')
    ..aInt64(6, _omitFieldNames ? '' : 'equipmentId')
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'startedFrom',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'startedTo',
        subBuilder: $1.Timestamp.create)
    ..a<$core.int>(9, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(10, _omitFieldNames ? '' : 'pageToken')
    ..aOS(11, _omitFieldNames ? '' : 'unitNo')
    ..aOS(12, _omitFieldNames ? '' : 'jointNo')
    ..a<$core.int>(13, _omitFieldNames ? '' : 'passNo', $pb.PbFieldType.O3)
    ..aInt64(14, _omitFieldNames ? '' : 'projectId')
    ..aInt64(15, _omitFieldNames ? '' : 'assetId')
    ..e<WorkerType>(16, _omitFieldNames ? '' : 'workerType', $pb.PbFieldType.OE,
        defaultOrMaker: WorkerType.WORKER_TYPE_UNSPECIFIED,
        valueOf: WorkerType.valueOf,
        enumValues: WorkerType.values)
    ..aInt64(17, _omitFieldNames ? '' : 'projectItemId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobsRequest clone() => ListJobsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobsRequest copyWith(void Function(ListJobsRequest) updates) =>
      super.copyWith((message) => updates(message as ListJobsRequest))
          as ListJobsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListJobsRequest create() => ListJobsRequest._();
  @$core.override
  ListJobsRequest createEmptyInstance() => create();
  static $pb.PbList<ListJobsRequest> createRepeated() =>
      $pb.PbList<ListJobsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListJobsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListJobsRequest>(create);
  static ListJobsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectNo() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get commonKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set commonKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommonKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommonKey() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get itemCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set itemCode($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasItemCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearItemCode() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get workerId => $_getI64(3);
  @$pb.TagNumber(4)
  set workerId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorkerId() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorkerId() => $_clearField(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get equipmentId => $_getI64(4);
  @$pb.TagNumber(6)
  set equipmentId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(6)
  $core.bool hasEquipmentId() => $_has(4);
  @$pb.TagNumber(6)
  void clearEquipmentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $1.Timestamp get startedFrom => $_getN(5);
  @$pb.TagNumber(7)
  set startedFrom($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasStartedFrom() => $_has(5);
  @$pb.TagNumber(7)
  void clearStartedFrom() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureStartedFrom() => $_ensure(5);

  @$pb.TagNumber(8)
  $1.Timestamp get startedTo => $_getN(6);
  @$pb.TagNumber(8)
  set startedTo($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStartedTo() => $_has(6);
  @$pb.TagNumber(8)
  void clearStartedTo() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureStartedTo() => $_ensure(6);

  @$pb.TagNumber(9)
  $core.int get pageSize => $_getIZ(7);
  @$pb.TagNumber(9)
  set pageSize($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(9)
  $core.bool hasPageSize() => $_has(7);
  @$pb.TagNumber(9)
  void clearPageSize() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get pageToken => $_getSZ(8);
  @$pb.TagNumber(10)
  set pageToken($core.String value) => $_setString(8, value);
  @$pb.TagNumber(10)
  $core.bool hasPageToken() => $_has(8);
  @$pb.TagNumber(10)
  void clearPageToken() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get unitNo => $_getSZ(9);
  @$pb.TagNumber(11)
  set unitNo($core.String value) => $_setString(9, value);
  @$pb.TagNumber(11)
  $core.bool hasUnitNo() => $_has(9);
  @$pb.TagNumber(11)
  void clearUnitNo() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get jointNo => $_getSZ(10);
  @$pb.TagNumber(12)
  set jointNo($core.String value) => $_setString(10, value);
  @$pb.TagNumber(12)
  $core.bool hasJointNo() => $_has(10);
  @$pb.TagNumber(12)
  void clearJointNo() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get passNo => $_getIZ(11);
  @$pb.TagNumber(13)
  set passNo($core.int value) => $_setSignedInt32(11, value);
  @$pb.TagNumber(13)
  $core.bool hasPassNo() => $_has(11);
  @$pb.TagNumber(13)
  void clearPassNo() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get projectId => $_getI64(12);
  @$pb.TagNumber(14)
  set projectId($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(14)
  $core.bool hasProjectId() => $_has(12);
  @$pb.TagNumber(14)
  void clearProjectId() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get assetId => $_getI64(13);
  @$pb.TagNumber(15)
  set assetId($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(15)
  $core.bool hasAssetId() => $_has(13);
  @$pb.TagNumber(15)
  void clearAssetId() => $_clearField(15);

  @$pb.TagNumber(16)
  WorkerType get workerType => $_getN(14);
  @$pb.TagNumber(16)
  set workerType(WorkerType value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasWorkerType() => $_has(14);
  @$pb.TagNumber(16)
  void clearWorkerType() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get projectItemId => $_getI64(15);
  @$pb.TagNumber(17)
  set projectItemId($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(17)
  $core.bool hasProjectItemId() => $_has(15);
  @$pb.TagNumber(17)
  void clearProjectItemId() => $_clearField(17);
}

class ListJobsResponse extends $pb.GeneratedMessage {
  factory ListJobsResponse({
    $core.Iterable<JobSummary>? jobs,
    $core.String? nextPageToken,
    $core.int? totalCount,
  }) {
    final result = create();
    if (jobs != null) result.jobs.addAll(jobs);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    return result;
  }

  ListJobsResponse._();

  factory ListJobsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListJobsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListJobsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<JobSummary>(1, _omitFieldNames ? '' : 'jobs', $pb.PbFieldType.PM,
        subBuilder: JobSummary.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobsResponse clone() => ListJobsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListJobsResponse copyWith(void Function(ListJobsResponse) updates) =>
      super.copyWith((message) => updates(message as ListJobsResponse))
          as ListJobsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListJobsResponse create() => ListJobsResponse._();
  @$core.override
  ListJobsResponse createEmptyInstance() => create();
  static $pb.PbList<ListJobsResponse> createRepeated() =>
      $pb.PbList<ListJobsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListJobsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListJobsResponse>(create);
  static ListJobsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<JobSummary> get jobs => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get totalCount => $_getIZ(2);
  @$pb.TagNumber(3)
  set totalCount($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTotalCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTotalCount() => $_clearField(3);
}

class GetJobRequest extends $pb.GeneratedMessage {
  factory GetJobRequest({
    $fixnum.Int64? jobId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    return result;
  }

  GetJobRequest._();

  factory GetJobRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetJobRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetJobRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetJobRequest clone() => GetJobRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetJobRequest copyWith(void Function(GetJobRequest) updates) =>
      super.copyWith((message) => updates(message as GetJobRequest))
          as GetJobRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetJobRequest create() => GetJobRequest._();
  @$core.override
  GetJobRequest createEmptyInstance() => create();
  static $pb.PbList<GetJobRequest> createRepeated() =>
      $pb.PbList<GetJobRequest>();
  @$core.pragma('dart2js:noInline')
  static GetJobRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetJobRequest>(create);
  static GetJobRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);
}

class GetJobResponse extends $pb.GeneratedMessage {
  factory GetJobResponse({
    Job? job,
    $core.Iterable<Pass>? passes,
    Worker? worker,
    $core.Iterable<Equipment>? equipment,
  }) {
    final result = create();
    if (job != null) result.job = job;
    if (passes != null) result.passes.addAll(passes);
    if (worker != null) result.worker = worker;
    if (equipment != null) result.equipment.addAll(equipment);
    return result;
  }

  GetJobResponse._();

  factory GetJobResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetJobResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetJobResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<Job>(1, _omitFieldNames ? '' : 'job', subBuilder: Job.create)
    ..pc<Pass>(2, _omitFieldNames ? '' : 'passes', $pb.PbFieldType.PM,
        subBuilder: Pass.create)
    ..aOM<Worker>(3, _omitFieldNames ? '' : 'worker', subBuilder: Worker.create)
    ..pc<Equipment>(4, _omitFieldNames ? '' : 'equipment', $pb.PbFieldType.PM,
        subBuilder: Equipment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetJobResponse clone() => GetJobResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetJobResponse copyWith(void Function(GetJobResponse) updates) =>
      super.copyWith((message) => updates(message as GetJobResponse))
          as GetJobResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetJobResponse create() => GetJobResponse._();
  @$core.override
  GetJobResponse createEmptyInstance() => create();
  static $pb.PbList<GetJobResponse> createRepeated() =>
      $pb.PbList<GetJobResponse>();
  @$core.pragma('dart2js:noInline')
  static GetJobResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetJobResponse>(create);
  static GetJobResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Job get job => $_getN(0);
  @$pb.TagNumber(1)
  set job(Job value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);
  @$pb.TagNumber(1)
  Job ensureJob() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Pass> get passes => $_getList(1);

  @$pb.TagNumber(3)
  Worker get worker => $_getN(2);
  @$pb.TagNumber(3)
  set worker(Worker value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasWorker() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorker() => $_clearField(3);
  @$pb.TagNumber(3)
  Worker ensureWorker() => $_ensure(2);

  @$pb.TagNumber(4)
  $pb.PbList<Equipment> get equipment => $_getList(3);
}

/// 노드의 위치. 클라이언트는 받은 값을 그대로 parent로 돌려보낸다.
/// level 단계의 ID가 비어 있으면 그 단계가 "미지정" 노드다.
///   - 공사 미지정: project_no 없는 Job, 또는 작업에 첨부 안 된 Asset
///   - 품목 미지정: common_key 없는 Job, 또는 작업에 첨부 안 된 Asset
///   - 작업 미지정: 작업에 첨부 안 된 Asset
/// 작업 노드의 자식은 바로 Asset이다. Asset 노드의 pass_id = 첨부된 패스(비어 있으면 작업 공용).
/// worker_id 필터를 주면 작업에 첨부 안 된 Asset(미지정)은 나오지 않는다(작업자는 작업을 거쳐 안다).
class CollectionPath extends $pb.GeneratedMessage {
  factory CollectionPath({
    CollectionView? view,
    CollectionLevel? level,
    $core.String? projectNo,
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.String? commonKey,
  }) {
    final result = create();
    if (view != null) result.view = view;
    if (level != null) result.level = level;
    if (projectNo != null) result.projectNo = projectNo;
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (commonKey != null) result.commonKey = commonKey;
    return result;
  }

  CollectionPath._();

  factory CollectionPath.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CollectionPath.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CollectionPath',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..e<CollectionView>(1, _omitFieldNames ? '' : 'view', $pb.PbFieldType.OE,
        defaultOrMaker: CollectionView.COLLECTION_VIEW_UNSPECIFIED,
        valueOf: CollectionView.valueOf,
        enumValues: CollectionView.values)
    ..e<CollectionLevel>(2, _omitFieldNames ? '' : 'level', $pb.PbFieldType.OE,
        defaultOrMaker: CollectionLevel.COLLECTION_LEVEL_UNSPECIFIED,
        valueOf: CollectionLevel.valueOf,
        enumValues: CollectionLevel.values)
    ..aOS(5, _omitFieldNames ? '' : 'projectNo')
    ..aInt64(6, _omitFieldNames ? '' : 'jobId')
    ..aInt64(7, _omitFieldNames ? '' : 'passId')
    ..aOS(8, _omitFieldNames ? '' : 'commonKey')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionPath clone() => CollectionPath()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionPath copyWith(void Function(CollectionPath) updates) =>
      super.copyWith((message) => updates(message as CollectionPath))
          as CollectionPath;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CollectionPath create() => CollectionPath._();
  @$core.override
  CollectionPath createEmptyInstance() => create();
  static $pb.PbList<CollectionPath> createRepeated() =>
      $pb.PbList<CollectionPath>();
  @$core.pragma('dart2js:noInline')
  static CollectionPath getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CollectionPath>(create);
  static CollectionPath? _defaultInstance;

  @$pb.TagNumber(1)
  CollectionView get view => $_getN(0);
  @$pb.TagNumber(1)
  set view(CollectionView value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasView() => $_has(0);
  @$pb.TagNumber(1)
  void clearView() => $_clearField(1);

  @$pb.TagNumber(2)
  CollectionLevel get level => $_getN(1);
  @$pb.TagNumber(2)
  set level(CollectionLevel value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLevel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLevel() => $_clearField(2);

  @$pb.TagNumber(5)
  $core.String get projectNo => $_getSZ(2);
  @$pb.TagNumber(5)
  set projectNo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectNo() => $_has(2);
  @$pb.TagNumber(5)
  void clearProjectNo() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get jobId => $_getI64(3);
  @$pb.TagNumber(6)
  set jobId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(6)
  $core.bool hasJobId() => $_has(3);
  @$pb.TagNumber(6)
  void clearJobId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get passId => $_getI64(4);
  @$pb.TagNumber(7)
  set passId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(7)
  $core.bool hasPassId() => $_has(4);
  @$pb.TagNumber(7)
  void clearPassId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get commonKey => $_getSZ(5);
  @$pb.TagNumber(8)
  set commonKey($core.String value) => $_setString(5, value);
  @$pb.TagNumber(8)
  $core.bool hasCommonKey() => $_has(5);
  @$pb.TagNumber(8)
  void clearCommonKey() => $_clearField(8);
}

class ListCollectionNodesRequest extends $pb.GeneratedMessage {
  factory ListCollectionNodesRequest({
    CollectionPath? parent,
    TimeBasis? basis,
    SegmentUnit? segmentUnit,
    $fixnum.Int64? workerId,
    $1.Timestamp? from,
    $1.Timestamp? to,
  }) {
    final result = create();
    if (parent != null) result.parent = parent;
    if (basis != null) result.basis = basis;
    if (segmentUnit != null) result.segmentUnit = segmentUnit;
    if (workerId != null) result.workerId = workerId;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  ListCollectionNodesRequest._();

  factory ListCollectionNodesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCollectionNodesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCollectionNodesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<CollectionPath>(1, _omitFieldNames ? '' : 'parent',
        subBuilder: CollectionPath.create)
    ..e<TimeBasis>(4, _omitFieldNames ? '' : 'basis', $pb.PbFieldType.OE,
        defaultOrMaker: TimeBasis.TIME_BASIS_UNSPECIFIED,
        valueOf: TimeBasis.valueOf,
        enumValues: TimeBasis.values)
    ..e<SegmentUnit>(
        5, _omitFieldNames ? '' : 'segmentUnit', $pb.PbFieldType.OE,
        defaultOrMaker: SegmentUnit.SEGMENT_UNIT_UNSPECIFIED,
        valueOf: SegmentUnit.valueOf,
        enumValues: SegmentUnit.values)
    ..aInt64(6, _omitFieldNames ? '' : 'workerId')
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCollectionNodesRequest clone() =>
      ListCollectionNodesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCollectionNodesRequest copyWith(
          void Function(ListCollectionNodesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListCollectionNodesRequest))
          as ListCollectionNodesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCollectionNodesRequest create() => ListCollectionNodesRequest._();
  @$core.override
  ListCollectionNodesRequest createEmptyInstance() => create();
  static $pb.PbList<ListCollectionNodesRequest> createRepeated() =>
      $pb.PbList<ListCollectionNodesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListCollectionNodesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCollectionNodesRequest>(create);
  static ListCollectionNodesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  CollectionPath get parent => $_getN(0);
  @$pb.TagNumber(1)
  set parent(CollectionPath value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasParent() => $_has(0);
  @$pb.TagNumber(1)
  void clearParent() => $_clearField(1);
  @$pb.TagNumber(1)
  CollectionPath ensureParent() => $_ensure(0);

  /// 노드 started_at·ended_at의 기준. 비우면 WORK.
  @$pb.TagNumber(4)
  TimeBasis get basis => $_getN(1);
  @$pb.TagNumber(4)
  set basis(TimeBasis value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBasis() => $_has(1);
  @$pb.TagNumber(4)
  void clearBasis() => $_clearField(4);

  /// segments를 자르는 단위(작업 구간 기준일 때). 비우면 JOB. 트리를 열지 않고 어느 단계에서든 작업/패스 단위 막대를 본다.
  @$pb.TagNumber(5)
  SegmentUnit get segmentUnit => $_getN(2);
  @$pb.TagNumber(5)
  set segmentUnit(SegmentUnit value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSegmentUnit() => $_has(2);
  @$pb.TagNumber(5)
  void clearSegmentUnit() => $_clearField(5);

  /// 그 작업자의 작업만(0이면 전체). 노드 · 막대 · summary 모두에 걸린다. 주면 작업에 첨부 안 된 Asset(미지정)은 빠진다.
  /// basis · segment_unit · worker_id를 바꾸면 열린 노드를 모두 다시 불러야 위아래 막대가 맞는다.
  @$pb.TagNumber(6)
  $fixnum.Int64 get workerId => $_getI64(3);
  @$pb.TagNumber(6)
  set workerId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(6)
  $core.bool hasWorkerId() => $_has(3);
  @$pb.TagNumber(6)
  void clearWorkerId() => $_clearField(6);

  /// 조회 구간(절대 시각, [from, to)). 둘 다 비우면 구간 조건 없음, 하나만 주면 그쪽만 막힌다. 하루 단위는 화면이 KST 자정으로 보낸다.
  /// 주면: 작업은 용접 구간(패스, 없으면 작업 구간, 끝도 없으면 시작 + 기본 용접 시간)이 일부라도 겹치는 것만 나오고, 위 단계는 그런
  /// 작업이 있을 때만 나온다. 작업 미지정 파일 행은 나오지 않는다(ListAssetCounts로 본다). 작업 아래 파일은 그 작업의 파일 전부.
  /// 노드 summary는 GetCollectionSummary(같은 from · to)와 같은 규칙이다.
  @$pb.TagNumber(7)
  $1.Timestamp get from => $_getN(4);
  @$pb.TagNumber(7)
  set from($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFrom() => $_has(4);
  @$pb.TagNumber(7)
  void clearFrom() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureFrom() => $_ensure(4);

  @$pb.TagNumber(8)
  $1.Timestamp get to => $_getN(5);
  @$pb.TagNumber(8)
  set to($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasTo() => $_has(5);
  @$pb.TagNumber(8)
  void clearTo() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureTo() => $_ensure(5);
}

class ListCollectionNodesResponse extends $pb.GeneratedMessage {
  factory ListCollectionNodesResponse({
    $core.Iterable<CollectionNode>? nodes,
  }) {
    final result = create();
    if (nodes != null) result.nodes.addAll(nodes);
    return result;
  }

  ListCollectionNodesResponse._();

  factory ListCollectionNodesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCollectionNodesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCollectionNodesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<CollectionNode>(1, _omitFieldNames ? '' : 'nodes', $pb.PbFieldType.PM,
        subBuilder: CollectionNode.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCollectionNodesResponse clone() =>
      ListCollectionNodesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCollectionNodesResponse copyWith(
          void Function(ListCollectionNodesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListCollectionNodesResponse))
          as ListCollectionNodesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCollectionNodesResponse create() =>
      ListCollectionNodesResponse._();
  @$core.override
  ListCollectionNodesResponse createEmptyInstance() => create();
  static $pb.PbList<ListCollectionNodesResponse> createRepeated() =>
      $pb.PbList<ListCollectionNodesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListCollectionNodesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCollectionNodesResponse>(create);
  static ListCollectionNodesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CollectionNode> get nodes => $_getList(0);
}

class GetCollectionSummaryRequest extends $pb.GeneratedMessage {
  factory GetCollectionSummaryRequest({
    CollectionPath? parent,
    $fixnum.Int64? workerId,
    $1.Timestamp? from,
    $1.Timestamp? to,
  }) {
    final result = create();
    if (parent != null) result.parent = parent;
    if (workerId != null) result.workerId = workerId;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  GetCollectionSummaryRequest._();

  factory GetCollectionSummaryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCollectionSummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCollectionSummaryRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<CollectionPath>(1, _omitFieldNames ? '' : 'parent',
        subBuilder: CollectionPath.create)
    ..aInt64(2, _omitFieldNames ? '' : 'workerId')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCollectionSummaryRequest clone() =>
      GetCollectionSummaryRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCollectionSummaryRequest copyWith(
          void Function(GetCollectionSummaryRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetCollectionSummaryRequest))
          as GetCollectionSummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCollectionSummaryRequest create() =>
      GetCollectionSummaryRequest._();
  @$core.override
  GetCollectionSummaryRequest createEmptyInstance() => create();
  static $pb.PbList<GetCollectionSummaryRequest> createRepeated() =>
      $pb.PbList<GetCollectionSummaryRequest>();
  @$core.pragma('dart2js:noInline')
  static GetCollectionSummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCollectionSummaryRequest>(create);
  static GetCollectionSummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  CollectionPath get parent => $_getN(0);
  @$pb.TagNumber(1)
  set parent(CollectionPath value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasParent() => $_has(0);
  @$pb.TagNumber(1)
  void clearParent() => $_clearField(1);
  @$pb.TagNumber(1)
  CollectionPath ensureParent() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get workerId => $_getI64(1);
  @$pb.TagNumber(2)
  set workerId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWorkerId() => $_has(1);
  @$pb.TagNumber(2)
  void clearWorkerId() => $_clearField(2);

  /// ListCollectionNodes와 같은 조회 구간. 주면 용접 구간이 겹치는 작업만 센다(트리와 같은 집합). 작업량(작업 시간 · 용접 시간 ·
  /// 커버리지)은 이 구간으로 잘라 센다(자정에 걸친 패스는 날짜마다 나뉜다). 수집량(파일 수 · 용량 · 클립 · 메타 임베딩)과 코멘트는
  /// 그 작업들의 것 전부(파일 기록 시각은 보지 않음, 작업 미지정 파일은 빠짐) — 그래서 ListAssetCounts(같은 from · to)의 합과 다를 수 있다.
  @$pb.TagNumber(3)
  $1.Timestamp get from => $_getN(2);
  @$pb.TagNumber(3)
  set from($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFrom() => $_has(2);
  @$pb.TagNumber(3)
  void clearFrom() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureFrom() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Timestamp get to => $_getN(3);
  @$pb.TagNumber(4)
  set to($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTo() => $_has(3);
  @$pb.TagNumber(4)
  void clearTo() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureTo() => $_ensure(3);
}

class GetCollectionSummaryResponse extends $pb.GeneratedMessage {
  factory GetCollectionSummaryResponse({
    CollectionSummary? summary,
    $fixnum.Int64? traceRunningCount,
    $fixnum.Int64? traceFailedCount,
    $core.Iterable<DataTypeCoverage>? dataTypeCoverage,
  }) {
    final result = create();
    if (summary != null) result.summary = summary;
    if (traceRunningCount != null) result.traceRunningCount = traceRunningCount;
    if (traceFailedCount != null) result.traceFailedCount = traceFailedCount;
    if (dataTypeCoverage != null)
      result.dataTypeCoverage.addAll(dataTypeCoverage);
    return result;
  }

  GetCollectionSummaryResponse._();

  factory GetCollectionSummaryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCollectionSummaryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCollectionSummaryResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<CollectionSummary>(1, _omitFieldNames ? '' : 'summary',
        subBuilder: CollectionSummary.create)
    ..aInt64(2, _omitFieldNames ? '' : 'traceRunningCount')
    ..aInt64(3, _omitFieldNames ? '' : 'traceFailedCount')
    ..pc<DataTypeCoverage>(
        5, _omitFieldNames ? '' : 'dataTypeCoverage', $pb.PbFieldType.PM,
        subBuilder: DataTypeCoverage.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCollectionSummaryResponse clone() =>
      GetCollectionSummaryResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCollectionSummaryResponse copyWith(
          void Function(GetCollectionSummaryResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetCollectionSummaryResponse))
          as GetCollectionSummaryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCollectionSummaryResponse create() =>
      GetCollectionSummaryResponse._();
  @$core.override
  GetCollectionSummaryResponse createEmptyInstance() => create();
  static $pb.PbList<GetCollectionSummaryResponse> createRepeated() =>
      $pb.PbList<GetCollectionSummaryResponse>();
  @$core.pragma('dart2js:noInline')
  static GetCollectionSummaryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCollectionSummaryResponse>(create);
  static GetCollectionSummaryResponse? _defaultInstance;

  /// 자식 노드 summary를 더하지 말 것: Asset 하나가 여러 작업에 첨부될 수 있어 더하면 두 번 센다. 이 값은 asset_id · job_id를 중복 없이 센다.
  @$pb.TagNumber(1)
  CollectionSummary get summary => $_getN(0);
  @$pb.TagNumber(1)
  set summary(CollectionSummary value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSummary() => $_has(0);
  @$pb.TagNumber(1)
  void clearSummary() => $_clearField(1);
  @$pb.TagNumber(1)
  CollectionSummary ensureSummary() => $_ensure(0);

  /// 적재 추적(TraceService) 건수 — ListTraces(status, page_size=1)의 total_count와 같은 값. parent · worker_id와 상관없이 늘 전체:
  /// 등록 전에 실패한 업로드는 Asset이 없어 공사 · 작업에 이어지지 않는다. 기간 없이 누적(2026-11-23 결정).
  @$pb.TagNumber(2)
  $fixnum.Int64 get traceRunningCount => $_getI64(1);
  @$pb.TagNumber(2)
  set traceRunningCount($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTraceRunningCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearTraceRunningCount() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get traceFailedCount => $_getI64(2);
  @$pb.TagNumber(3)
  set traceFailedCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTraceFailedCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearTraceFailedCount() => $_clearField(3);

  /// 필수 데이터 유형별 커버리지 — 범위 안 공사들의 필수 유형만, 유형 번호 순. 종합 = covered 합 / expected 합, 손실률 = 1 − 종합.
  /// 트리 노드 summary에는 없다(행을 고르면 그 행을 parent로 이 RPC를 부른다).
  @$pb.TagNumber(5)
  $pb.PbList<DataTypeCoverage> get dataTypeCoverage => $_getList(3);
}

class DataTypeCoverage extends $pb.GeneratedMessage {
  factory DataTypeCoverage({
    $fixnum.Int64? dataTypeId,
    $core.String? dataTypeName,
    DataTypeJudge? judge,
    $fixnum.Int64? coveredSeconds,
    $fixnum.Int64? expectedSeconds,
  }) {
    final result = create();
    if (dataTypeId != null) result.dataTypeId = dataTypeId;
    if (dataTypeName != null) result.dataTypeName = dataTypeName;
    if (judge != null) result.judge = judge;
    if (coveredSeconds != null) result.coveredSeconds = coveredSeconds;
    if (expectedSeconds != null) result.expectedSeconds = expectedSeconds;
    return result;
  }

  DataTypeCoverage._();

  factory DataTypeCoverage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DataTypeCoverage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DataTypeCoverage',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'dataTypeId')
    ..aOS(2, _omitFieldNames ? '' : 'dataTypeName')
    ..e<DataTypeJudge>(3, _omitFieldNames ? '' : 'judge', $pb.PbFieldType.OE,
        defaultOrMaker: DataTypeJudge.DATA_TYPE_JUDGE_UNSPECIFIED,
        valueOf: DataTypeJudge.valueOf,
        enumValues: DataTypeJudge.values)
    ..aInt64(4, _omitFieldNames ? '' : 'coveredSeconds')
    ..aInt64(5, _omitFieldNames ? '' : 'expectedSeconds')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataTypeCoverage clone() => DataTypeCoverage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DataTypeCoverage copyWith(void Function(DataTypeCoverage) updates) =>
      super.copyWith((message) => updates(message as DataTypeCoverage))
          as DataTypeCoverage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DataTypeCoverage create() => DataTypeCoverage._();
  @$core.override
  DataTypeCoverage createEmptyInstance() => create();
  static $pb.PbList<DataTypeCoverage> createRepeated() =>
      $pb.PbList<DataTypeCoverage>();
  @$core.pragma('dart2js:noInline')
  static DataTypeCoverage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DataTypeCoverage>(create);
  static DataTypeCoverage? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get dataTypeId => $_getI64(0);
  @$pb.TagNumber(1)
  set dataTypeId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDataTypeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDataTypeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get dataTypeName => $_getSZ(1);
  @$pb.TagNumber(2)
  set dataTypeName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDataTypeName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDataTypeName() => $_clearField(2);

  @$pb.TagNumber(3)
  DataTypeJudge get judge => $_getN(2);
  @$pb.TagNumber(3)
  set judge(DataTypeJudge value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasJudge() => $_has(2);
  @$pb.TagNumber(3)
  void clearJudge() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get coveredSeconds => $_getI64(3);
  @$pb.TagNumber(4)
  set coveredSeconds($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCoveredSeconds() => $_has(3);
  @$pb.TagNumber(4)
  void clearCoveredSeconds() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get expectedSeconds => $_getI64(4);
  @$pb.TagNumber(5)
  set expectedSeconds($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasExpectedSeconds() => $_has(4);
  @$pb.TagNumber(5)
  void clearExpectedSeconds() => $_clearField(5);
}

class CollectionNode extends $pb.GeneratedMessage {
  factory CollectionNode({
    CollectionPath? path,
    $core.String? label,
    $core.bool? hasChildren,
    CollectionSummary? summary,
    $3.Asset? asset,
    $1.Timestamp? startedAt,
    $1.Timestamp? endedAt,
    $core.Iterable<TimeRange>? segments,
    $core.Iterable<TimeWarning>? warnings,
  }) {
    final result = create();
    if (path != null) result.path = path;
    if (label != null) result.label = label;
    if (hasChildren != null) result.hasChildren = hasChildren;
    if (summary != null) result.summary = summary;
    if (asset != null) result.asset = asset;
    if (startedAt != null) result.startedAt = startedAt;
    if (endedAt != null) result.endedAt = endedAt;
    if (segments != null) result.segments.addAll(segments);
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  CollectionNode._();

  factory CollectionNode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CollectionNode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CollectionNode',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<CollectionPath>(1, _omitFieldNames ? '' : 'path',
        subBuilder: CollectionPath.create)
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOB(3, _omitFieldNames ? '' : 'hasChildren')
    ..aOM<CollectionSummary>(4, _omitFieldNames ? '' : 'summary',
        subBuilder: CollectionSummary.create)
    ..aOM<$3.Asset>(5, _omitFieldNames ? '' : 'asset',
        subBuilder: $3.Asset.create)
    ..aOM<$1.Timestamp>(6, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'endedAt',
        subBuilder: $1.Timestamp.create)
    ..pc<TimeRange>(8, _omitFieldNames ? '' : 'segments', $pb.PbFieldType.PM,
        subBuilder: TimeRange.create)
    ..pc<TimeWarning>(9, _omitFieldNames ? '' : 'warnings', $pb.PbFieldType.PM,
        subBuilder: TimeWarning.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionNode clone() => CollectionNode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionNode copyWith(void Function(CollectionNode) updates) =>
      super.copyWith((message) => updates(message as CollectionNode))
          as CollectionNode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CollectionNode create() => CollectionNode._();
  @$core.override
  CollectionNode createEmptyInstance() => create();
  static $pb.PbList<CollectionNode> createRepeated() =>
      $pb.PbList<CollectionNode>();
  @$core.pragma('dart2js:noInline')
  static CollectionNode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CollectionNode>(create);
  static CollectionNode? _defaultInstance;

  @$pb.TagNumber(1)
  CollectionPath get path => $_getN(0);
  @$pb.TagNumber(1)
  set path(CollectionPath value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);
  @$pb.TagNumber(1)
  CollectionPath ensurePath() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get hasChildren => $_getBF(2);
  @$pb.TagNumber(3)
  set hasChildren($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHasChildren() => $_has(2);
  @$pb.TagNumber(3)
  void clearHasChildren() => $_clearField(3);

  @$pb.TagNumber(4)
  CollectionSummary get summary => $_getN(3);
  @$pb.TagNumber(4)
  set summary(CollectionSummary value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSummary() => $_has(3);
  @$pb.TagNumber(4)
  void clearSummary() => $_clearField(4);
  @$pb.TagNumber(4)
  CollectionSummary ensureSummary() => $_ensure(3);

  @$pb.TagNumber(5)
  $3.Asset get asset => $_getN(4);
  @$pb.TagNumber(5)
  set asset($3.Asset value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAsset() => $_has(4);
  @$pb.TagNumber(5)
  void clearAsset() => $_clearField(5);
  @$pb.TagNumber(5)
  $3.Asset ensureAsset() => $_ensure(4);

  @$pb.TagNumber(6)
  $1.Timestamp get startedAt => $_getN(5);
  @$pb.TagNumber(6)
  set startedAt($1.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStartedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.Timestamp ensureStartedAt() => $_ensure(5);

  @$pb.TagNumber(7)
  $1.Timestamp get endedAt => $_getN(6);
  @$pb.TagNumber(7)
  set endedAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasEndedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearEndedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureEndedAt() => $_ensure(6);

  /// 막대로 그릴 구간(시작 순) — started_at~ended_at은 전체 범위라 사이의 빈 날이 안 보인다.
  /// 작업 구간 기준: 그 아래 작업마다 용접 구간 하나(segment_unit JOB, job_id) 또는 패스마다 하나(PASS, job_id · pass_id — 패스 시각이
  /// 비면 signals 구간, 패스가 없는 작업은 pass_id 0으로 작업 구간). 합치지 않는다 — 동시 작업은 겹친다. 조회 구간으로 자르지 않는다.
  /// 끝 시각이 없는 작업은 시작 + 기본 용접 시간이고 estimated. 파일 노드는 속한 패스(없으면 작업)의 구간.
  /// 수집 구간 기준: 그 아래 파일들의 기록 구간(겹치거나 맞닿으면 합침, 번호 없음), 파일은 자기 구간. 알 수 없으면 비어 있음
  @$pb.TagNumber(8)
  $pb.PbList<TimeRange> get segments => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<TimeWarning> get warnings => $_getList(8);
}

/// 시각 경고(설계 §2.1). 작업 · 패스 구간은 시작 ~ 종료, 종료가 없으면 시작 + 기본 용접 시간. 시간 자료는 영상 · 시계열 · 포즈 · 포인트클라우드에서
/// 기록 시각과 길이가 있는 것(코멘트 녹음 · 녹화는 뺌).
class TimeWarning extends $pb.GeneratedMessage {
  factory TimeWarning({
    TimeWarningCode? code,
    $fixnum.Int64? passId,
    $fixnum.Int64? assetId,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (passId != null) result.passId = passId;
    if (assetId != null) result.assetId = assetId;
    return result;
  }

  TimeWarning._();

  factory TimeWarning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TimeWarning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeWarning',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..e<TimeWarningCode>(1, _omitFieldNames ? '' : 'code', $pb.PbFieldType.OE,
        defaultOrMaker: TimeWarningCode.TIME_WARNING_CODE_UNSPECIFIED,
        valueOf: TimeWarningCode.valueOf,
        enumValues: TimeWarningCode.values)
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..aInt64(3, _omitFieldNames ? '' : 'assetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeWarning clone() => TimeWarning()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeWarning copyWith(void Function(TimeWarning) updates) =>
      super.copyWith((message) => updates(message as TimeWarning))
          as TimeWarning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimeWarning create() => TimeWarning._();
  @$core.override
  TimeWarning createEmptyInstance() => create();
  static $pb.PbList<TimeWarning> createRepeated() => $pb.PbList<TimeWarning>();
  @$core.pragma('dart2js:noInline')
  static TimeWarning getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TimeWarning>(create);
  static TimeWarning? _defaultInstance;

  @$pb.TagNumber(1)
  TimeWarningCode get code => $_getN(0);
  @$pb.TagNumber(1)
  set code(TimeWarningCode value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get passId => $_getI64(1);
  @$pb.TagNumber(2)
  set passId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get assetId => $_getI64(2);
  @$pb.TagNumber(3)
  set assetId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAssetId() => $_has(2);
  @$pb.TagNumber(3)
  void clearAssetId() => $_clearField(3);
}

/// asset_id를 먼저 중복 제거한 뒤 집계한다(Asset 하나가 여러 작업에 첨부될 수 있음).
class TimeRange extends $pb.GeneratedMessage {
  factory TimeRange({
    $1.Timestamp? startedAt,
    $1.Timestamp? endedAt,
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.bool? estimated,
  }) {
    final result = create();
    if (startedAt != null) result.startedAt = startedAt;
    if (endedAt != null) result.endedAt = endedAt;
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (estimated != null) result.estimated = estimated;
    return result;
  }

  TimeRange._();

  factory TimeRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TimeRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimeRange',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<$1.Timestamp>(1, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(2, _omitFieldNames ? '' : 'endedAt',
        subBuilder: $1.Timestamp.create)
    ..aInt64(3, _omitFieldNames ? '' : 'jobId')
    ..aInt64(4, _omitFieldNames ? '' : 'passId')
    ..aOB(5, _omitFieldNames ? '' : 'estimated')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeRange clone() => TimeRange()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimeRange copyWith(void Function(TimeRange) updates) =>
      super.copyWith((message) => updates(message as TimeRange)) as TimeRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimeRange create() => TimeRange._();
  @$core.override
  TimeRange createEmptyInstance() => create();
  static $pb.PbList<TimeRange> createRepeated() => $pb.PbList<TimeRange>();
  @$core.pragma('dart2js:noInline')
  static TimeRange getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimeRange>(create);
  static TimeRange? _defaultInstance;

  @$pb.TagNumber(1)
  $1.Timestamp get startedAt => $_getN(0);
  @$pb.TagNumber(1)
  set startedAt($1.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStartedAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartedAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.Timestamp ensureStartedAt() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.Timestamp get endedAt => $_getN(1);
  @$pb.TagNumber(2)
  set endedAt($1.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEndedAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndedAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.Timestamp ensureEndedAt() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get jobId => $_getI64(2);
  @$pb.TagNumber(3)
  set jobId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasJobId() => $_has(2);
  @$pb.TagNumber(3)
  void clearJobId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get passId => $_getI64(3);
  @$pb.TagNumber(4)
  set passId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPassId() => $_has(3);
  @$pb.TagNumber(4)
  void clearPassId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get estimated => $_getBF(4);
  @$pb.TagNumber(5)
  set estimated($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEstimated() => $_has(4);
  @$pb.TagNumber(5)
  void clearEstimated() => $_clearField(5);
}

class CollectionSummary extends $pb.GeneratedMessage {
  factory CollectionSummary({
    $fixnum.Int64? assetCount,
    $fixnum.Int64? totalSizeBytes,
    $1.Timestamp? firstRecordedAt,
    $1.Timestamp? lastRecordedAt,
    $1.Timestamp? lastCollectedAt,
    $fixnum.Int64? jobCount,
    $fixnum.Int64? workDurationSeconds,
    $fixnum.Int64? jobWithoutAssetCount,
    $fixnum.Int64? clipCount,
    $fixnum.Int64? embeddedClipCount,
    $fixnum.Int64? timeUnverifiedAssetCount,
    $fixnum.Int64? weldDurationSeconds,
    $fixnum.Int64? attachedAssetCount,
    $fixnum.Int64? embeddedAttachedAssetCount,
    $fixnum.Int64? commentCount,
    $fixnum.Int64? embeddedCommentCount,
  }) {
    final result = create();
    if (assetCount != null) result.assetCount = assetCount;
    if (totalSizeBytes != null) result.totalSizeBytes = totalSizeBytes;
    if (firstRecordedAt != null) result.firstRecordedAt = firstRecordedAt;
    if (lastRecordedAt != null) result.lastRecordedAt = lastRecordedAt;
    if (lastCollectedAt != null) result.lastCollectedAt = lastCollectedAt;
    if (jobCount != null) result.jobCount = jobCount;
    if (workDurationSeconds != null)
      result.workDurationSeconds = workDurationSeconds;
    if (jobWithoutAssetCount != null)
      result.jobWithoutAssetCount = jobWithoutAssetCount;
    if (clipCount != null) result.clipCount = clipCount;
    if (embeddedClipCount != null) result.embeddedClipCount = embeddedClipCount;
    if (timeUnverifiedAssetCount != null)
      result.timeUnverifiedAssetCount = timeUnverifiedAssetCount;
    if (weldDurationSeconds != null)
      result.weldDurationSeconds = weldDurationSeconds;
    if (attachedAssetCount != null)
      result.attachedAssetCount = attachedAssetCount;
    if (embeddedAttachedAssetCount != null)
      result.embeddedAttachedAssetCount = embeddedAttachedAssetCount;
    if (commentCount != null) result.commentCount = commentCount;
    if (embeddedCommentCount != null)
      result.embeddedCommentCount = embeddedCommentCount;
    return result;
  }

  CollectionSummary._();

  factory CollectionSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CollectionSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CollectionSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetCount')
    ..aInt64(2, _omitFieldNames ? '' : 'totalSizeBytes')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'firstRecordedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'lastRecordedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'lastCollectedAt',
        subBuilder: $1.Timestamp.create)
    ..aInt64(6, _omitFieldNames ? '' : 'jobCount')
    ..aInt64(7, _omitFieldNames ? '' : 'workDurationSeconds')
    ..aInt64(8, _omitFieldNames ? '' : 'jobWithoutAssetCount')
    ..aInt64(9, _omitFieldNames ? '' : 'clipCount')
    ..aInt64(10, _omitFieldNames ? '' : 'embeddedClipCount')
    ..aInt64(11, _omitFieldNames ? '' : 'timeUnverifiedAssetCount')
    ..aInt64(13, _omitFieldNames ? '' : 'weldDurationSeconds')
    ..aInt64(14, _omitFieldNames ? '' : 'attachedAssetCount')
    ..aInt64(15, _omitFieldNames ? '' : 'embeddedAttachedAssetCount')
    ..aInt64(16, _omitFieldNames ? '' : 'commentCount')
    ..aInt64(17, _omitFieldNames ? '' : 'embeddedCommentCount')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionSummary clone() => CollectionSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CollectionSummary copyWith(void Function(CollectionSummary) updates) =>
      super.copyWith((message) => updates(message as CollectionSummary))
          as CollectionSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CollectionSummary create() => CollectionSummary._();
  @$core.override
  CollectionSummary createEmptyInstance() => create();
  static $pb.PbList<CollectionSummary> createRepeated() =>
      $pb.PbList<CollectionSummary>();
  @$core.pragma('dart2js:noInline')
  static CollectionSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CollectionSummary>(create);
  static CollectionSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetCount => $_getI64(0);
  @$pb.TagNumber(1)
  set assetCount($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetCount() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetCount() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get totalSizeBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set totalSizeBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTotalSizeBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotalSizeBytes() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get firstRecordedAt => $_getN(2);
  @$pb.TagNumber(3)
  set firstRecordedAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFirstRecordedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstRecordedAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureFirstRecordedAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $1.Timestamp get lastRecordedAt => $_getN(3);
  @$pb.TagNumber(4)
  set lastRecordedAt($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLastRecordedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastRecordedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureLastRecordedAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $1.Timestamp get lastCollectedAt => $_getN(4);
  @$pb.TagNumber(5)
  set lastCollectedAt($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasLastCollectedAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastCollectedAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureLastCollectedAt() => $_ensure(4);

  @$pb.TagNumber(6)
  $fixnum.Int64 get jobCount => $_getI64(5);
  @$pb.TagNumber(6)
  set jobCount($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasJobCount() => $_has(5);
  @$pb.TagNumber(6)
  void clearJobCount() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get workDurationSeconds => $_getI64(6);
  @$pb.TagNumber(7)
  set workDurationSeconds($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWorkDurationSeconds() => $_has(6);
  @$pb.TagNumber(7)
  void clearWorkDurationSeconds() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get jobWithoutAssetCount => $_getI64(7);
  @$pb.TagNumber(8)
  set jobWithoutAssetCount($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasJobWithoutAssetCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearJobWithoutAssetCount() => $_clearField(8);

  /// 임베딩 진행: 아래 작업의 클립 중 원본이 장비 기록인 시간 자료(영상 · 음성 · 센서 · 포즈 · 깊이, 50ms 초과)와
  /// 그중 지금 내용까지 임베딩된 것(embedded_at >= updated_at — 임베딩 뒤 고친 클립은 빠짐)
  @$pb.TagNumber(9)
  $fixnum.Int64 get clipCount => $_getI64(8);
  @$pb.TagNumber(9)
  set clipCount($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasClipCount() => $_has(8);
  @$pb.TagNumber(9)
  void clearClipCount() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get embeddedClipCount => $_getI64(9);
  @$pb.TagNumber(10)
  set embeddedClipCount($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasEmbeddedClipCount() => $_has(9);
  @$pb.TagNumber(10)
  void clearEmbeddedClipCount() => $_clearField(10);

  /// 기록 시각이 기기 시계 · 파일 메타 · 파일 수정 시각 · 받은 시각에서 온 Asset(properties.upload.time_source가
  /// creation_time · exif · pdf_created · file_modified · collected) — 타임라인 위치를 사람이 확인할 것
  @$pb.TagNumber(11)
  $fixnum.Int64 get timeUnverifiedAssetCount => $_getI64(10);
  @$pb.TagNumber(11)
  set timeUnverifiedAssetCount($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTimeUnverifiedAssetCount() => $_has(10);
  @$pb.TagNumber(11)
  void clearTimeUnverifiedAssetCount() => $_clearField(11);

  /// 용접시간: 패스 구간 합 — 패스 시각이 비면 그 패스에 붙은 signals_30fps.csv 구간 [처음 시작, 마지막 끝]으로 추정하고,
  /// 같은 패스의 이웃한 signals 사이(중단)는 뺀다. 패스가 없는 작업은 작업 구간, 끝 시각도 없으면 시작 + 기본 용접 시간(추정 —
  /// 그 작업 막대의 TimeRange.estimated). DB의 시각은 바꾸지 않는다. 작업시간(7)은 작업이 열려 있던 시간
  @$pb.TagNumber(13)
  $fixnum.Int64 get weldDurationSeconds => $_getI64(11);
  @$pb.TagNumber(13)
  set weldDurationSeconds($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(13)
  $core.bool hasWeldDurationSeconds() => $_has(11);
  @$pb.TagNumber(13)
  void clearWeldDurationSeconds() => $_clearField(13);

  /// 메타 임베딩: AI 서버는 작업 × 파일 쌍마다 메타 문서(파일명 · 종류 · 설비 · 작업 정보)를 만든다. 아래 작업에 붙은 쌍 수와
  /// 그중 지금 내용까지 임베딩된 것(파일 · 첨부를 고친 뒤는 빠짐). 파일 하나가 두 작업에 붙으면 2 — asset_count(1)와 다르다
  @$pb.TagNumber(14)
  $fixnum.Int64 get attachedAssetCount => $_getI64(12);
  @$pb.TagNumber(14)
  set attachedAssetCount($fixnum.Int64 value) => $_setInt64(12, value);
  @$pb.TagNumber(14)
  $core.bool hasAttachedAssetCount() => $_has(12);
  @$pb.TagNumber(14)
  void clearAttachedAssetCount() => $_clearField(14);

  @$pb.TagNumber(15)
  $fixnum.Int64 get embeddedAttachedAssetCount => $_getI64(13);
  @$pb.TagNumber(15)
  set embeddedAttachedAssetCount($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(15)
  $core.bool hasEmbeddedAttachedAssetCount() => $_has(13);
  @$pb.TagNumber(15)
  void clearEmbeddedAttachedAssetCount() => $_clearField(15);

  /// 코멘트 임베딩: 아래 작업에 달린 코멘트 수와 그중 지금 내용(본문 + STT 자막)까지 임베딩된 것. STT 자막이 나중에 생기면
  /// 다시 임베딩될 때까지 빠진다. 작업 없이 남긴 코멘트는 어느 범위에도 들지 않는다
  @$pb.TagNumber(16)
  $fixnum.Int64 get commentCount => $_getI64(14);
  @$pb.TagNumber(16)
  set commentCount($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(16)
  $core.bool hasCommentCount() => $_has(14);
  @$pb.TagNumber(16)
  void clearCommentCount() => $_clearField(16);

  @$pb.TagNumber(17)
  $fixnum.Int64 get embeddedCommentCount => $_getI64(15);
  @$pb.TagNumber(17)
  set embeddedCommentCount($fixnum.Int64 value) => $_setInt64(15, value);
  @$pb.TagNumber(17)
  $core.bool hasEmbeddedCommentCount() => $_has(15);
  @$pb.TagNumber(17)
  void clearEmbeddedCommentCount() => $_clearField(17);
}

class GetPassWaveformRequest extends $pb.GeneratedMessage {
  factory GetPassWaveformRequest({
    $fixnum.Int64? passId,
    $core.Iterable<$core.String>? channels,
    $core.int? maxPoints,
    $fixnum.Int64? comparisonPassId,
    WaveformNormalize? normalize,
  }) {
    final result = create();
    if (passId != null) result.passId = passId;
    if (channels != null) result.channels.addAll(channels);
    if (maxPoints != null) result.maxPoints = maxPoints;
    if (comparisonPassId != null) result.comparisonPassId = comparisonPassId;
    if (normalize != null) result.normalize = normalize;
    return result;
  }

  GetPassWaveformRequest._();

  factory GetPassWaveformRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPassWaveformRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPassWaveformRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'passId')
    ..pPS(2, _omitFieldNames ? '' : 'channels')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'maxPoints', $pb.PbFieldType.O3)
    ..aInt64(4, _omitFieldNames ? '' : 'comparisonPassId')
    ..e<WaveformNormalize>(
        5, _omitFieldNames ? '' : 'normalize', $pb.PbFieldType.OE,
        defaultOrMaker: WaveformNormalize.WAVEFORM_NORMALIZE_UNSPECIFIED,
        valueOf: WaveformNormalize.valueOf,
        enumValues: WaveformNormalize.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPassWaveformRequest clone() =>
      GetPassWaveformRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPassWaveformRequest copyWith(
          void Function(GetPassWaveformRequest) updates) =>
      super.copyWith((message) => updates(message as GetPassWaveformRequest))
          as GetPassWaveformRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPassWaveformRequest create() => GetPassWaveformRequest._();
  @$core.override
  GetPassWaveformRequest createEmptyInstance() => create();
  static $pb.PbList<GetPassWaveformRequest> createRepeated() =>
      $pb.PbList<GetPassWaveformRequest>();
  @$core.pragma('dart2js:noInline')
  static GetPassWaveformRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPassWaveformRequest>(create);
  static GetPassWaveformRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get passId => $_getI64(0);
  @$pb.TagNumber(1)
  set passId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPassId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPassId() => $_clearField(1);

  /// 비우면 전체 채널(DTW면 용접 4채널). "imu"를 적으면 앞·뒤 IMU 열두 채널(imu_front_acc_x~imu_back_gyro_z), 축 이름만(gyro_x) 적으면 그 축의 앞·뒤 둘을 뜻한다.
  /// 이름이 통일되는 채널은 표준 이름(current_A 등)·파일 원본 이름(전류_A 등)·예전 통일 이름(current_a 등) 어느 쪽으로 적어도 된다.
  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get channels => $_getList(1);

  @$pb.TagNumber(3)
  $core.int get maxPoints => $_getIZ(2);
  @$pb.TagNumber(3)
  set maxPoints($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMaxPoints() => $_has(2);
  @$pb.TagNumber(3)
  void clearMaxPoints() => $_clearField(3);

  /// 비교할 패스. 화면이 비교 작업(지금은 명장 작업을 직접 고름 — ListJobs worker_type = MASTER, 추천 알고리즘이 생기면
  /// 그 결과)의 패스 목록(GetJob의 passes)에서 고른다. ListJobs의 pass_no로 찾은 작업도 GetJob으로 패스의 pass_id를 받는다. 패스 수가 작업마다 다르니 처음↔처음, 끝↔끝, 가운데는 같은
  /// pass_no로 짝짓는 것을 권한다.
  @$pb.TagNumber(4)
  $fixnum.Int64 get comparisonPassId => $_getI64(3);
  @$pb.TagNumber(4)
  set comparisonPassId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasComparisonPassId() => $_has(3);
  @$pb.TagNumber(4)
  void clearComparisonPassId() => $_clearField(4);

  @$pb.TagNumber(5)
  WaveformNormalize get normalize => $_getN(4);
  @$pb.TagNumber(5)
  set normalize(WaveformNormalize value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasNormalize() => $_has(4);
  @$pb.TagNumber(5)
  void clearNormalize() => $_clearField(5);
}

class GetPassWaveformResponse extends $pb.GeneratedMessage {
  factory GetPassWaveformResponse({
    PassWaveform? target,
    PassWaveform? comparison,
    $core.Iterable<WaveformChannelCompare>? compareSummary,
  }) {
    final result = create();
    if (target != null) result.target = target;
    if (comparison != null) result.comparison = comparison;
    if (compareSummary != null) result.compareSummary.addAll(compareSummary);
    return result;
  }

  GetPassWaveformResponse._();

  factory GetPassWaveformResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPassWaveformResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPassWaveformResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOM<PassWaveform>(1, _omitFieldNames ? '' : 'target',
        subBuilder: PassWaveform.create)
    ..aOM<PassWaveform>(2, _omitFieldNames ? '' : 'comparison',
        subBuilder: PassWaveform.create)
    ..pc<WaveformChannelCompare>(
        3, _omitFieldNames ? '' : 'compareSummary', $pb.PbFieldType.PM,
        subBuilder: WaveformChannelCompare.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPassWaveformResponse clone() =>
      GetPassWaveformResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPassWaveformResponse copyWith(
          void Function(GetPassWaveformResponse) updates) =>
      super.copyWith((message) => updates(message as GetPassWaveformResponse))
          as GetPassWaveformResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPassWaveformResponse create() => GetPassWaveformResponse._();
  @$core.override
  GetPassWaveformResponse createEmptyInstance() => create();
  static $pb.PbList<GetPassWaveformResponse> createRepeated() =>
      $pb.PbList<GetPassWaveformResponse>();
  @$core.pragma('dart2js:noInline')
  static GetPassWaveformResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPassWaveformResponse>(create);
  static GetPassWaveformResponse? _defaultInstance;

  @$pb.TagNumber(1)
  PassWaveform get target => $_getN(0);
  @$pb.TagNumber(1)
  set target(PassWaveform value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTarget() => $_has(0);
  @$pb.TagNumber(1)
  void clearTarget() => $_clearField(1);
  @$pb.TagNumber(1)
  PassWaveform ensureTarget() => $_ensure(0);

  @$pb.TagNumber(2)
  PassWaveform get comparison => $_getN(1);
  @$pb.TagNumber(2)
  set comparison(PassWaveform value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasComparison() => $_has(1);
  @$pb.TagNumber(2)
  void clearComparison() => $_clearField(2);
  @$pb.TagNumber(2)
  PassWaveform ensureComparison() => $_ensure(1);

  /// 채널별 비교 요약 — normalize = DTW이고 비교 패스가 있을 때만(DTW로 맞춘 채널마다 하나, 순서는 comparison 채널 순서).
  @$pb.TagNumber(3)
  $pb.PbList<WaveformChannelCompare> get compareSummary => $_getList(2);
}

class WaveformChannelCompare extends $pb.GeneratedMessage {
  factory WaveformChannelCompare({
    $core.String? name,
    $core.String? unit,
    $core.double? meanDiff,
    $core.double? similarity,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (unit != null) result.unit = unit;
    if (meanDiff != null) result.meanDiff = meanDiff;
    if (similarity != null) result.similarity = similarity;
    return result;
  }

  WaveformChannelCompare._();

  factory WaveformChannelCompare.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WaveformChannelCompare.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WaveformChannelCompare',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'unit')
    ..a<$core.double>(3, _omitFieldNames ? '' : 'meanDiff', $pb.PbFieldType.OD)
    ..a<$core.double>(
        4, _omitFieldNames ? '' : 'similarity', $pb.PbFieldType.OD)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformChannelCompare clone() =>
      WaveformChannelCompare()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformChannelCompare copyWith(
          void Function(WaveformChannelCompare) updates) =>
      super.copyWith((message) => updates(message as WaveformChannelCompare))
          as WaveformChannelCompare;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WaveformChannelCompare create() => WaveformChannelCompare._();
  @$core.override
  WaveformChannelCompare createEmptyInstance() => create();
  static $pb.PbList<WaveformChannelCompare> createRepeated() =>
      $pb.PbList<WaveformChannelCompare>();
  @$core.pragma('dart2js:noInline')
  static WaveformChannelCompare getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WaveformChannelCompare>(create);
  static WaveformChannelCompare? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get unit => $_getSZ(1);
  @$pb.TagNumber(2)
  set unit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnit() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnit() => $_clearField(2);

  /// mean(비교) − mean(대상), 실단위. 대상과 DTW로 맞춘 비교의 이 채널 전체 유효 샘플(NaN 제외, 화면용 줄이기 전)로 낸다.
  /// 한쪽이라도 유효 샘플이 없으면 NaN
  @$pb.TagNumber(3)
  $core.double get meanDiff => $_getN(2);
  @$pb.TagNumber(3)
  set meanDiff($core.double value) => $_setDouble(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMeanDiff() => $_has(2);
  @$pb.TagNumber(3)
  void clearMeanDiff() => $_clearField(3);

  /// 0~1, 높을수록 닮음. DTW 서버가 준 값(1/(1+dtw_distance)). 구 DTW 서버(점수를 안 줌)면 비어 있다 → 화면은 "-"
  @$pb.TagNumber(4)
  $core.double get similarity => $_getN(3);
  @$pb.TagNumber(4)
  set similarity($core.double value) => $_setDouble(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSimilarity() => $_has(3);
  @$pb.TagNumber(4)
  void clearSimilarity() => $_clearField(4);
}

class PassWaveform extends $pb.GeneratedMessage {
  factory PassWaveform({
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.int? passNo,
    $core.String? workerName,
    $core.Iterable<WaveformSeries>? series,
    WorkerType? workerType,
    $core.Iterable<TimeWarning>? warnings,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (passNo != null) result.passNo = passNo;
    if (workerName != null) result.workerName = workerName;
    if (series != null) result.series.addAll(series);
    if (workerType != null) result.workerType = workerType;
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  PassWaveform._();

  factory PassWaveform.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PassWaveform.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PassWaveform',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'passNo', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'workerName')
    ..pc<WaveformSeries>(6, _omitFieldNames ? '' : 'series', $pb.PbFieldType.PM,
        subBuilder: WaveformSeries.create)
    ..e<WorkerType>(7, _omitFieldNames ? '' : 'workerType', $pb.PbFieldType.OE,
        defaultOrMaker: WorkerType.WORKER_TYPE_UNSPECIFIED,
        valueOf: WorkerType.valueOf,
        enumValues: WorkerType.values)
    ..pc<TimeWarning>(8, _omitFieldNames ? '' : 'warnings', $pb.PbFieldType.PM,
        subBuilder: TimeWarning.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PassWaveform clone() => PassWaveform()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PassWaveform copyWith(void Function(PassWaveform) updates) =>
      super.copyWith((message) => updates(message as PassWaveform))
          as PassWaveform;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PassWaveform create() => PassWaveform._();
  @$core.override
  PassWaveform createEmptyInstance() => create();
  static $pb.PbList<PassWaveform> createRepeated() =>
      $pb.PbList<PassWaveform>();
  @$core.pragma('dart2js:noInline')
  static PassWaveform getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PassWaveform>(create);
  static PassWaveform? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get passId => $_getI64(1);
  @$pb.TagNumber(2)
  set passId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get passNo => $_getIZ(2);
  @$pb.TagNumber(3)
  set passNo($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassNo() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassNo() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get workerName => $_getSZ(3);
  @$pb.TagNumber(4)
  set workerName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorkerName() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorkerName() => $_clearField(4);

  @$pb.TagNumber(6)
  $pb.PbList<WaveformSeries> get series => $_getList(4);

  @$pb.TagNumber(7)
  WorkerType get workerType => $_getN(5);
  @$pb.TagNumber(7)
  set workerType(WorkerType value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasWorkerType() => $_has(5);
  @$pb.TagNumber(7)
  void clearWorkerType() => $_clearField(7);

  @$pb.TagNumber(8)
  $pb.PbList<TimeWarning> get warnings => $_getList(6);
}

/// 표준화 CSV 한 파일에서 자른 구간. 두 작업을 겹쳐 보도록 시각은 패스 시작 기준 오프셋이다.
class WaveformSeries extends $pb.GeneratedMessage {
  factory WaveformSeries({
    $fixnum.Int64? assetId,
    $fixnum.Int64? equipmentId,
    $core.Iterable<$fixnum.Int64>? tOffsetNs,
    $core.Iterable<WaveformChannel>? channels,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    if (equipmentId != null) result.equipmentId = equipmentId;
    if (tOffsetNs != null) result.tOffsetNs.addAll(tOffsetNs);
    if (channels != null) result.channels.addAll(channels);
    return result;
  }

  WaveformSeries._();

  factory WaveformSeries.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WaveformSeries.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WaveformSeries',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..aInt64(2, _omitFieldNames ? '' : 'equipmentId')
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'tOffsetNs', $pb.PbFieldType.K6)
    ..pc<WaveformChannel>(
        4, _omitFieldNames ? '' : 'channels', $pb.PbFieldType.PM,
        subBuilder: WaveformChannel.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformSeries clone() => WaveformSeries()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformSeries copyWith(void Function(WaveformSeries) updates) =>
      super.copyWith((message) => updates(message as WaveformSeries))
          as WaveformSeries;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WaveformSeries create() => WaveformSeries._();
  @$core.override
  WaveformSeries createEmptyInstance() => create();
  static $pb.PbList<WaveformSeries> createRepeated() =>
      $pb.PbList<WaveformSeries>();
  @$core.pragma('dart2js:noInline')
  static WaveformSeries getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WaveformSeries>(create);
  static WaveformSeries? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get equipmentId => $_getI64(1);
  @$pb.TagNumber(2)
  set equipmentId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEquipmentId() => $_has(1);
  @$pb.TagNumber(2)
  void clearEquipmentId() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get tOffsetNs => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<WaveformChannel> get channels => $_getList(3);
}

class WaveformChannel extends $pb.GeneratedMessage {
  factory WaveformChannel({
    $core.String? name,
    $core.String? unit,
    $core.Iterable<$core.double>? values,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (unit != null) result.unit = unit;
    if (values != null) result.values.addAll(values);
    return result;
  }

  WaveformChannel._();

  factory WaveformChannel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WaveformChannel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WaveformChannel',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'unit')
    ..p<$core.double>(3, _omitFieldNames ? '' : 'values', $pb.PbFieldType.KD)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformChannel clone() => WaveformChannel()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WaveformChannel copyWith(void Function(WaveformChannel) updates) =>
      super.copyWith((message) => updates(message as WaveformChannel))
          as WaveformChannel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WaveformChannel create() => WaveformChannel._();
  @$core.override
  WaveformChannel createEmptyInstance() => create();
  static $pb.PbList<WaveformChannel> createRepeated() =>
      $pb.PbList<WaveformChannel>();
  @$core.pragma('dart2js:noInline')
  static WaveformChannel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WaveformChannel>(create);
  static WaveformChannel? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get unit => $_getSZ(1);
  @$pb.TagNumber(2)
  set unit($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnit() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnit() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.double> get values => $_getList(2);
}

class ListAssetCountsRequest extends $pb.GeneratedMessage {
  factory ListAssetCountsRequest({
    AssetTimeBasis? basis,
    CollectionPath? parent,
    $fixnum.Int64? workerId,
    $1.Timestamp? from,
    $1.Timestamp? to,
  }) {
    final result = create();
    if (basis != null) result.basis = basis;
    if (parent != null) result.parent = parent;
    if (workerId != null) result.workerId = workerId;
    if (from != null) result.from = from;
    if (to != null) result.to = to;
    return result;
  }

  ListAssetCountsRequest._();

  factory ListAssetCountsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListAssetCountsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAssetCountsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..e<AssetTimeBasis>(1, _omitFieldNames ? '' : 'basis', $pb.PbFieldType.OE,
        defaultOrMaker: AssetTimeBasis.ASSET_TIME_BASIS_UNSPECIFIED,
        valueOf: AssetTimeBasis.valueOf,
        enumValues: AssetTimeBasis.values)
    ..aOM<CollectionPath>(2, _omitFieldNames ? '' : 'parent',
        subBuilder: CollectionPath.create)
    ..aInt64(3, _omitFieldNames ? '' : 'workerId')
    ..aOM<$1.Timestamp>(4, _omitFieldNames ? '' : 'from',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(5, _omitFieldNames ? '' : 'to',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetCountsRequest clone() =>
      ListAssetCountsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetCountsRequest copyWith(
          void Function(ListAssetCountsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAssetCountsRequest))
          as ListAssetCountsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAssetCountsRequest create() => ListAssetCountsRequest._();
  @$core.override
  ListAssetCountsRequest createEmptyInstance() => create();
  static $pb.PbList<ListAssetCountsRequest> createRepeated() =>
      $pb.PbList<ListAssetCountsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListAssetCountsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAssetCountsRequest>(create);
  static ListAssetCountsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  AssetTimeBasis get basis => $_getN(0);
  @$pb.TagNumber(1)
  set basis(AssetTimeBasis value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasBasis() => $_has(0);
  @$pb.TagNumber(1)
  void clearBasis() => $_clearField(1);

  @$pb.TagNumber(2)
  CollectionPath get parent => $_getN(1);
  @$pb.TagNumber(2)
  set parent(CollectionPath value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasParent() => $_has(1);
  @$pb.TagNumber(2)
  void clearParent() => $_clearField(2);
  @$pb.TagNumber(2)
  CollectionPath ensureParent() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get workerId => $_getI64(2);
  @$pb.TagNumber(3)
  set workerId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkerId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkerId() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.Timestamp get from => $_getN(3);
  @$pb.TagNumber(4)
  set from($1.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFrom() => $_has(3);
  @$pb.TagNumber(4)
  void clearFrom() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.Timestamp ensureFrom() => $_ensure(3);

  @$pb.TagNumber(5)
  $1.Timestamp get to => $_getN(4);
  @$pb.TagNumber(5)
  set to($1.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasTo() => $_has(4);
  @$pb.TagNumber(5)
  void clearTo() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.Timestamp ensureTo() => $_ensure(4);
}

class AssetCount extends $pb.GeneratedMessage {
  factory AssetCount({
    $core.String? date,
    $3.AssetKind? kind,
    $fixnum.Int64? assetCount,
    $fixnum.Int64? totalSizeBytes,
  }) {
    final result = create();
    if (date != null) result.date = date;
    if (kind != null) result.kind = kind;
    if (assetCount != null) result.assetCount = assetCount;
    if (totalSizeBytes != null) result.totalSizeBytes = totalSizeBytes;
    return result;
  }

  AssetCount._();

  factory AssetCount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AssetCount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssetCount',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'date')
    ..e<$3.AssetKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: $3.AssetKind.ASSET_KIND_UNSPECIFIED,
        valueOf: $3.AssetKind.valueOf,
        enumValues: $3.AssetKind.values)
    ..aInt64(3, _omitFieldNames ? '' : 'assetCount')
    ..aInt64(4, _omitFieldNames ? '' : 'totalSizeBytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetCount clone() => AssetCount()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetCount copyWith(void Function(AssetCount) updates) =>
      super.copyWith((message) => updates(message as AssetCount)) as AssetCount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AssetCount create() => AssetCount._();
  @$core.override
  AssetCount createEmptyInstance() => create();
  static $pb.PbList<AssetCount> createRepeated() => $pb.PbList<AssetCount>();
  @$core.pragma('dart2js:noInline')
  static AssetCount getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssetCount>(create);
  static AssetCount? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get date => $_getSZ(0);
  @$pb.TagNumber(1)
  set date($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasDate() => $_has(0);
  @$pb.TagNumber(1)
  void clearDate() => $_clearField(1);

  @$pb.TagNumber(2)
  $3.AssetKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind($3.AssetKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get assetCount => $_getI64(2);
  @$pb.TagNumber(3)
  set assetCount($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAssetCount() => $_has(2);
  @$pb.TagNumber(3)
  void clearAssetCount() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get totalSizeBytes => $_getI64(3);
  @$pb.TagNumber(4)
  set totalSizeBytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalSizeBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalSizeBytes() => $_clearField(4);
}

class ListAssetCountsResponse extends $pb.GeneratedMessage {
  factory ListAssetCountsResponse({
    $core.Iterable<AssetCount>? counts,
  }) {
    final result = create();
    if (counts != null) result.counts.addAll(counts);
    return result;
  }

  ListAssetCountsResponse._();

  factory ListAssetCountsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListAssetCountsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAssetCountsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.work.v1'),
      createEmptyInstance: create)
    ..pc<AssetCount>(1, _omitFieldNames ? '' : 'counts', $pb.PbFieldType.PM,
        subBuilder: AssetCount.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetCountsResponse clone() =>
      ListAssetCountsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetCountsResponse copyWith(
          void Function(ListAssetCountsResponse) updates) =>
      super.copyWith((message) => updates(message as ListAssetCountsResponse))
          as ListAssetCountsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAssetCountsResponse create() => ListAssetCountsResponse._();
  @$core.override
  ListAssetCountsResponse createEmptyInstance() => create();
  static $pb.PbList<ListAssetCountsResponse> createRepeated() =>
      $pb.PbList<ListAssetCountsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListAssetCountsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAssetCountsResponse>(create);
  static ListAssetCountsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AssetCount> get counts => $_getList(0);
}

/// 사용처: 대시보드(s0 수집 현황, s2 작업 이력·필터, s3 파형 비교, s3/s4 컨텍스트), 컴포즈(열 작업 고르기).
class WorkServiceApi {
  final $pb.RpcClient _client;

  WorkServiceApi(this._client);

  $async.Future<ListProjectsResponse> listProjects(
          $pb.ClientContext? ctx, ListProjectsRequest request) =>
      _client.invoke<ListProjectsResponse>(
          ctx, 'WorkService', 'ListProjects', request, ListProjectsResponse());

  /// 공사 하나 + 호기·품목·작업 수(ListProjects.project_details와 같은 값)·RAG 색인 청크 수. 없으면 NotFound.
  $async.Future<GetProjectResponse> getProject(
          $pb.ClientContext? ctx, GetProjectRequest request) =>
      _client.invoke<GetProjectResponse>(
          ctx, 'WorkService', 'GetProject', request, GetProjectResponse());

  /// 공사를 만든다. project.project_no는 필수이고 발급 후 불변. 같은 번호가 있으면 AlreadyExists.
  /// 만든 뒤 RAG 서버에 그 공사의 색인을 요청한다(뒤에서 — RAG가 실패해도 공사는 만들어진다).
  $async.Future<CreateProjectResponse> createProject(
          $pb.ClientContext? ctx, CreateProjectRequest request) =>
      _client.invoke<CreateProjectResponse>(ctx, 'WorkService', 'CreateProject',
          request, CreateProjectResponse());

  /// 숨긴(inactive) 작업자는 빠진다 — include_inactive면 전부.
  $async.Future<ListWorkersResponse> listWorkers(
          $pb.ClientContext? ctx, ListWorkersRequest request) =>
      _client.invoke<ListWorkersResponse>(
          ctx, 'WorkService', 'ListWorkers', request, ListWorkersResponse());

  /// 작업자 하나 + 맡은 작업 수. 숨긴 작업자도 나온다. 없으면 NotFound.
  $async.Future<GetWorkerResponse> getWorker(
          $pb.ClientContext? ctx, GetWorkerRequest request) =>
      _client.invoke<GetWorkerResponse>(
          ctx, 'WorkService', 'GetWorker', request, GetWorkerResponse());

  /// 작업자를 만든다. worker.worker_name 필수. employee_no가 겹치면 AlreadyExists.
  $async.Future<CreateWorkerResponse> createWorker(
          $pb.ClientContext? ctx, CreateWorkerRequest request) =>
      _client.invoke<CreateWorkerResponse>(
          ctx, 'WorkService', 'CreateWorker', request, CreateWorkerResponse());

  /// update_mask: worker_name, worker_type, employee_no, description, inactive. employee_no가 겹치면 AlreadyExists.
  $async.Future<UpdateWorkerResponse> updateWorker(
          $pb.ClientContext? ctx, UpdateWorkerRequest request) =>
      _client.invoke<UpdateWorkerResponse>(
          ctx, 'WorkService', 'UpdateWorker', request, UpdateWorkerResponse());

  /// 행을 실제로 지운다(되돌릴 수 없음). 작업을 맡은 작업자는 FailedPrecondition.
  $async.Future<DeleteWorkerResponse> deleteWorker(
          $pb.ClientContext? ctx, DeleteWorkerRequest request) =>
      _client.invoke<DeleteWorkerResponse>(
          ctx, 'WorkService', 'DeleteWorker', request, DeleteWorkerResponse());

  /// 숨긴(inactive) 장비는 빠진다 — include_inactive면 전부.
  $async.Future<ListEquipmentResponse> listEquipment(
          $pb.ClientContext? ctx, ListEquipmentRequest request) =>
      _client.invoke<ListEquipmentResponse>(ctx, 'WorkService', 'ListEquipment',
          request, ListEquipmentResponse());

  /// 장비 하나 + 작업 수 · Asset 수. 숨긴 장비도 나온다. 없으면 NotFound.
  $async.Future<GetEquipmentResponse> getEquipment(
          $pb.ClientContext? ctx, GetEquipmentRequest request) =>
      _client.invoke<GetEquipmentResponse>(
          ctx, 'WorkService', 'GetEquipment', request, GetEquipmentResponse());

  /// 장비를 만든다. equipment.equipment_name 필수. equipment_code가 겹치면 AlreadyExists.
  $async.Future<CreateEquipmentResponse> createEquipment(
          $pb.ClientContext? ctx, CreateEquipmentRequest request) =>
      _client.invoke<CreateEquipmentResponse>(ctx, 'WorkService',
          'CreateEquipment', request, CreateEquipmentResponse());

  /// update_mask: equipment_name, equipment_code, description, inactive
  $async.Future<UpdateEquipmentResponse> updateEquipment(
          $pb.ClientContext? ctx, UpdateEquipmentRequest request) =>
      _client.invoke<UpdateEquipmentResponse>(ctx, 'WorkService',
          'UpdateEquipment', request, UpdateEquipmentResponse());

  /// 행을 실제로 지운다(되돌릴 수 없음). 그 장비로 기록한 Asset이 있으면 FailedPrecondition.
  $async.Future<DeleteEquipmentResponse> deleteEquipment(
          $pb.ClientContext? ctx, DeleteEquipmentRequest request) =>
      _client.invoke<DeleteEquipmentResponse>(ctx, 'WorkService',
          'DeleteEquipment', request, DeleteEquipmentResponse());

  /// 데이터 유형 — 공사가 "잘 모였나" 확인하는 단위(앞 깊이 영상 · 액션캠 영상 · 용접 성적서). 공사 필수 구성(Project.required_data_type_ids)과
  /// 커버리지가 이 단위다. 장비와 묶지 않는다(카메라를 바꿔도 같은 유형). 지우지 않고 UpdateDataType inactive로 숨긴다.
  $async.Future<ListDataTypesResponse> listDataTypes(
          $pb.ClientContext? ctx, ListDataTypesRequest request) =>
      _client.invoke<ListDataTypesResponse>(ctx, 'WorkService', 'ListDataTypes',
          request, ListDataTypesResponse());
  $async.Future<CreateDataTypeResponse> createDataType(
          $pb.ClientContext? ctx, CreateDataTypeRequest request) =>
      _client.invoke<CreateDataTypeResponse>(ctx, 'WorkService',
          'CreateDataType', request, CreateDataTypeResponse());
  $async.Future<UpdateDataTypeResponse> updateDataType(
          $pb.ClientContext? ctx, UpdateDataTypeRequest request) =>
      _client.invoke<UpdateDataTypeResponse>(ctx, 'WorkService',
          'UpdateDataType', request, UpdateDataTypeResponse());

  /// 파일 유형을 맞춤 조건으로 다시 붙인다 — 유형을 늘리거나 조건을 고친 뒤. overwrite가 아니면 미지정 파일만(사람이 고른 것은 그대로).
  $async.Future<RematchDataTypesResponse> rematchDataTypes(
          $pb.ClientContext? ctx, RematchDataTypesRequest request) =>
      _client.invoke<RematchDataTypesResponse>(ctx, 'WorkService',
          'RematchDataTypes', request, RematchDataTypesResponse());

  /// 공사의 호기에 품목을 배정한다(묶음). 작업을 만들기 전에 품목을 미리 등록할 때 쓴다. 이미 있는 배정은 그대로 두고
  /// (이름도 안 바꾼다) 그 줄을 돌려준다. project_id·unit_no·item_code·item_name 필수, 없는 공사면 InvalidArgument.
  $async.Future<CreateProjectItemsResponse> createProjectItems(
          $pb.ClientContext? ctx, CreateProjectItemsRequest request) =>
      _client.invoke<CreateProjectItemsResponse>(ctx, 'WorkService',
          'CreateProjectItems', request, CreateProjectItemsResponse());

  /// 배정 줄의 품목 이름을 고친다(item.project_item_id·item_name 필수). 그 배정을 가리키는 작업 모두의 item_name이 바뀐다.
  $async.Future<UpdateProjectItemResponse> updateProjectItem(
          $pb.ClientContext? ctx, UpdateProjectItemRequest request) =>
      _client.invoke<UpdateProjectItemResponse>(ctx, 'WorkService',
          'UpdateProjectItem', request, UpdateProjectItemResponse());

  /// 배정 줄을 실제로 지운다(되돌릴 수 없음). 그 배정을 쓰는 작업이 있으면 FailedPrecondition, 없는 번호면 NotFound.
  $async.Future<DeleteProjectItemResponse> deleteProjectItem(
          $pb.ClientContext? ctx, DeleteProjectItemRequest request) =>
      _client.invoke<DeleteProjectItemResponse>(ctx, 'WorkService',
          'DeleteProjectItem', request, DeleteProjectItemResponse());

  /// 배정에 쓰인 품목(코드·이름)을 중복 없이. 품목을 넣을 때 이름을 다시 고르는 추천 목록으로 쓴다.
  $async.Future<ListItemsResponse> listItems(
          $pb.ClientContext? ctx, ListItemsRequest request) =>
      _client.invoke<ListItemsResponse>(
          ctx, 'WorkService', 'ListItems', request, ListItemsResponse());

  /// 공사(호기·품목·이음부·패스 포함)·작업자·장비 드롭다운 값을 한 번에. 작업 목록(ListJobs)·Asset 목록(ListAssets.job)·관리 화면이 함께 쓴다.
  /// 개수(job_count·*_counts)는 작업 수다 — Asset 수가 아니다.
  $async.Future<ListJobFiltersResponse> listJobFilters(
          $pb.ClientContext? ctx, ListJobFiltersRequest request) =>
      _client.invoke<ListJobFiltersResponse>(ctx, 'WorkService',
          'ListJobFilters', request, ListJobFiltersResponse());

  /// 작업 목록. 행마다 표시용 이름·개수·패스를 붙여 준다(행별 추가 조회 불필요).
  $async.Future<ListJobsResponse> listJobs(
          $pb.ClientContext? ctx, ListJobsRequest request) =>
      _client.invoke<ListJobsResponse>(
          ctx, 'WorkService', 'ListJobs', request, ListJobsResponse());

  /// 공사 이름·현장·발주처를 고친다(update_mask: project_name, site_name, customer). 공사 번호는 못 바꾼다.
  $async.Future<UpdateProjectResponse> updateProject(
          $pb.ClientContext? ctx, UpdateProjectRequest request) =>
      _client.invoke<UpdateProjectResponse>(ctx, 'WorkService', 'UpdateProject',
          request, UpdateProjectResponse());

  /// 행을 실제로 지운다(되돌릴 수 없음). 작업이 하나라도 있는 공사는 FailedPrecondition.
  /// 지운 뒤 RAG 서버의 그 공사 색인도 지운다(뒤에서 — RAG가 실패해도 공사는 지워진다).
  $async.Future<DeleteProjectResponse> deleteProject(
          $pb.ClientContext? ctx, DeleteProjectRequest request) =>
      _client.invoke<DeleteProjectResponse>(ctx, 'WorkService', 'DeleteProject',
          request, DeleteProjectResponse());

  /// 작업을 만든다. 필수: job.project_no(또는 project_id)·unit_no·item_code(공백 없이, 정규화된 값 — '05'·'TFPB')·joint_no·started_at, 그리고 item_name(이미 배정된 품목이면 안 줘도 되고, 줘도 저장된 이름을 따른다).
  /// job_id·job_key·common_key는 서버가 정하고 보낸 값은 무시한다. 공사·작업자가 없으면 InvalidArgument.
  /// passes를 주면 패스도 함께 만든다 — 하나라도 틀리면 작업도 만들어지지 않는다. 나중에 더할 때는 CreatePass.
  /// 빈 타임라인(DRAFT)도 함께 만든다 — 만든 뒤 바로 MediaComposeService로 편집한다.
  $async.Future<CreateJobResponse> createJob(
          $pb.ClientContext? ctx, CreateJobRequest request) =>
      _client.invoke<CreateJobResponse>(
          ctx, 'WorkService', 'CreateJob', request, CreateJobResponse());

  /// 작업을 고친다(update_mask에 든 칸만). job_id는 그대로이고, 공사·호기·품목·이음부·시작 시각이 바뀌면 common_key·job_key를
  /// 다시 만든다. 필수 칸은 비울 수 없다. report_set_id로 성적서 세트를 고른다(0이면 지정을 풀고 본인 세트로) —
  /// 세트와 다른 작업은 바뀌지 않는다.
  $async.Future<UpdateJobResponse> updateJob(
          $pb.ClientContext? ctx, UpdateJobRequest request) =>
      _client.invoke<UpdateJobResponse>(
          ctx, 'WorkService', 'UpdateJob', request, UpdateJobResponse());

  /// 작업과 그 패스·타임라인(트랙·클립 포함)의 행을 실제로 지운다(되돌릴 수 없음). 첨부가 있으면
  /// FailedPrecondition(먼저 뗀다). 고른 성적서 세트는 막지 않는다(세트는 그대로 남는다).
  $async.Future<DeleteJobResponse> deleteJob(
          $pb.ClientContext? ctx, DeleteJobRequest request) =>
      _client.invoke<DeleteJobResponse>(
          ctx, 'WorkService', 'DeleteJob', request, DeleteJobResponse());

  /// 패스를 만든다. pass.job_id·pass_no(1 이상)는 필수. 같은 번호의 패스가 있으면 AlreadyExists.
  $async.Future<CreatePassResponse> createPass(
          $pb.ClientContext? ctx, CreatePassRequest request) =>
      _client.invoke<CreatePassResponse>(
          ctx, 'WorkService', 'CreatePass', request, CreatePassResponse());

  /// 패스를 고친다(update_mask: pass_no, pass_type, started_at, ended_at).
  $async.Future<UpdatePassResponse> updatePass(
          $pb.ClientContext? ctx, UpdatePassRequest request) =>
      _client.invoke<UpdatePassResponse>(
          ctx, 'WorkService', 'UpdatePass', request, UpdatePassResponse());

  /// 패스 행을 실제로 지운다(되돌릴 수 없음). 그 패스에 붙어 있던 첨부는 작업 공용이 된다.
  $async.Future<DeletePassResponse> deletePass(
          $pb.ClientContext? ctx, DeletePassRequest request) =>
      _client.invoke<DeletePassResponse>(
          ctx, 'WorkService', 'DeletePass', request, DeletePassResponse());

  /// 작업 + 패스 + 작업자 + 쓰인 장비
  $async.Future<GetJobResponse> getJob(
          $pb.ClientContext? ctx, GetJobRequest request) =>
      _client.invoke<GetJobResponse>(
          ctx, 'WorkService', 'GetJob', request, GetJobResponse());

  /// 수집 현황 계층을 한 단계씩 조회한다. 장비가 기록한 자료(원본과 원본을 대신하는 표준화본·잘라 낸 PDF)만 센다 —
  /// 도구 결과물(STT·포즈·잘라 낸 이미지·추출 JSON)은 작업 첨부(AssetService.ListAssets의 job 필터)·타임라인에서 본다.
  $async.Future<ListCollectionNodesResponse> listCollectionNodes(
          $pb.ClientContext? ctx, ListCollectionNodesRequest request) =>
      _client.invoke<ListCollectionNodesResponse>(ctx, 'WorkService',
          'ListCollectionNodes', request, ListCollectionNodesResponse());

  /// 패스 하나의 센서 파형. comparison_pass_id를 주면 그 패스의 파형도 함께 준다.
  /// 파형은 표준화 파생 CSV(operation=timeseries_normalize)에서 패스 구간만큼 잘라 낸다.
  $async.Future<GetPassWaveformResponse> getPassWaveform(
          $pb.ClientContext? ctx, GetPassWaveformRequest request) =>
      _client.invoke<GetPassWaveformResponse>(ctx, 'WorkService',
          'GetPassWaveform', request, GetPassWaveformResponse());

  /// 범위 전체의 집계 — KPI 카드(수집량 · 작업량 · 커버리지 · 임베딩). 범위 · 세는 규칙은 ListCollectionNodes와 같다.
  /// parent를 비우면 전체 현황. 노드마다의 집계는 ListCollectionNodes의 CollectionNode.summary.
  $async.Future<GetCollectionSummaryResponse> getCollectionSummary(
          $pb.ClientContext? ctx, GetCollectionSummaryRequest request) =>
      _client.invoke<GetCollectionSummaryResponse>(ctx, 'WorkService',
          'GetCollectionSummary', request, GetCollectionSummaryResponse());

  /// 날짜(한국 시각) × 자료 종류별 Asset 수 · 용량 — "언제 얼마나 들어왔나(수집 시각) / 기록됐나(기록 시각)" 그래프.
  /// 범위는 ListCollectionNodes와 같은 parent · worker_id. from · to는 파일 시각(basis)으로 거른다 — 구간 없이 부르면 날짜별 합 =
  /// GetCollectionSummary의 asset_count · total_size_bytes, 구간을 주면 다를 수 있다(KPI는 겹치는 작업의 파일 전부).
  $async.Future<ListAssetCountsResponse> listAssetCounts(
          $pb.ClientContext? ctx, ListAssetCountsRequest request) =>
      _client.invoke<ListAssetCountsResponse>(ctx, 'WorkService',
          'ListAssetCounts', request, ListAssetCountsResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
