// This is a generated file - do not edit.
//
// Generated from mediatag/asset/v1/asset.proto.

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

import '../../../google/protobuf/field_mask.pb.dart' as $4;
import '../../../google/protobuf/struct.pb.dart' as $0;
import '../../../google/protobuf/timestamp.pb.dart' as $1;
import '../../auth/v1/auth.pb.dart' as $3;
import '../../run/v1/run.pb.dart' as $2;
import 'asset.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'asset.pbenum.dart';

class Asset extends $pb.GeneratedMessage {
  factory Asset({
    $fixnum.Int64? assetId,
    AssetKind? kind,
    $core.String? fileName,
    $core.String? sha256,
    $core.String? mimeType,
    $fixnum.Int64? sizeBytes,
    $0.Struct? properties,
    $fixnum.Int64? equipmentId,
    $1.Timestamp? collectedAt,
    $1.Timestamp? recordedAt,
    Provenance? provenance,
    $core.String? contentUrl,
    $core.String? sourcePath,
    $fixnum.Int64? durationNs,
    $core.int? childCount,
    $core.Iterable<DisplayField>? display,
    $core.String? subject,
    $core.String? situation,
    $2.Run? postprocess,
    $3.Author? createdBy,
    $3.Author? updatedBy,
    $fixnum.Int64? dataTypeId,
    $fixnum.Int64? parentAssetId,
    $core.String? matched,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    if (kind != null) result.kind = kind;
    if (fileName != null) result.fileName = fileName;
    if (sha256 != null) result.sha256 = sha256;
    if (mimeType != null) result.mimeType = mimeType;
    if (sizeBytes != null) result.sizeBytes = sizeBytes;
    if (properties != null) result.properties = properties;
    if (equipmentId != null) result.equipmentId = equipmentId;
    if (collectedAt != null) result.collectedAt = collectedAt;
    if (recordedAt != null) result.recordedAt = recordedAt;
    if (provenance != null) result.provenance = provenance;
    if (contentUrl != null) result.contentUrl = contentUrl;
    if (sourcePath != null) result.sourcePath = sourcePath;
    if (durationNs != null) result.durationNs = durationNs;
    if (childCount != null) result.childCount = childCount;
    if (display != null) result.display.addAll(display);
    if (subject != null) result.subject = subject;
    if (situation != null) result.situation = situation;
    if (postprocess != null) result.postprocess = postprocess;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (dataTypeId != null) result.dataTypeId = dataTypeId;
    if (parentAssetId != null) result.parentAssetId = parentAssetId;
    if (matched != null) result.matched = matched;
    return result;
  }

  Asset._();

  factory Asset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Asset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Asset',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..e<AssetKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: AssetKind.ASSET_KIND_UNSPECIFIED,
        valueOf: AssetKind.valueOf,
        enumValues: AssetKind.values)
    ..aOS(3, _omitFieldNames ? '' : 'fileName')
    ..aOS(4, _omitFieldNames ? '' : 'sha256')
    ..aOS(5, _omitFieldNames ? '' : 'mimeType')
    ..aInt64(6, _omitFieldNames ? '' : 'sizeBytes')
    ..aOM<$0.Struct>(7, _omitFieldNames ? '' : 'properties',
        subBuilder: $0.Struct.create)
    ..aInt64(8, _omitFieldNames ? '' : 'equipmentId')
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'collectedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'recordedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<Provenance>(11, _omitFieldNames ? '' : 'provenance',
        subBuilder: Provenance.create)
    ..aOS(12, _omitFieldNames ? '' : 'contentUrl')
    ..aOS(13, _omitFieldNames ? '' : 'sourcePath')
    ..aInt64(14, _omitFieldNames ? '' : 'durationNs')
    ..a<$core.int>(15, _omitFieldNames ? '' : 'childCount', $pb.PbFieldType.O3)
    ..pc<DisplayField>(16, _omitFieldNames ? '' : 'display', $pb.PbFieldType.PM,
        subBuilder: DisplayField.create)
    ..aOS(17, _omitFieldNames ? '' : 'subject')
    ..aOS(18, _omitFieldNames ? '' : 'situation')
    ..aOM<$2.Run>(19, _omitFieldNames ? '' : 'postprocess',
        subBuilder: $2.Run.create)
    ..aOM<$3.Author>(20, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $3.Author.create)
    ..aOM<$3.Author>(21, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $3.Author.create)
    ..aInt64(22, _omitFieldNames ? '' : 'dataTypeId')
    ..aInt64(23, _omitFieldNames ? '' : 'parentAssetId')
    ..aOS(24, _omitFieldNames ? '' : 'matched')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Asset clone() => Asset()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Asset copyWith(void Function(Asset) updates) =>
      super.copyWith((message) => updates(message as Asset)) as Asset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Asset create() => Asset._();
  @$core.override
  Asset createEmptyInstance() => create();
  static $pb.PbList<Asset> createRepeated() => $pb.PbList<Asset>();
  @$core.pragma('dart2js:noInline')
  static Asset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Asset>(create);
  static Asset? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);

  @$pb.TagNumber(2)
  AssetKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(AssetKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fileName => $_getSZ(2);
  @$pb.TagNumber(3)
  set fileName($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFileName() => $_has(2);
  @$pb.TagNumber(3)
  void clearFileName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get sha256 => $_getSZ(3);
  @$pb.TagNumber(4)
  set sha256($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSha256() => $_has(3);
  @$pb.TagNumber(4)
  void clearSha256() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get mimeType => $_getSZ(4);
  @$pb.TagNumber(5)
  set mimeType($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMimeType() => $_has(4);
  @$pb.TagNumber(5)
  void clearMimeType() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get sizeBytes => $_getI64(5);
  @$pb.TagNumber(6)
  set sizeBytes($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSizeBytes() => $_has(5);
  @$pb.TagNumber(6)
  void clearSizeBytes() => $_clearField(6);

  /// kind별 실측값(해상도·fps·채널 등). 영상·음성에는 start_time_ns가 있다 — 파일에 적힌 첫 프레임·샘플의 시각(ns).
  /// 잘라 낸 영상은 0이 아니어서 브라우저의 video.currentTime이 이 값부터 시작한다. 화면은 start_time_ns + Asset 축 위치로 찾아간다.
  /// 음성에는 waveform_url이 있을 수 있다(응답 전용, content_url처럼 /files/… — 저장하지 말 것). 내용은 {"interval_ms": 10, "max_amplitudes": [...]}이고
  /// max_amplitudes[i]는 Asset 축 i × interval_ms부터 한 구간의 최대 진폭(0~1, 1 = 16비트 전체 범위)이다. 없으면 파형 없이 그린다.
  @$pb.TagNumber(7)
  $0.Struct get properties => $_getN(6);
  @$pb.TagNumber(7)
  set properties($0.Struct value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasProperties() => $_has(6);
  @$pb.TagNumber(7)
  void clearProperties() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Struct ensureProperties() => $_ensure(6);

  @$pb.TagNumber(8)
  $fixnum.Int64 get equipmentId => $_getI64(7);
  @$pb.TagNumber(8)
  set equipmentId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasEquipmentId() => $_has(7);
  @$pb.TagNumber(8)
  void clearEquipmentId() => $_clearField(8);

  @$pb.TagNumber(9)
  $1.Timestamp get collectedAt => $_getN(8);
  @$pb.TagNumber(9)
  set collectedAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCollectedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearCollectedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensureCollectedAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $1.Timestamp get recordedAt => $_getN(9);
  @$pb.TagNumber(10)
  set recordedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasRecordedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearRecordedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureRecordedAt() => $_ensure(9);

  @$pb.TagNumber(11)
  Provenance get provenance => $_getN(10);
  @$pb.TagNumber(11)
  set provenance(Provenance value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasProvenance() => $_has(10);
  @$pb.TagNumber(11)
  void clearProvenance() => $_clearField(11);
  @$pb.TagNumber(11)
  Provenance ensureProvenance() => $_ensure(10);

  @$pb.TagNumber(12)
  $core.String get contentUrl => $_getSZ(11);
  @$pb.TagNumber(12)
  set contentUrl($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasContentUrl() => $_has(11);
  @$pb.TagNumber(12)
  void clearContentUrl() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get sourcePath => $_getSZ(12);
  @$pb.TagNumber(13)
  set sourcePath($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSourcePath() => $_has(12);
  @$pb.TagNumber(13)
  void clearSourcePath() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get durationNs => $_getI64(13);
  @$pb.TagNumber(14)
  set durationNs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasDurationNs() => $_has(13);
  @$pb.TagNumber(14)
  void clearDurationNs() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get childCount => $_getIZ(14);
  @$pb.TagNumber(15)
  set childCount($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasChildCount() => $_has(14);
  @$pb.TagNumber(15)
  void clearChildCount() => $_clearField(15);

  /// 응답 전용: 화면에 보일 정보(라벨·값) — 순서대로 그린다. 값이 없는 줄은 빠진다. 기계가 읽을 값은 properties.
  @$pb.TagNumber(16)
  $pb.PbList<DisplayField> get display => $_getList(15);

  @$pb.TagNumber(17)
  $core.String get subject => $_getSZ(16);
  @$pb.TagNumber(17)
  set subject($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasSubject() => $_has(16);
  @$pb.TagNumber(17)
  void clearSubject() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get situation => $_getSZ(17);
  @$pb.TagNumber(18)
  set situation($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasSituation() => $_has(17);
  @$pb.TagNumber(18)
  void clearSituation() => $_clearField(18);

  /// 응답 전용: 이 Asset의 마지막 후처리 run — 후처리 단계 run이나 그 단계가 건 도구 run(성적서 PDF의 pdf-to-text) 중 마지막 것.
  /// 요약만 채운다(run_id · stage 또는 tool_id · status · error_message) — 대기열 · 진행은 RunService.GetRun(run_id).
  /// 후처리가 없는 Asset(파생 · 일괄 적재)은 비어 있다. FAILED면 RetryPostprocess로 다시 돌린다 — 이미 한 단계는 건너뛴다.
  @$pb.TagNumber(19)
  $2.Run get postprocess => $_getN(18);
  @$pb.TagNumber(19)
  set postprocess($2.Run value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasPostprocess() => $_has(18);
  @$pb.TagNumber(19)
  void clearPostprocess() => $_clearField(19);
  @$pb.TagNumber(19)
  $2.Run ensurePostprocess() => $_ensure(18);

  @$pb.TagNumber(20)
  $3.Author get createdBy => $_getN(19);
  @$pb.TagNumber(20)
  set createdBy($3.Author value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasCreatedBy() => $_has(19);
  @$pb.TagNumber(20)
  void clearCreatedBy() => $_clearField(20);
  @$pb.TagNumber(20)
  $3.Author ensureCreatedBy() => $_ensure(19);

  @$pb.TagNumber(21)
  $3.Author get updatedBy => $_getN(20);
  @$pb.TagNumber(21)
  set updatedBy($3.Author value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasUpdatedBy() => $_has(20);
  @$pb.TagNumber(21)
  void clearUpdatedBy() => $_clearField(21);
  @$pb.TagNumber(21)
  $3.Author ensureUpdatedBy() => $_ensure(20);

  /// 데이터 유형(WorkService.ListDataTypes) — 공사가 확인하는 단위(앞 깊이 영상 …). 0 = 미지정(커버리지에 들지 않음). 업로드 때
  /// metadata dataTypeId로 고르거나, 안 고르면 종류 · 파일 이름 조건이 맞는 유형이 하나뿐일 때 서버가 붙인다. 표준화 파생은 원본 유형을 물려받는다.
  @$pb.TagNumber(22)
  $fixnum.Int64 get dataTypeId => $_getI64(21);
  @$pb.TagNumber(22)
  set dataTypeId($fixnum.Int64 value) => $_setInt64(21, value);
  @$pb.TagNumber(22)
  $core.bool hasDataTypeId() => $_has(21);
  @$pb.TagNumber(22)
  void clearDataTypeId() => $_clearField(22);

  /// 무엇으로 만들었나(부모는 하나, 0 = 없음). 도구 파생은 provenance.parent_asset_id와 같다. 밖에서 만들어 올린 파생(영상에서 뽑은 포즈 · 자막)은
  /// 사람이 정한다 — 업로드 metadata parentAssetId 또는 UpdateAsset(update_mask parent_asset_id, 0이면 해제). 도구 파생은 못 바꾼다(FailedPrecondition).
  /// 정하면 이 Asset과 후손이 부모가 붙은 작업들에 붙는다. 부모가 있으면 수집량에 세지 않는다(표준화본 · 잘라 낸 PDF는 원본 대신 셈).
  @$pb.TagNumber(23)
  $fixnum.Int64 get parentAssetId => $_getI64(22);
  @$pb.TagNumber(23)
  set parentAssetId($fixnum.Int64 value) => $_setInt64(22, value);
  @$pb.TagNumber(23)
  $core.bool hasParentAssetId() => $_has(22);
  @$pb.TagNumber(23)
  void clearParentAssetId() => $_clearField(23);

  /// 응답 전용: ListAssets query가 처음 걸린 칸 — asset_id · file_name · source_path · subject · situation · channel · data_type ·
  /// equipment · job(붙은 작업의 공통키 · 공사 · 품목 · 이음부 · 작업자). query가 없으면 빈값
  @$pb.TagNumber(24)
  $core.String get matched => $_getSZ(23);
  @$pb.TagNumber(24)
  set matched($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasMatched() => $_has(23);
  @$pb.TagNumber(24)
  void clearMatched() => $_clearField(24);
}

class DisplayField extends $pb.GeneratedMessage {
  factory DisplayField({
    $core.String? label,
    $core.String? value,
  }) {
    final result = create();
    if (label != null) result.label = label;
    if (value != null) result.value = value;
    return result;
  }

  DisplayField._();

  factory DisplayField.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DisplayField.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DisplayField',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayField clone() => DisplayField()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DisplayField copyWith(void Function(DisplayField) updates) =>
      super.copyWith((message) => updates(message as DisplayField))
          as DisplayField;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DisplayField create() => DisplayField._();
  @$core.override
  DisplayField createEmptyInstance() => create();
  static $pb.PbList<DisplayField> createRepeated() =>
      $pb.PbList<DisplayField>();
  @$core.pragma('dart2js:noInline')
  static DisplayField getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DisplayField>(create);
  static DisplayField? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);
}

/// 생성 경위. run_id·tool_id·tool_version은 셋 다 있거나 셋 다 없다(엔티티.md §6.2).
class Provenance extends $pb.GeneratedMessage {
  factory Provenance({
    $core.String? operation,
    $fixnum.Int64? runId,
    $fixnum.Int64? toolId,
    $core.String? toolVersion,
    $0.Struct? parameters,
    $fixnum.Int64? parentAssetId,
  }) {
    final result = create();
    if (operation != null) result.operation = operation;
    if (runId != null) result.runId = runId;
    if (toolId != null) result.toolId = toolId;
    if (toolVersion != null) result.toolVersion = toolVersion;
    if (parameters != null) result.parameters = parameters;
    if (parentAssetId != null) result.parentAssetId = parentAssetId;
    return result;
  }

  Provenance._();

  factory Provenance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Provenance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Provenance',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'operation')
    ..aInt64(2, _omitFieldNames ? '' : 'runId')
    ..aInt64(3, _omitFieldNames ? '' : 'toolId')
    ..aOS(4, _omitFieldNames ? '' : 'toolVersion')
    ..aOM<$0.Struct>(6, _omitFieldNames ? '' : 'parameters',
        subBuilder: $0.Struct.create)
    ..aInt64(7, _omitFieldNames ? '' : 'parentAssetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Provenance clone() => Provenance()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Provenance copyWith(void Function(Provenance) updates) =>
      super.copyWith((message) => updates(message as Provenance)) as Provenance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Provenance create() => Provenance._();
  @$core.override
  Provenance createEmptyInstance() => create();
  static $pb.PbList<Provenance> createRepeated() => $pb.PbList<Provenance>();
  @$core.pragma('dart2js:noInline')
  static Provenance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Provenance>(create);
  static Provenance? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get operation => $_getSZ(0);
  @$pb.TagNumber(1)
  set operation($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasOperation() => $_has(0);
  @$pb.TagNumber(1)
  void clearOperation() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get runId => $_getI64(1);
  @$pb.TagNumber(2)
  set runId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRunId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRunId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get toolId => $_getI64(2);
  @$pb.TagNumber(3)
  set toolId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToolId() => $_has(2);
  @$pb.TagNumber(3)
  void clearToolId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get toolVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set toolVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToolVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolVersion() => $_clearField(4);

  @$pb.TagNumber(6)
  $0.Struct get parameters => $_getN(4);
  @$pb.TagNumber(6)
  set parameters($0.Struct value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasParameters() => $_has(4);
  @$pb.TagNumber(6)
  void clearParameters() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Struct ensureParameters() => $_ensure(4);

  @$pb.TagNumber(7)
  $fixnum.Int64 get parentAssetId => $_getI64(5);
  @$pb.TagNumber(7)
  set parentAssetId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(7)
  $core.bool hasParentAssetId() => $_has(5);
  @$pb.TagNumber(7)
  void clearParentAssetId() => $_clearField(7);
}

class ImportAssetFromSourceRequest extends $pb.GeneratedMessage {
  factory ImportAssetFromSourceRequest({
    $core.String? sourceUrl,
  }) {
    final result = create();
    if (sourceUrl != null) result.sourceUrl = sourceUrl;
    return result;
  }

  ImportAssetFromSourceRequest._();

  factory ImportAssetFromSourceRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ImportAssetFromSourceRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportAssetFromSourceRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sourceUrl')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportAssetFromSourceRequest clone() =>
      ImportAssetFromSourceRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportAssetFromSourceRequest copyWith(
          void Function(ImportAssetFromSourceRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ImportAssetFromSourceRequest))
          as ImportAssetFromSourceRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ImportAssetFromSourceRequest create() =>
      ImportAssetFromSourceRequest._();
  @$core.override
  ImportAssetFromSourceRequest createEmptyInstance() => create();
  static $pb.PbList<ImportAssetFromSourceRequest> createRepeated() =>
      $pb.PbList<ImportAssetFromSourceRequest>();
  @$core.pragma('dart2js:noInline')
  static ImportAssetFromSourceRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportAssetFromSourceRequest>(create);
  static ImportAssetFromSourceRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sourceUrl => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceUrl($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSourceUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceUrl() => $_clearField(1);
}

class ImportAssetFromSourceResponse extends $pb.GeneratedMessage {
  factory ImportAssetFromSourceResponse({
    Asset? asset,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    return result;
  }

  ImportAssetFromSourceResponse._();

  factory ImportAssetFromSourceResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ImportAssetFromSourceResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ImportAssetFromSourceResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportAssetFromSourceResponse clone() =>
      ImportAssetFromSourceResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ImportAssetFromSourceResponse copyWith(
          void Function(ImportAssetFromSourceResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ImportAssetFromSourceResponse))
          as ImportAssetFromSourceResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ImportAssetFromSourceResponse create() =>
      ImportAssetFromSourceResponse._();
  @$core.override
  ImportAssetFromSourceResponse createEmptyInstance() => create();
  static $pb.PbList<ImportAssetFromSourceResponse> createRepeated() =>
      $pb.PbList<ImportAssetFromSourceResponse>();
  @$core.pragma('dart2js:noInline')
  static ImportAssetFromSourceResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ImportAssetFromSourceResponse>(create);
  static ImportAssetFromSourceResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);
}

class ListAssetsRequest extends $pb.GeneratedMessage {
  factory ListAssetsRequest({
    $core.int? pageSize,
    $core.String? pageToken,
    AssetKind? kind,
    $fixnum.Int64? parentAssetId,
    $core.String? fileName,
    $fixnum.Int64? equipmentId,
    $core.bool? unattachedOnly,
    $core.String? query,
    AssetJobFilter? job,
    $2.RunStatus? postprocessStatus,
  }) {
    final result = create();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (kind != null) result.kind = kind;
    if (parentAssetId != null) result.parentAssetId = parentAssetId;
    if (fileName != null) result.fileName = fileName;
    if (equipmentId != null) result.equipmentId = equipmentId;
    if (unattachedOnly != null) result.unattachedOnly = unattachedOnly;
    if (query != null) result.query = query;
    if (job != null) result.job = job;
    if (postprocessStatus != null) result.postprocessStatus = postprocessStatus;
    return result;
  }

  ListAssetsRequest._();

  factory ListAssetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListAssetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAssetsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..e<AssetKind>(3, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: AssetKind.ASSET_KIND_UNSPECIFIED,
        valueOf: AssetKind.valueOf,
        enumValues: AssetKind.values)
    ..aInt64(4, _omitFieldNames ? '' : 'parentAssetId')
    ..aOS(5, _omitFieldNames ? '' : 'fileName')
    ..aInt64(6, _omitFieldNames ? '' : 'equipmentId')
    ..aOB(7, _omitFieldNames ? '' : 'unattachedOnly')
    ..aOS(8, _omitFieldNames ? '' : 'query')
    ..aOM<AssetJobFilter>(9, _omitFieldNames ? '' : 'job',
        subBuilder: AssetJobFilter.create)
    ..e<$2.RunStatus>(
        10, _omitFieldNames ? '' : 'postprocessStatus', $pb.PbFieldType.OE,
        defaultOrMaker: $2.RunStatus.RUN_STATUS_UNSPECIFIED,
        valueOf: $2.RunStatus.valueOf,
        enumValues: $2.RunStatus.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetsRequest clone() => ListAssetsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetsRequest copyWith(void Function(ListAssetsRequest) updates) =>
      super.copyWith((message) => updates(message as ListAssetsRequest))
          as ListAssetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAssetsRequest create() => ListAssetsRequest._();
  @$core.override
  ListAssetsRequest createEmptyInstance() => create();
  static $pb.PbList<ListAssetsRequest> createRepeated() =>
      $pb.PbList<ListAssetsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListAssetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAssetsRequest>(create);
  static ListAssetsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  AssetKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(AssetKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get parentAssetId => $_getI64(3);
  @$pb.TagNumber(4)
  set parentAssetId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParentAssetId() => $_has(3);
  @$pb.TagNumber(4)
  void clearParentAssetId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get fileName => $_getSZ(4);
  @$pb.TagNumber(5)
  set fileName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFileName() => $_has(4);
  @$pb.TagNumber(5)
  void clearFileName() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get equipmentId => $_getI64(5);
  @$pb.TagNumber(6)
  set equipmentId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEquipmentId() => $_has(5);
  @$pb.TagNumber(6)
  void clearEquipmentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.bool get unattachedOnly => $_getBF(6);
  @$pb.TagNumber(7)
  set unattachedOnly($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUnattachedOnly() => $_has(6);
  @$pb.TagNumber(7)
  void clearUnattachedOnly() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get query => $_getSZ(7);
  @$pb.TagNumber(8)
  set query($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasQuery() => $_has(7);
  @$pb.TagNumber(8)
  void clearQuery() => $_clearField(8);

  @$pb.TagNumber(9)
  AssetJobFilter get job => $_getN(8);
  @$pb.TagNumber(9)
  set job(AssetJobFilter value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasJob() => $_has(8);
  @$pb.TagNumber(9)
  void clearJob() => $_clearField(9);
  @$pb.TagNumber(9)
  AssetJobFilter ensureJob() => $_ensure(8);

  @$pb.TagNumber(10)
  $2.RunStatus get postprocessStatus => $_getN(9);
  @$pb.TagNumber(10)
  set postprocessStatus($2.RunStatus value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPostprocessStatus() => $_has(9);
  @$pb.TagNumber(10)
  void clearPostprocessStatus() => $_clearField(10);
}

/// 이 조건에 맞는 작업에 직접 첨부(job_asset)된 Asset. 부모만 붙은 파생은 안 나온다(ListJobs.asset_id와 같은 기준).
/// 칸은 ListJobs와 같은 뜻이고(pass_no만 다름) 모두 AND. 번호가 있는 것은 번호로, 번호가 없는 호기 · 품목 · 이음부 · 패스 순번은 값으로 받는다. 다 비면 어느 작업에든 첨부된 것.
class AssetJobFilter extends $pb.GeneratedMessage {
  factory AssetJobFilter({
    $fixnum.Int64? jobId,
    $fixnum.Int64? projectId,
    $core.String? unitNo,
    $core.String? itemCode,
    $fixnum.Int64? projectItemId,
    $core.String? jointNo,
    $core.int? passNo,
    $core.bool? sharedOnly,
    $fixnum.Int64? workerId,
    $1.Timestamp? startedFrom,
    $1.Timestamp? startedTo,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (projectId != null) result.projectId = projectId;
    if (unitNo != null) result.unitNo = unitNo;
    if (itemCode != null) result.itemCode = itemCode;
    if (projectItemId != null) result.projectItemId = projectItemId;
    if (jointNo != null) result.jointNo = jointNo;
    if (passNo != null) result.passNo = passNo;
    if (sharedOnly != null) result.sharedOnly = sharedOnly;
    if (workerId != null) result.workerId = workerId;
    if (startedFrom != null) result.startedFrom = startedFrom;
    if (startedTo != null) result.startedTo = startedTo;
    return result;
  }

  AssetJobFilter._();

  factory AssetJobFilter.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AssetJobFilter.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssetJobFilter',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'projectId')
    ..aOS(3, _omitFieldNames ? '' : 'unitNo')
    ..aOS(4, _omitFieldNames ? '' : 'itemCode')
    ..aInt64(5, _omitFieldNames ? '' : 'projectItemId')
    ..aOS(6, _omitFieldNames ? '' : 'jointNo')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'passNo', $pb.PbFieldType.O3)
    ..aOB(8, _omitFieldNames ? '' : 'sharedOnly')
    ..aInt64(9, _omitFieldNames ? '' : 'workerId')
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'startedFrom',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(11, _omitFieldNames ? '' : 'startedTo',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetJobFilter clone() => AssetJobFilter()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetJobFilter copyWith(void Function(AssetJobFilter) updates) =>
      super.copyWith((message) => updates(message as AssetJobFilter))
          as AssetJobFilter;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AssetJobFilter create() => AssetJobFilter._();
  @$core.override
  AssetJobFilter createEmptyInstance() => create();
  static $pb.PbList<AssetJobFilter> createRepeated() =>
      $pb.PbList<AssetJobFilter>();
  @$core.pragma('dart2js:noInline')
  static AssetJobFilter getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssetJobFilter>(create);
  static AssetJobFilter? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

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
  $fixnum.Int64 get projectItemId => $_getI64(4);
  @$pb.TagNumber(5)
  set projectItemId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProjectItemId() => $_has(4);
  @$pb.TagNumber(5)
  void clearProjectItemId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get jointNo => $_getSZ(5);
  @$pb.TagNumber(6)
  set jointNo($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasJointNo() => $_has(5);
  @$pb.TagNumber(6)
  void clearJointNo() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get passNo => $_getIZ(6);
  @$pb.TagNumber(7)
  set passNo($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPassNo() => $_has(6);
  @$pb.TagNumber(7)
  void clearPassNo() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get sharedOnly => $_getBF(7);
  @$pb.TagNumber(8)
  set sharedOnly($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSharedOnly() => $_has(7);
  @$pb.TagNumber(8)
  void clearSharedOnly() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get workerId => $_getI64(8);
  @$pb.TagNumber(9)
  set workerId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasWorkerId() => $_has(8);
  @$pb.TagNumber(9)
  void clearWorkerId() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.Timestamp get startedFrom => $_getN(9);
  @$pb.TagNumber(10)
  set startedFrom($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasStartedFrom() => $_has(9);
  @$pb.TagNumber(10)
  void clearStartedFrom() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureStartedFrom() => $_ensure(9);

  @$pb.TagNumber(11)
  $1.Timestamp get startedTo => $_getN(10);
  @$pb.TagNumber(11)
  set startedTo($1.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasStartedTo() => $_has(10);
  @$pb.TagNumber(11)
  void clearStartedTo() => $_clearField(11);
  @$pb.TagNumber(11)
  $1.Timestamp ensureStartedTo() => $_ensure(10);
}

class ListAssetsResponse extends $pb.GeneratedMessage {
  factory ListAssetsResponse({
    $core.Iterable<Asset>? assets,
    $core.String? nextPageToken,
    $core.int? totalCount,
    $core.Iterable<$core.MapEntry<$fixnum.Int64, $fixnum.Int64>>? passIds,
  }) {
    final result = create();
    if (assets != null) result.assets.addAll(assets);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    if (passIds != null) result.passIds.addEntries(passIds);
    return result;
  }

  ListAssetsResponse._();

  factory ListAssetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListAssetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAssetsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..pc<Asset>(1, _omitFieldNames ? '' : 'assets', $pb.PbFieldType.PM,
        subBuilder: Asset.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..m<$fixnum.Int64, $fixnum.Int64>(4, _omitFieldNames ? '' : 'passIds',
        entryClassName: 'ListAssetsResponse.PassIdsEntry',
        keyFieldType: $pb.PbFieldType.O6,
        valueFieldType: $pb.PbFieldType.O6,
        packageName: const $pb.PackageName('mediatag.asset.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetsResponse clone() => ListAssetsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAssetsResponse copyWith(void Function(ListAssetsResponse) updates) =>
      super.copyWith((message) => updates(message as ListAssetsResponse))
          as ListAssetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAssetsResponse create() => ListAssetsResponse._();
  @$core.override
  ListAssetsResponse createEmptyInstance() => create();
  static $pb.PbList<ListAssetsResponse> createRepeated() =>
      $pb.PbList<ListAssetsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListAssetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAssetsResponse>(create);
  static ListAssetsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Asset> get assets => $_getList(0);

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
  $pb.PbMap<$fixnum.Int64, $fixnum.Int64> get passIds => $_getMap(3);
}

class GetAssetRequest extends $pb.GeneratedMessage {
  factory GetAssetRequest({
    $fixnum.Int64? assetId,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    return result;
  }

  GetAssetRequest._();

  factory GetAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAssetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAssetRequest clone() => GetAssetRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAssetRequest copyWith(void Function(GetAssetRequest) updates) =>
      super.copyWith((message) => updates(message as GetAssetRequest))
          as GetAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAssetRequest create() => GetAssetRequest._();
  @$core.override
  GetAssetRequest createEmptyInstance() => create();
  static $pb.PbList<GetAssetRequest> createRepeated() =>
      $pb.PbList<GetAssetRequest>();
  @$core.pragma('dart2js:noInline')
  static GetAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAssetRequest>(create);
  static GetAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);
}

class GetAssetResponse extends $pb.GeneratedMessage {
  factory GetAssetResponse({
    Asset? asset,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    return result;
  }

  GetAssetResponse._();

  factory GetAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetAssetResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAssetResponse clone() => GetAssetResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetAssetResponse copyWith(void Function(GetAssetResponse) updates) =>
      super.copyWith((message) => updates(message as GetAssetResponse))
          as GetAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetAssetResponse create() => GetAssetResponse._();
  @$core.override
  GetAssetResponse createEmptyInstance() => create();
  static $pb.PbList<GetAssetResponse> createRepeated() =>
      $pb.PbList<GetAssetResponse>();
  @$core.pragma('dart2js:noInline')
  static GetAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetAssetResponse>(create);
  static GetAssetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);
}

class UpdateAssetRequest extends $pb.GeneratedMessage {
  factory UpdateAssetRequest({
    Asset? asset,
    $4.FieldMask? updateMask,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateAssetRequest._();

  factory UpdateAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAssetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..aOM<$4.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAssetRequest clone() => UpdateAssetRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAssetRequest copyWith(void Function(UpdateAssetRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateAssetRequest))
          as UpdateAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateAssetRequest create() => UpdateAssetRequest._();
  @$core.override
  UpdateAssetRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateAssetRequest> createRepeated() =>
      $pb.PbList<UpdateAssetRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAssetRequest>(create);
  static UpdateAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  $4.FieldMask get updateMask => $_getN(1);
  @$pb.TagNumber(2)
  set updateMask($4.FieldMask value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMask() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMask() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.FieldMask ensureUpdateMask() => $_ensure(1);
}

class UpdateAssetResponse extends $pb.GeneratedMessage {
  factory UpdateAssetResponse({
    Asset? asset,
    $fixnum.Int64? replaceRunId,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (replaceRunId != null) result.replaceRunId = replaceRunId;
    return result;
  }

  UpdateAssetResponse._();

  factory UpdateAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAssetResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..aInt64(2, _omitFieldNames ? '' : 'replaceRunId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAssetResponse clone() => UpdateAssetResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAssetResponse copyWith(void Function(UpdateAssetResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateAssetResponse))
          as UpdateAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateAssetResponse create() => UpdateAssetResponse._();
  @$core.override
  UpdateAssetResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateAssetResponse> createRepeated() =>
      $pb.PbList<UpdateAssetResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateAssetResponse>(create);
  static UpdateAssetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get replaceRunId => $_getI64(1);
  @$pb.TagNumber(2)
  set replaceRunId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReplaceRunId() => $_has(1);
  @$pb.TagNumber(2)
  void clearReplaceRunId() => $_clearField(2);
}

class RetryPostprocessRequest extends $pb.GeneratedMessage {
  factory RetryPostprocessRequest({
    $fixnum.Int64? assetId,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    return result;
  }

  RetryPostprocessRequest._();

  factory RetryPostprocessRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RetryPostprocessRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RetryPostprocessRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RetryPostprocessRequest clone() =>
      RetryPostprocessRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RetryPostprocessRequest copyWith(
          void Function(RetryPostprocessRequest) updates) =>
      super.copyWith((message) => updates(message as RetryPostprocessRequest))
          as RetryPostprocessRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RetryPostprocessRequest create() => RetryPostprocessRequest._();
  @$core.override
  RetryPostprocessRequest createEmptyInstance() => create();
  static $pb.PbList<RetryPostprocessRequest> createRepeated() =>
      $pb.PbList<RetryPostprocessRequest>();
  @$core.pragma('dart2js:noInline')
  static RetryPostprocessRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RetryPostprocessRequest>(create);
  static RetryPostprocessRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);
}

class RetryPostprocessResponse extends $pb.GeneratedMessage {
  factory RetryPostprocessResponse({
    $fixnum.Int64? runId,
  }) {
    final result = create();
    if (runId != null) result.runId = runId;
    return result;
  }

  RetryPostprocessResponse._();

  factory RetryPostprocessResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RetryPostprocessResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RetryPostprocessResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'runId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RetryPostprocessResponse clone() =>
      RetryPostprocessResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RetryPostprocessResponse copyWith(
          void Function(RetryPostprocessResponse) updates) =>
      super.copyWith((message) => updates(message as RetryPostprocessResponse))
          as RetryPostprocessResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RetryPostprocessResponse create() => RetryPostprocessResponse._();
  @$core.override
  RetryPostprocessResponse createEmptyInstance() => create();
  static $pb.PbList<RetryPostprocessResponse> createRepeated() =>
      $pb.PbList<RetryPostprocessResponse>();
  @$core.pragma('dart2js:noInline')
  static RetryPostprocessResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RetryPostprocessResponse>(create);
  static RetryPostprocessResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get runId => $_getI64(0);
  @$pb.TagNumber(1)
  set runId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRunId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRunId() => $_clearField(1);
}

class DeleteAssetRequest extends $pb.GeneratedMessage {
  factory DeleteAssetRequest({
    $fixnum.Int64? assetId,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    return result;
  }

  DeleteAssetRequest._();

  factory DeleteAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAssetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAssetRequest clone() => DeleteAssetRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAssetRequest copyWith(void Function(DeleteAssetRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteAssetRequest))
          as DeleteAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteAssetRequest create() => DeleteAssetRequest._();
  @$core.override
  DeleteAssetRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteAssetRequest> createRepeated() =>
      $pb.PbList<DeleteAssetRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAssetRequest>(create);
  static DeleteAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);
}

class DeleteAssetResponse extends $pb.GeneratedMessage {
  factory DeleteAssetResponse() => create();

  DeleteAssetResponse._();

  factory DeleteAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteAssetResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAssetResponse clone() => DeleteAssetResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteAssetResponse copyWith(void Function(DeleteAssetResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteAssetResponse))
          as DeleteAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteAssetResponse create() => DeleteAssetResponse._();
  @$core.override
  DeleteAssetResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteAssetResponse> createRepeated() =>
      $pb.PbList<DeleteAssetResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteAssetResponse>(create);
  static DeleteAssetResponse? _defaultInstance;
}

class ListDuplicateAssetsRequest extends $pb.GeneratedMessage {
  factory ListDuplicateAssetsRequest({
    $core.int? pageSize,
    $core.String? pageToken,
    $core.bool? includeTimeShifted,
    $core.bool? includeResolved,
  }) {
    final result = create();
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (includeTimeShifted != null)
      result.includeTimeShifted = includeTimeShifted;
    if (includeResolved != null) result.includeResolved = includeResolved;
    return result;
  }

  ListDuplicateAssetsRequest._();

  factory ListDuplicateAssetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDuplicateAssetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDuplicateAssetsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(2, _omitFieldNames ? '' : 'pageToken')
    ..aOB(3, _omitFieldNames ? '' : 'includeTimeShifted')
    ..aOB(4, _omitFieldNames ? '' : 'includeResolved')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDuplicateAssetsRequest clone() =>
      ListDuplicateAssetsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDuplicateAssetsRequest copyWith(
          void Function(ListDuplicateAssetsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ListDuplicateAssetsRequest))
          as ListDuplicateAssetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDuplicateAssetsRequest create() => ListDuplicateAssetsRequest._();
  @$core.override
  ListDuplicateAssetsRequest createEmptyInstance() => create();
  static $pb.PbList<ListDuplicateAssetsRequest> createRepeated() =>
      $pb.PbList<ListDuplicateAssetsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListDuplicateAssetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDuplicateAssetsRequest>(create);
  static ListDuplicateAssetsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get pageSize => $_getIZ(0);
  @$pb.TagNumber(1)
  set pageSize($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPageSize() => $_has(0);
  @$pb.TagNumber(1)
  void clearPageSize() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get pageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set pageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearPageToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeTimeShifted => $_getBF(2);
  @$pb.TagNumber(3)
  set includeTimeShifted($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeTimeShifted() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeTimeShifted() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get includeResolved => $_getBF(3);
  @$pb.TagNumber(4)
  set includeResolved($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasIncludeResolved() => $_has(3);
  @$pb.TagNumber(4)
  void clearIncludeResolved() => $_clearField(4);
}

class ListDuplicateAssetsResponse extends $pb.GeneratedMessage {
  factory ListDuplicateAssetsResponse({
    $core.Iterable<DuplicateGroup>? groups,
    $core.String? nextPageToken,
  }) {
    final result = create();
    if (groups != null) result.groups.addAll(groups);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListDuplicateAssetsResponse._();

  factory ListDuplicateAssetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDuplicateAssetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDuplicateAssetsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..pc<DuplicateGroup>(1, _omitFieldNames ? '' : 'groups', $pb.PbFieldType.PM,
        subBuilder: DuplicateGroup.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDuplicateAssetsResponse clone() =>
      ListDuplicateAssetsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDuplicateAssetsResponse copyWith(
          void Function(ListDuplicateAssetsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ListDuplicateAssetsResponse))
          as ListDuplicateAssetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDuplicateAssetsResponse create() =>
      ListDuplicateAssetsResponse._();
  @$core.override
  ListDuplicateAssetsResponse createEmptyInstance() => create();
  static $pb.PbList<ListDuplicateAssetsResponse> createRepeated() =>
      $pb.PbList<ListDuplicateAssetsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListDuplicateAssetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDuplicateAssetsResponse>(create);
  static ListDuplicateAssetsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DuplicateGroup> get groups => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

/// 같은 sha256의 Asset들. 이름·원본 위치·첨부가 서로 다를 수 있다.
class DuplicateGroup extends $pb.GeneratedMessage {
  factory DuplicateGroup({
    $core.String? sha256,
    $core.Iterable<Asset>? assets,
    $core.bool? mergeable,
    $core.String? reason,
    DuplicateResolution? resolution,
    $core.Iterable<$fixnum.Int64>? newAssetIds,
    $core.Iterable<DuplicateMember>? members,
  }) {
    final result = create();
    if (sha256 != null) result.sha256 = sha256;
    if (assets != null) result.assets.addAll(assets);
    if (mergeable != null) result.mergeable = mergeable;
    if (reason != null) result.reason = reason;
    if (resolution != null) result.resolution = resolution;
    if (newAssetIds != null) result.newAssetIds.addAll(newAssetIds);
    if (members != null) result.members.addAll(members);
    return result;
  }

  DuplicateGroup._();

  factory DuplicateGroup.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DuplicateGroup.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DuplicateGroup',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sha256')
    ..pc<Asset>(2, _omitFieldNames ? '' : 'assets', $pb.PbFieldType.PM,
        subBuilder: Asset.create)
    ..aOB(3, _omitFieldNames ? '' : 'mergeable')
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..aOM<DuplicateResolution>(5, _omitFieldNames ? '' : 'resolution',
        subBuilder: DuplicateResolution.create)
    ..p<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'newAssetIds', $pb.PbFieldType.K6)
    ..pc<DuplicateMember>(
        7, _omitFieldNames ? '' : 'members', $pb.PbFieldType.PM,
        subBuilder: DuplicateMember.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateGroup clone() => DuplicateGroup()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateGroup copyWith(void Function(DuplicateGroup) updates) =>
      super.copyWith((message) => updates(message as DuplicateGroup))
          as DuplicateGroup;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DuplicateGroup create() => DuplicateGroup._();
  @$core.override
  DuplicateGroup createEmptyInstance() => create();
  static $pb.PbList<DuplicateGroup> createRepeated() =>
      $pb.PbList<DuplicateGroup>();
  @$core.pragma('dart2js:noInline')
  static DuplicateGroup getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DuplicateGroup>(create);
  static DuplicateGroup? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sha256 => $_getSZ(0);
  @$pb.TagNumber(1)
  set sha256($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSha256() => $_has(0);
  @$pb.TagNumber(1)
  void clearSha256() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<Asset> get assets => $_getList(1);

  /// 합칠 수 있는가: sha256·종류·기록 시각이 같고, 장비가 같거나 한쪽이 비고, 만든 경위(부모·만든 방법·매개변수)가 같고,
  /// 파생이나 성적서 세트가 걸린 사본이 하나 이하일 때(그 사본을 남긴다).
  @$pb.TagNumber(3)
  $core.bool get mergeable => $_getBF(2);
  @$pb.TagNumber(3)
  set mergeable($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMergeable() => $_has(2);
  @$pb.TagNumber(3)
  void clearMergeable() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);

  @$pb.TagNumber(5)
  DuplicateResolution get resolution => $_getN(4);
  @$pb.TagNumber(5)
  set resolution(DuplicateResolution value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasResolution() => $_has(4);
  @$pb.TagNumber(5)
  void clearResolution() => $_clearField(5);
  @$pb.TagNumber(5)
  DuplicateResolution ensureResolution() => $_ensure(4);

  @$pb.TagNumber(6)
  $pb.PbList<$fixnum.Int64> get newAssetIds => $_getList(5);

  @$pb.TagNumber(7)
  $pb.PbList<DuplicateMember> get members => $_getList(6);
}

class DuplicateMember extends $pb.GeneratedMessage {
  factory DuplicateMember({
    Asset? asset,
    MergeCounts? refs,
    $core.Iterable<$fixnum.Int64>? jobIds,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (refs != null) result.refs = refs;
    if (jobIds != null) result.jobIds.addAll(jobIds);
    return result;
  }

  DuplicateMember._();

  factory DuplicateMember.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DuplicateMember.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DuplicateMember',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..aOM<MergeCounts>(2, _omitFieldNames ? '' : 'refs',
        subBuilder: MergeCounts.create)
    ..p<$fixnum.Int64>(3, _omitFieldNames ? '' : 'jobIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateMember clone() => DuplicateMember()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateMember copyWith(void Function(DuplicateMember) updates) =>
      super.copyWith((message) => updates(message as DuplicateMember))
          as DuplicateMember;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DuplicateMember create() => DuplicateMember._();
  @$core.override
  DuplicateMember createEmptyInstance() => create();
  static $pb.PbList<DuplicateMember> createRepeated() =>
      $pb.PbList<DuplicateMember>();
  @$core.pragma('dart2js:noInline')
  static DuplicateMember getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DuplicateMember>(create);
  static DuplicateMember? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  MergeCounts get refs => $_getN(1);
  @$pb.TagNumber(2)
  set refs(MergeCounts value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRefs() => $_has(1);
  @$pb.TagNumber(2)
  void clearRefs() => $_clearField(2);
  @$pb.TagNumber(2)
  MergeCounts ensureRefs() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get jobIds => $_getList(2);
}

class MergeCounts extends $pb.GeneratedMessage {
  factory MergeCounts({
    $core.int? attachments,
    $core.int? clips,
    $core.int? children,
    $core.int? reportRefs,
    $core.int? toolRuns,
    $core.int? comments,
  }) {
    final result = create();
    if (attachments != null) result.attachments = attachments;
    if (clips != null) result.clips = clips;
    if (children != null) result.children = children;
    if (reportRefs != null) result.reportRefs = reportRefs;
    if (toolRuns != null) result.toolRuns = toolRuns;
    if (comments != null) result.comments = comments;
    return result;
  }

  MergeCounts._();

  factory MergeCounts.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MergeCounts.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MergeCounts',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'attachments', $pb.PbFieldType.O3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'clips', $pb.PbFieldType.O3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'children', $pb.PbFieldType.O3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'reportRefs', $pb.PbFieldType.O3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'toolRuns', $pb.PbFieldType.O3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'comments', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeCounts clone() => MergeCounts()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeCounts copyWith(void Function(MergeCounts) updates) =>
      super.copyWith((message) => updates(message as MergeCounts))
          as MergeCounts;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MergeCounts create() => MergeCounts._();
  @$core.override
  MergeCounts createEmptyInstance() => create();
  static $pb.PbList<MergeCounts> createRepeated() => $pb.PbList<MergeCounts>();
  @$core.pragma('dart2js:noInline')
  static MergeCounts getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MergeCounts>(create);
  static MergeCounts? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get attachments => $_getIZ(0);
  @$pb.TagNumber(1)
  set attachments($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAttachments() => $_has(0);
  @$pb.TagNumber(1)
  void clearAttachments() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get clips => $_getIZ(1);
  @$pb.TagNumber(2)
  set clips($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClips() => $_has(1);
  @$pb.TagNumber(2)
  void clearClips() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get children => $_getIZ(2);
  @$pb.TagNumber(3)
  set children($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChildren() => $_has(2);
  @$pb.TagNumber(3)
  void clearChildren() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get reportRefs => $_getIZ(3);
  @$pb.TagNumber(4)
  set reportRefs($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReportRefs() => $_has(3);
  @$pb.TagNumber(4)
  void clearReportRefs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get toolRuns => $_getIZ(4);
  @$pb.TagNumber(5)
  set toolRuns($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasToolRuns() => $_has(4);
  @$pb.TagNumber(5)
  void clearToolRuns() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get comments => $_getIZ(5);
  @$pb.TagNumber(6)
  set comments($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasComments() => $_has(5);
  @$pb.TagNumber(6)
  void clearComments() => $_clearField(6);
}

class DuplicateResolution extends $pb.GeneratedMessage {
  factory DuplicateResolution({
    DuplicateDecision? decision,
    $fixnum.Int64? keepAssetId,
    $1.Timestamp? decidedAt,
  }) {
    final result = create();
    if (decision != null) result.decision = decision;
    if (keepAssetId != null) result.keepAssetId = keepAssetId;
    if (decidedAt != null) result.decidedAt = decidedAt;
    return result;
  }

  DuplicateResolution._();

  factory DuplicateResolution.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DuplicateResolution.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DuplicateResolution',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..e<DuplicateDecision>(
        1, _omitFieldNames ? '' : 'decision', $pb.PbFieldType.OE,
        defaultOrMaker: DuplicateDecision.DUPLICATE_DECISION_UNSPECIFIED,
        valueOf: DuplicateDecision.valueOf,
        enumValues: DuplicateDecision.values)
    ..aInt64(2, _omitFieldNames ? '' : 'keepAssetId')
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'decidedAt',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateResolution clone() => DuplicateResolution()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DuplicateResolution copyWith(void Function(DuplicateResolution) updates) =>
      super.copyWith((message) => updates(message as DuplicateResolution))
          as DuplicateResolution;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DuplicateResolution create() => DuplicateResolution._();
  @$core.override
  DuplicateResolution createEmptyInstance() => create();
  static $pb.PbList<DuplicateResolution> createRepeated() =>
      $pb.PbList<DuplicateResolution>();
  @$core.pragma('dart2js:noInline')
  static DuplicateResolution getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DuplicateResolution>(create);
  static DuplicateResolution? _defaultInstance;

  @$pb.TagNumber(1)
  DuplicateDecision get decision => $_getN(0);
  @$pb.TagNumber(1)
  set decision(DuplicateDecision value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDecision() => $_has(0);
  @$pb.TagNumber(1)
  void clearDecision() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get keepAssetId => $_getI64(1);
  @$pb.TagNumber(2)
  set keepAssetId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKeepAssetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearKeepAssetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get decidedAt => $_getN(2);
  @$pb.TagNumber(3)
  set decidedAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDecidedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearDecidedAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureDecidedAt() => $_ensure(2);
}

class ResolveDuplicateGroupRequest extends $pb.GeneratedMessage {
  factory ResolveDuplicateGroupRequest({
    $core.String? sha256,
    $core.Iterable<$fixnum.Int64>? memberAssetIds,
    $fixnum.Int64? keepAssetId,
  }) {
    final result = create();
    if (sha256 != null) result.sha256 = sha256;
    if (memberAssetIds != null) result.memberAssetIds.addAll(memberAssetIds);
    if (keepAssetId != null) result.keepAssetId = keepAssetId;
    return result;
  }

  ResolveDuplicateGroupRequest._();

  factory ResolveDuplicateGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResolveDuplicateGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveDuplicateGroupRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sha256')
    ..p<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'memberAssetIds', $pb.PbFieldType.K6)
    ..aInt64(3, _omitFieldNames ? '' : 'keepAssetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveDuplicateGroupRequest clone() =>
      ResolveDuplicateGroupRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveDuplicateGroupRequest copyWith(
          void Function(ResolveDuplicateGroupRequest) updates) =>
      super.copyWith(
              (message) => updates(message as ResolveDuplicateGroupRequest))
          as ResolveDuplicateGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveDuplicateGroupRequest create() =>
      ResolveDuplicateGroupRequest._();
  @$core.override
  ResolveDuplicateGroupRequest createEmptyInstance() => create();
  static $pb.PbList<ResolveDuplicateGroupRequest> createRepeated() =>
      $pb.PbList<ResolveDuplicateGroupRequest>();
  @$core.pragma('dart2js:noInline')
  static ResolveDuplicateGroupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveDuplicateGroupRequest>(create);
  static ResolveDuplicateGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get sha256 => $_getSZ(0);
  @$pb.TagNumber(1)
  set sha256($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSha256() => $_has(0);
  @$pb.TagNumber(1)
  void clearSha256() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get memberAssetIds => $_getList(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get keepAssetId => $_getI64(2);
  @$pb.TagNumber(3)
  set keepAssetId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasKeepAssetId() => $_has(2);
  @$pb.TagNumber(3)
  void clearKeepAssetId() => $_clearField(3);
}

class ResolveDuplicateGroupResponse extends $pb.GeneratedMessage {
  factory ResolveDuplicateGroupResponse() => create();

  ResolveDuplicateGroupResponse._();

  factory ResolveDuplicateGroupResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResolveDuplicateGroupResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResolveDuplicateGroupResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveDuplicateGroupResponse clone() =>
      ResolveDuplicateGroupResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResolveDuplicateGroupResponse copyWith(
          void Function(ResolveDuplicateGroupResponse) updates) =>
      super.copyWith(
              (message) => updates(message as ResolveDuplicateGroupResponse))
          as ResolveDuplicateGroupResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResolveDuplicateGroupResponse create() =>
      ResolveDuplicateGroupResponse._();
  @$core.override
  ResolveDuplicateGroupResponse createEmptyInstance() => create();
  static $pb.PbList<ResolveDuplicateGroupResponse> createRepeated() =>
      $pb.PbList<ResolveDuplicateGroupResponse>();
  @$core.pragma('dart2js:noInline')
  static ResolveDuplicateGroupResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResolveDuplicateGroupResponse>(create);
  static ResolveDuplicateGroupResponse? _defaultInstance;
}

class MergeAssetsRequest extends $pb.GeneratedMessage {
  factory MergeAssetsRequest({
    $fixnum.Int64? keepAssetId,
    $core.Iterable<$fixnum.Int64>? mergeAssetIds,
    $core.bool? dryRun,
  }) {
    final result = create();
    if (keepAssetId != null) result.keepAssetId = keepAssetId;
    if (mergeAssetIds != null) result.mergeAssetIds.addAll(mergeAssetIds);
    if (dryRun != null) result.dryRun = dryRun;
    return result;
  }

  MergeAssetsRequest._();

  factory MergeAssetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MergeAssetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MergeAssetsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'keepAssetId')
    ..p<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'mergeAssetIds', $pb.PbFieldType.K6)
    ..aOB(3, _omitFieldNames ? '' : 'dryRun')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeAssetsRequest clone() => MergeAssetsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeAssetsRequest copyWith(void Function(MergeAssetsRequest) updates) =>
      super.copyWith((message) => updates(message as MergeAssetsRequest))
          as MergeAssetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MergeAssetsRequest create() => MergeAssetsRequest._();
  @$core.override
  MergeAssetsRequest createEmptyInstance() => create();
  static $pb.PbList<MergeAssetsRequest> createRepeated() =>
      $pb.PbList<MergeAssetsRequest>();
  @$core.pragma('dart2js:noInline')
  static MergeAssetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MergeAssetsRequest>(create);
  static MergeAssetsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get keepAssetId => $_getI64(0);
  @$pb.TagNumber(1)
  set keepAssetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKeepAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearKeepAssetId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get mergeAssetIds => $_getList(1);

  @$pb.TagNumber(3)
  $core.bool get dryRun => $_getBF(2);
  @$pb.TagNumber(3)
  set dryRun($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDryRun() => $_has(2);
  @$pb.TagNumber(3)
  void clearDryRun() => $_clearField(3);
}

class MergeAssetsResponse extends $pb.GeneratedMessage {
  factory MergeAssetsResponse({
    Asset? asset,
    MergeCounts? moved,
    $core.Iterable<$fixnum.Int64>? deletedAssetIds,
    $core.Iterable<$core.String>? warnings,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (moved != null) result.moved = moved;
    if (deletedAssetIds != null) result.deletedAssetIds.addAll(deletedAssetIds);
    if (warnings != null) result.warnings.addAll(warnings);
    return result;
  }

  MergeAssetsResponse._();

  factory MergeAssetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory MergeAssetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MergeAssetsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..aOM<MergeCounts>(2, _omitFieldNames ? '' : 'moved',
        subBuilder: MergeCounts.create)
    ..p<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'deletedAssetIds', $pb.PbFieldType.K6)
    ..pPS(4, _omitFieldNames ? '' : 'warnings')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeAssetsResponse clone() => MergeAssetsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MergeAssetsResponse copyWith(void Function(MergeAssetsResponse) updates) =>
      super.copyWith((message) => updates(message as MergeAssetsResponse))
          as MergeAssetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MergeAssetsResponse create() => MergeAssetsResponse._();
  @$core.override
  MergeAssetsResponse createEmptyInstance() => create();
  static $pb.PbList<MergeAssetsResponse> createRepeated() =>
      $pb.PbList<MergeAssetsResponse>();
  @$core.pragma('dart2js:noInline')
  static MergeAssetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MergeAssetsResponse>(create);
  static MergeAssetsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  MergeCounts get moved => $_getN(1);
  @$pb.TagNumber(2)
  set moved(MergeCounts value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMoved() => $_has(1);
  @$pb.TagNumber(2)
  void clearMoved() => $_clearField(2);
  @$pb.TagNumber(2)
  MergeCounts ensureMoved() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$fixnum.Int64> get deletedAssetIds => $_getList(2);

  /// 같은 작업에 keep과 사본이 다 붙어 있는데 패스가 다르면 keep 쪽 패스를 따르고 여기 적는다.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get warnings => $_getList(3);
}

class JobAsset extends $pb.GeneratedMessage {
  factory JobAsset({
    Asset? asset,
    $fixnum.Int64? passId,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (passId != null) result.passId = passId;
    return result;
  }

  JobAsset._();

  factory JobAsset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory JobAsset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobAsset',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Asset>(1, _omitFieldNames ? '' : 'asset', subBuilder: Asset.create)
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobAsset clone() => JobAsset()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobAsset copyWith(void Function(JobAsset) updates) =>
      super.copyWith((message) => updates(message as JobAsset)) as JobAsset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static JobAsset create() => JobAsset._();
  @$core.override
  JobAsset createEmptyInstance() => create();
  static $pb.PbList<JobAsset> createRepeated() => $pb.PbList<JobAsset>();
  @$core.pragma('dart2js:noInline')
  static JobAsset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JobAsset>(create);
  static JobAsset? _defaultInstance;

  @$pb.TagNumber(1)
  Asset get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(Asset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  Asset ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get passId => $_getI64(1);
  @$pb.TagNumber(2)
  set passId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassId() => $_clearField(2);
}

class AttachAssetRequest extends $pb.GeneratedMessage {
  factory AttachAssetRequest({
    $fixnum.Int64? jobId,
    $fixnum.Int64? assetId,
    $fixnum.Int64? passId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (assetId != null) result.assetId = assetId;
    if (passId != null) result.passId = passId;
    return result;
  }

  AttachAssetRequest._();

  factory AttachAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AttachAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachAssetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'assetId')
    ..aInt64(3, _omitFieldNames ? '' : 'passId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachAssetRequest clone() => AttachAssetRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachAssetRequest copyWith(void Function(AttachAssetRequest) updates) =>
      super.copyWith((message) => updates(message as AttachAssetRequest))
          as AttachAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AttachAssetRequest create() => AttachAssetRequest._();
  @$core.override
  AttachAssetRequest createEmptyInstance() => create();
  static $pb.PbList<AttachAssetRequest> createRepeated() =>
      $pb.PbList<AttachAssetRequest>();
  @$core.pragma('dart2js:noInline')
  static AttachAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachAssetRequest>(create);
  static AttachAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get assetId => $_getI64(1);
  @$pb.TagNumber(2)
  set assetId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAssetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get passId => $_getI64(2);
  @$pb.TagNumber(3)
  set passId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassId() => $_clearField(3);
}

class AttachAssetResponse extends $pb.GeneratedMessage {
  factory AttachAssetResponse({
    JobAsset? attachment,
  }) {
    final result = create();
    if (attachment != null) result.attachment = attachment;
    return result;
  }

  AttachAssetResponse._();

  factory AttachAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AttachAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AttachAssetResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<JobAsset>(1, _omitFieldNames ? '' : 'attachment',
        subBuilder: JobAsset.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachAssetResponse clone() => AttachAssetResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AttachAssetResponse copyWith(void Function(AttachAssetResponse) updates) =>
      super.copyWith((message) => updates(message as AttachAssetResponse))
          as AttachAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AttachAssetResponse create() => AttachAssetResponse._();
  @$core.override
  AttachAssetResponse createEmptyInstance() => create();
  static $pb.PbList<AttachAssetResponse> createRepeated() =>
      $pb.PbList<AttachAssetResponse>();
  @$core.pragma('dart2js:noInline')
  static AttachAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AttachAssetResponse>(create);
  static AttachAssetResponse? _defaultInstance;

  @$pb.TagNumber(1)
  JobAsset get attachment => $_getN(0);
  @$pb.TagNumber(1)
  set attachment(JobAsset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAttachment() => $_has(0);
  @$pb.TagNumber(1)
  void clearAttachment() => $_clearField(1);
  @$pb.TagNumber(1)
  JobAsset ensureAttachment() => $_ensure(0);
}

class DetachAssetRequest extends $pb.GeneratedMessage {
  factory DetachAssetRequest({
    $fixnum.Int64? jobId,
    $fixnum.Int64? assetId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (assetId != null) result.assetId = assetId;
    return result;
  }

  DetachAssetRequest._();

  factory DetachAssetRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DetachAssetRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetachAssetRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'assetId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachAssetRequest clone() => DetachAssetRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachAssetRequest copyWith(void Function(DetachAssetRequest) updates) =>
      super.copyWith((message) => updates(message as DetachAssetRequest))
          as DetachAssetRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DetachAssetRequest create() => DetachAssetRequest._();
  @$core.override
  DetachAssetRequest createEmptyInstance() => create();
  static $pb.PbList<DetachAssetRequest> createRepeated() =>
      $pb.PbList<DetachAssetRequest>();
  @$core.pragma('dart2js:noInline')
  static DetachAssetRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetachAssetRequest>(create);
  static DetachAssetRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get assetId => $_getI64(1);
  @$pb.TagNumber(2)
  set assetId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAssetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssetId() => $_clearField(2);
}

class DetachAssetResponse extends $pb.GeneratedMessage {
  factory DetachAssetResponse() => create();

  DetachAssetResponse._();

  factory DetachAssetResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DetachAssetResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DetachAssetResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachAssetResponse clone() => DetachAssetResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DetachAssetResponse copyWith(void Function(DetachAssetResponse) updates) =>
      super.copyWith((message) => updates(message as DetachAssetResponse))
          as DetachAssetResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DetachAssetResponse create() => DetachAssetResponse._();
  @$core.override
  DetachAssetResponse createEmptyInstance() => create();
  static $pb.PbList<DetachAssetResponse> createRepeated() =>
      $pb.PbList<DetachAssetResponse>();
  @$core.pragma('dart2js:noInline')
  static DetachAssetResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DetachAssetResponse>(create);
  static DetachAssetResponse? _defaultInstance;
}

class ListUploadFormatsRequest extends $pb.GeneratedMessage {
  factory ListUploadFormatsRequest() => create();

  ListUploadFormatsRequest._();

  factory ListUploadFormatsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListUploadFormatsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUploadFormatsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUploadFormatsRequest clone() =>
      ListUploadFormatsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUploadFormatsRequest copyWith(
          void Function(ListUploadFormatsRequest) updates) =>
      super.copyWith((message) => updates(message as ListUploadFormatsRequest))
          as ListUploadFormatsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListUploadFormatsRequest create() => ListUploadFormatsRequest._();
  @$core.override
  ListUploadFormatsRequest createEmptyInstance() => create();
  static $pb.PbList<ListUploadFormatsRequest> createRepeated() =>
      $pb.PbList<ListUploadFormatsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListUploadFormatsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUploadFormatsRequest>(create);
  static ListUploadFormatsRequest? _defaultInstance;
}

class ListUploadFormatsResponse extends $pb.GeneratedMessage {
  factory ListUploadFormatsResponse({
    $core.Iterable<UploadFormat>? formats,
    $fixnum.Int64? maxBytes,
  }) {
    final result = create();
    if (formats != null) result.formats.addAll(formats);
    if (maxBytes != null) result.maxBytes = maxBytes;
    return result;
  }

  ListUploadFormatsResponse._();

  factory ListUploadFormatsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListUploadFormatsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListUploadFormatsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..pc<UploadFormat>(1, _omitFieldNames ? '' : 'formats', $pb.PbFieldType.PM,
        subBuilder: UploadFormat.create)
    ..aInt64(2, _omitFieldNames ? '' : 'maxBytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUploadFormatsResponse clone() =>
      ListUploadFormatsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListUploadFormatsResponse copyWith(
          void Function(ListUploadFormatsResponse) updates) =>
      super.copyWith((message) => updates(message as ListUploadFormatsResponse))
          as ListUploadFormatsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListUploadFormatsResponse create() => ListUploadFormatsResponse._();
  @$core.override
  ListUploadFormatsResponse createEmptyInstance() => create();
  static $pb.PbList<ListUploadFormatsResponse> createRepeated() =>
      $pb.PbList<ListUploadFormatsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListUploadFormatsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListUploadFormatsResponse>(create);
  static ListUploadFormatsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UploadFormat> get formats => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get maxBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set maxBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxBytes() => $_clearField(2);
}

/// 받는 자료 한 종류.
class UploadFormat extends $pb.GeneratedMessage {
  factory UploadFormat({
    $core.String? name,
    $core.String? label,
    $core.Iterable<$core.String>? extensions,
    $core.String? rule,
    AssetKind? kind,
    $core.bool? timeOriginRequired,
    $core.Iterable<$core.String>? steps,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (label != null) result.label = label;
    if (extensions != null) result.extensions.addAll(extensions);
    if (rule != null) result.rule = rule;
    if (kind != null) result.kind = kind;
    if (timeOriginRequired != null)
      result.timeOriginRequired = timeOriginRequired;
    if (steps != null) result.steps.addAll(steps);
    return result;
  }

  UploadFormat._();

  factory UploadFormat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UploadFormat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UploadFormat',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..pPS(3, _omitFieldNames ? '' : 'extensions')
    ..aOS(4, _omitFieldNames ? '' : 'rule')
    ..e<AssetKind>(5, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: AssetKind.ASSET_KIND_UNSPECIFIED,
        valueOf: AssetKind.valueOf,
        enumValues: AssetKind.values)
    ..aOB(6, _omitFieldNames ? '' : 'timeOriginRequired')
    ..pPS(7, _omitFieldNames ? '' : 'steps')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadFormat clone() => UploadFormat()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UploadFormat copyWith(void Function(UploadFormat) updates) =>
      super.copyWith((message) => updates(message as UploadFormat))
          as UploadFormat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UploadFormat create() => UploadFormat._();
  @$core.override
  UploadFormat createEmptyInstance() => create();
  static $pb.PbList<UploadFormat> createRepeated() =>
      $pb.PbList<UploadFormat>();
  @$core.pragma('dart2js:noInline')
  static UploadFormat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UploadFormat>(create);
  static UploadFormat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get extensions => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get rule => $_getSZ(3);
  @$pb.TagNumber(4)
  set rule($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRule() => $_has(3);
  @$pb.TagNumber(4)
  void clearRule() => $_clearField(4);

  @$pb.TagNumber(5)
  AssetKind get kind => $_getN(4);
  @$pb.TagNumber(5)
  set kind(AssetKind value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasKind() => $_has(4);
  @$pb.TagNumber(5)
  void clearKind() => $_clearField(5);

  /// metadata.timeOrigin(시간 0의 절대 시각)이 꼭 있어야 하는가. false인 시간 자료도 주면 timeOrigin이 이긴다.
  /// 주지 않으면 파일 시각을 쓴다 — 패널 · 통합 신호 · 포즈는 늘 있고, 영상 · 음성은 휴대폰 · 카메라 원본에만 있어(creation_time,
  /// 기기 시계라 경고와 함께) 없으면 400
  @$pb.TagNumber(6)
  $core.bool get timeOriginRequired => $_getBF(5);
  @$pb.TagNumber(6)
  set timeOriginRequired($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeOriginRequired() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeOriginRequired() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get steps => $_getList(6);
}

/// 코멘트 = 말과 가리키는 곳. job_id · pass_id는 단 화면(녹화 첨부 작업), 무엇에 단 것인지는 targets.
class Comment extends $pb.GeneratedMessage {
  factory Comment({
    $fixnum.Int64? commentId,
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.String? body,
    $fixnum.Int64? audioAssetId,
    $fixnum.Int64? videoAssetId,
    $0.ListValue? context,
    $1.Timestamp? startedAt,
    $1.Timestamp? createdAt,
    $1.Timestamp? updatedAt,
    $2.Run? stt,
    $fixnum.Int64? subtitleAssetId,
    $3.Author? createdBy,
    $3.Author? updatedBy,
    $core.Iterable<CommentNote>? notes,
    $core.Iterable<CommentTarget>? targets,
    $fixnum.Int64? parentCommentId,
    $core.int? replyCount,
    $1.Timestamp? deletedAt,
    $core.Iterable<CommentPlacement>? placements,
    $fixnum.Int64? labelValueId,
    CommentOrigin? origin,
    $fixnum.Int64? runId,
    $core.String? externalId,
    $3.Author? author,
    $core.double? confidence,
    $core.Iterable<$core.String>? labelPath,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (body != null) result.body = body;
    if (audioAssetId != null) result.audioAssetId = audioAssetId;
    if (videoAssetId != null) result.videoAssetId = videoAssetId;
    if (context != null) result.context = context;
    if (startedAt != null) result.startedAt = startedAt;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (stt != null) result.stt = stt;
    if (subtitleAssetId != null) result.subtitleAssetId = subtitleAssetId;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (notes != null) result.notes.addAll(notes);
    if (targets != null) result.targets.addAll(targets);
    if (parentCommentId != null) result.parentCommentId = parentCommentId;
    if (replyCount != null) result.replyCount = replyCount;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (placements != null) result.placements.addAll(placements);
    if (labelValueId != null) result.labelValueId = labelValueId;
    if (origin != null) result.origin = origin;
    if (runId != null) result.runId = runId;
    if (externalId != null) result.externalId = externalId;
    if (author != null) result.author = author;
    if (confidence != null) result.confidence = confidence;
    if (labelPath != null) result.labelPath.addAll(labelPath);
    return result;
  }

  Comment._();

  factory Comment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Comment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Comment',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..aInt64(2, _omitFieldNames ? '' : 'jobId')
    ..aInt64(3, _omitFieldNames ? '' : 'passId')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..aInt64(5, _omitFieldNames ? '' : 'audioAssetId')
    ..aInt64(6, _omitFieldNames ? '' : 'videoAssetId')
    ..aOM<$0.ListValue>(7, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$2.Run>(11, _omitFieldNames ? '' : 'stt', subBuilder: $2.Run.create)
    ..aInt64(12, _omitFieldNames ? '' : 'subtitleAssetId')
    ..aOM<$3.Author>(13, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $3.Author.create)
    ..aOM<$3.Author>(14, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $3.Author.create)
    ..pc<CommentNote>(15, _omitFieldNames ? '' : 'notes', $pb.PbFieldType.PM,
        subBuilder: CommentNote.create)
    ..pc<CommentTarget>(
        16, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..aInt64(17, _omitFieldNames ? '' : 'parentCommentId')
    ..a<$core.int>(18, _omitFieldNames ? '' : 'replyCount', $pb.PbFieldType.O3)
    ..aOM<$1.Timestamp>(19, _omitFieldNames ? '' : 'deletedAt',
        subBuilder: $1.Timestamp.create)
    ..pc<CommentPlacement>(
        20, _omitFieldNames ? '' : 'placements', $pb.PbFieldType.PM,
        subBuilder: CommentPlacement.create)
    ..aInt64(21, _omitFieldNames ? '' : 'labelValueId')
    ..e<CommentOrigin>(22, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE,
        defaultOrMaker: CommentOrigin.COMMENT_ORIGIN_UNSPECIFIED,
        valueOf: CommentOrigin.valueOf,
        enumValues: CommentOrigin.values)
    ..aInt64(23, _omitFieldNames ? '' : 'runId')
    ..aOS(24, _omitFieldNames ? '' : 'externalId')
    ..aOM<$3.Author>(25, _omitFieldNames ? '' : 'author',
        subBuilder: $3.Author.create)
    ..a<$core.double>(
        26, _omitFieldNames ? '' : 'confidence', $pb.PbFieldType.OD)
    ..pPS(27, _omitFieldNames ? '' : 'labelPath')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Comment clone() => Comment()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Comment copyWith(void Function(Comment) updates) =>
      super.copyWith((message) => updates(message as Comment)) as Comment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Comment create() => Comment._();
  @$core.override
  Comment createEmptyInstance() => create();
  static $pb.PbList<Comment> createRepeated() => $pb.PbList<Comment>();
  @$core.pragma('dart2js:noInline')
  static Comment getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Comment>(create);
  static Comment? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get jobId => $_getI64(1);
  @$pb.TagNumber(2)
  set jobId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobId() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get passId => $_getI64(2);
  @$pb.TagNumber(3)
  set passId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPassId() => $_has(2);
  @$pb.TagNumber(3)
  void clearPassId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(3);
  @$pb.TagNumber(4)
  set body($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(3);
  @$pb.TagNumber(4)
  void clearBody() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get audioAssetId => $_getI64(4);
  @$pb.TagNumber(5)
  set audioAssetId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAudioAssetId() => $_has(4);
  @$pb.TagNumber(5)
  void clearAudioAssetId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get videoAssetId => $_getI64(5);
  @$pb.TagNumber(6)
  set videoAssetId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasVideoAssetId() => $_has(5);
  @$pb.TagNumber(6)
  void clearVideoAssetId() => $_clearField(6);

  /// 녹화 중(글만이면 쓰는 동안) 보던 페이지 상태의 줄들. 줄마다 {t_ms, screen, job_id?, pass_id?, media?, range?, selected?, view?}
  /// — t_ms(녹화 기준 ms, 첫 줄 0) · screen(quality | pass | multimodal …)은 필수. media = {asset_id, locator}(locator는
  /// Clip source_locator와 같은 규칙), range = {start_ns, end_ns}(작업 시간축), selected = [{clip_id} | {inspection:{table, id}} | {comment_id}],
  /// view = 보여 준 방식. 화면별 screen · selected · view 예시는 설계 §2 "화면별 예(전체)". 서버는 selected · view를 검사하지 않는다.
  @$pb.TagNumber(7)
  $0.ListValue get context => $_getN(6);
  @$pb.TagNumber(7)
  set context($0.ListValue value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasContext() => $_has(6);
  @$pb.TagNumber(7)
  void clearContext() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.ListValue ensureContext() => $_ensure(6);

  @$pb.TagNumber(8)
  $1.Timestamp get startedAt => $_getN(7);
  @$pb.TagNumber(8)
  set startedAt($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStartedAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearStartedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureStartedAt() => $_ensure(7);

  @$pb.TagNumber(9)
  $1.Timestamp get createdAt => $_getN(8);
  @$pb.TagNumber(9)
  set createdAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreatedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensureCreatedAt() => $_ensure(8);

  @$pb.TagNumber(10)
  $1.Timestamp get updatedAt => $_getN(9);
  @$pb.TagNumber(10)
  set updatedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdatedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureUpdatedAt() => $_ensure(9);

  /// 응답 전용: 만들 때 건 STT run(요약 — run_id · tool_id · status · error_message, 자세한 것은 RunService.GetRun). 못 맡겼으면 비어 있다.
  @$pb.TagNumber(11)
  $2.Run get stt => $_getN(10);
  @$pb.TagNumber(11)
  set stt($2.Run value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasStt() => $_has(10);
  @$pb.TagNumber(11)
  void clearStt() => $_clearField(11);
  @$pb.TagNumber(11)
  $2.Run ensureStt() => $_ensure(10);

  @$pb.TagNumber(12)
  $fixnum.Int64 get subtitleAssetId => $_getI64(11);
  @$pb.TagNumber(12)
  set subtitleAssetId($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSubtitleAssetId() => $_has(11);
  @$pb.TagNumber(12)
  void clearSubtitleAssetId() => $_clearField(12);

  @$pb.TagNumber(13)
  $3.Author get createdBy => $_getN(12);
  @$pb.TagNumber(13)
  set createdBy($3.Author value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedBy() => $_has(12);
  @$pb.TagNumber(13)
  void clearCreatedBy() => $_clearField(13);
  @$pb.TagNumber(13)
  $3.Author ensureCreatedBy() => $_ensure(12);

  @$pb.TagNumber(14)
  $3.Author get updatedBy => $_getN(13);
  @$pb.TagNumber(14)
  set updatedBy($3.Author value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedBy() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdatedBy() => $_clearField(14);
  @$pb.TagNumber(14)
  $3.Author ensureUpdatedBy() => $_ensure(13);

  @$pb.TagNumber(15)
  $pb.PbList<CommentNote> get notes => $_getList(14);

  @$pb.TagNumber(16)
  $pb.PbList<CommentTarget> get targets => $_getList(15);

  @$pb.TagNumber(17)
  $fixnum.Int64 get parentCommentId => $_getI64(16);
  @$pb.TagNumber(17)
  set parentCommentId($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(17)
  $core.bool hasParentCommentId() => $_has(16);
  @$pb.TagNumber(17)
  void clearParentCommentId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.int get replyCount => $_getIZ(17);
  @$pb.TagNumber(18)
  set replyCount($core.int value) => $_setSignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasReplyCount() => $_has(17);
  @$pb.TagNumber(18)
  void clearReplyCount() => $_clearField(18);

  @$pb.TagNumber(19)
  $1.Timestamp get deletedAt => $_getN(18);
  @$pb.TagNumber(19)
  set deletedAt($1.Timestamp value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasDeletedAt() => $_has(18);
  @$pb.TagNumber(19)
  void clearDeletedAt() => $_clearField(19);
  @$pb.TagNumber(19)
  $1.Timestamp ensureDeletedAt() => $_ensure(18);

  @$pb.TagNumber(20)
  $pb.PbList<CommentPlacement> get placements => $_getList(19);

  @$pb.TagNumber(21)
  $fixnum.Int64 get labelValueId => $_getI64(20);
  @$pb.TagNumber(21)
  set labelValueId($fixnum.Int64 value) => $_setInt64(20, value);
  @$pb.TagNumber(21)
  $core.bool hasLabelValueId() => $_has(20);
  @$pb.TagNumber(21)
  void clearLabelValueId() => $_clearField(21);

  /// 응답 전용 — 누가 만들었나. AUTO = 도구(오토 태깅)가 만든 것(run_id 있음), 고쳐도 바뀌지 않는다. 사람이 고쳤는지는 updated_by
  @$pb.TagNumber(22)
  CommentOrigin get origin => $_getN(21);
  @$pb.TagNumber(22)
  set origin(CommentOrigin value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasOrigin() => $_has(21);
  @$pb.TagNumber(22)
  void clearOrigin() => $_clearField(22);

  @$pb.TagNumber(23)
  $fixnum.Int64 get runId => $_getI64(22);
  @$pb.TagNumber(23)
  set runId($fixnum.Int64 value) => $_setInt64(22, value);
  @$pb.TagNumber(23)
  $core.bool hasRunId() => $_has(22);
  @$pb.TagNumber(23)
  void clearRunId() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get externalId => $_getSZ(23);
  @$pb.TagNumber(24)
  set externalId($core.String value) => $_setString(23, value);
  @$pb.TagNumber(24)
  $core.bool hasExternalId() => $_has(23);
  @$pb.TagNumber(24)
  void clearExternalId() => $_clearField(24);

  /// 응답 전용 — 화면에 보일 작성자. 지정한 계정, 없으면 created_by와 같다(도구가 만든 것이면 빔). created_by는 늘 실제로 입력한 사람 —
  /// 둘의 account_id가 다르면 대신 남긴 코멘트다.
  @$pb.TagNumber(25)
  $3.Author get author => $_getN(24);
  @$pb.TagNumber(25)
  set author($3.Author value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasAuthor() => $_has(24);
  @$pb.TagNumber(25)
  void clearAuthor() => $_clearField(25);
  @$pb.TagNumber(25)
  $3.Author ensureAuthor() => $_ensure(24);

  /// 응답 전용 — 도구가 처음 낸 결과의 신뢰도 0~1(AUTO만, 도구가 안 주면 없음). 사람이 라벨 · 대상을 고쳐도 그대로라 고친 태그(updated_by)에는 뜻이 없다
  @$pb.TagNumber(26)
  $core.double get confidence => $_getN(25);
  @$pb.TagNumber(26)
  set confidence($core.double value) => $_setDouble(25, value);
  @$pb.TagNumber(26)
  $core.bool hasConfidence() => $_has(25);
  @$pb.TagNumber(26)
  void clearConfidence() => $_clearField(26);

  /// 응답 전용 — label_value_id 라벨의 이름을 맨 위 분류부터 차례로(예: ["용접 판정", "NORMAL"]). 라벨이 없으면 빔. 목록에서 ListLabels 없이 보이려고
  @$pb.TagNumber(27)
  $pb.PbList<$core.String> get labelPath => $_getList(26);
}

/// notes 한 줄. t_ms가 없으면 전체에 대한 글(0은 "녹화 시작 때 쓴 글"이라 다름). end_ms는 stt 줄의 문장 끝.
/// source: typed(사람) · stt(서버가 채움). 보낸 stt 줄이 저장된 stt 줄과 글자 그대로 같지 않으면 서버가 typed로 바꾼다.
class CommentNote extends $pb.GeneratedMessage {
  factory CommentNote({
    $fixnum.Int64? tMs,
    $fixnum.Int64? endMs,
    $core.String? text,
    $core.String? source,
  }) {
    final result = create();
    if (tMs != null) result.tMs = tMs;
    if (endMs != null) result.endMs = endMs;
    if (text != null) result.text = text;
    if (source != null) result.source = source;
    return result;
  }

  CommentNote._();

  factory CommentNote.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommentNote.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentNote',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'tMs')
    ..aInt64(2, _omitFieldNames ? '' : 'endMs')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..aOS(4, _omitFieldNames ? '' : 'source')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentNote clone() => CommentNote()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentNote copyWith(void Function(CommentNote) updates) =>
      super.copyWith((message) => updates(message as CommentNote))
          as CommentNote;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommentNote create() => CommentNote._();
  @$core.override
  CommentNote createEmptyInstance() => create();
  static $pb.PbList<CommentNote> createRepeated() => $pb.PbList<CommentNote>();
  @$core.pragma('dart2js:noInline')
  static CommentNote getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentNote>(create);
  static CommentNote? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get tMs => $_getI64(0);
  @$pb.TagNumber(1)
  set tMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearTMs() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get endMs => $_getI64(1);
  @$pb.TagNumber(2)
  set endMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEndMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get source => $_getSZ(3);
  @$pb.TagNumber(4)
  set source($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSource() => $_has(3);
  @$pb.TagNumber(4)
  void clearSource() => $_clearField(4);
}

enum CommentTarget_Target {
  asset,
  timeline,
  clipId,
  inspection,
  clipRange,
  job,
  passId,
  notSet
}

/// 코멘트가 가리키는 곳 하나. 행 하나로 완결(작업 · 종류 · 위치).
class CommentTarget extends $pb.GeneratedMessage {
  factory CommentTarget({
    AssetRange? asset,
    TimelineRange? timeline,
    $fixnum.Int64? clipId,
    InspectionRef? inspection,
    ClipRange? clipRange,
    $core.bool? job,
    $fixnum.Int64? passId,
    $fixnum.Int64? jobId,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (timeline != null) result.timeline = timeline;
    if (clipId != null) result.clipId = clipId;
    if (inspection != null) result.inspection = inspection;
    if (clipRange != null) result.clipRange = clipRange;
    if (job != null) result.job = job;
    if (passId != null) result.passId = passId;
    if (jobId != null) result.jobId = jobId;
    return result;
  }

  CommentTarget._();

  factory CommentTarget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommentTarget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CommentTarget_Target>
      _CommentTarget_TargetByTag = {
    1: CommentTarget_Target.asset,
    2: CommentTarget_Target.timeline,
    3: CommentTarget_Target.clipId,
    4: CommentTarget_Target.inspection,
    5: CommentTarget_Target.clipRange,
    6: CommentTarget_Target.job,
    7: CommentTarget_Target.passId,
    0: CommentTarget_Target.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentTarget',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4, 5, 6, 7])
    ..aOM<AssetRange>(1, _omitFieldNames ? '' : 'asset',
        subBuilder: AssetRange.create)
    ..aOM<TimelineRange>(2, _omitFieldNames ? '' : 'timeline',
        subBuilder: TimelineRange.create)
    ..aInt64(3, _omitFieldNames ? '' : 'clipId')
    ..aOM<InspectionRef>(4, _omitFieldNames ? '' : 'inspection',
        subBuilder: InspectionRef.create)
    ..aOM<ClipRange>(5, _omitFieldNames ? '' : 'clipRange',
        subBuilder: ClipRange.create)
    ..aOB(6, _omitFieldNames ? '' : 'job')
    ..aInt64(7, _omitFieldNames ? '' : 'passId')
    ..aInt64(10, _omitFieldNames ? '' : 'jobId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentTarget clone() => CommentTarget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentTarget copyWith(void Function(CommentTarget) updates) =>
      super.copyWith((message) => updates(message as CommentTarget))
          as CommentTarget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommentTarget create() => CommentTarget._();
  @$core.override
  CommentTarget createEmptyInstance() => create();
  static $pb.PbList<CommentTarget> createRepeated() =>
      $pb.PbList<CommentTarget>();
  @$core.pragma('dart2js:noInline')
  static CommentTarget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentTarget>(create);
  static CommentTarget? _defaultInstance;

  CommentTarget_Target whichTarget() =>
      _CommentTarget_TargetByTag[$_whichOneof(0)]!;
  void clearTarget() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  AssetRange get asset => $_getN(0);
  @$pb.TagNumber(1)
  set asset(AssetRange value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAsset() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsset() => $_clearField(1);
  @$pb.TagNumber(1)
  AssetRange ensureAsset() => $_ensure(0);

  @$pb.TagNumber(2)
  TimelineRange get timeline => $_getN(1);
  @$pb.TagNumber(2)
  set timeline(TimelineRange value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTimeline() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimeline() => $_clearField(2);
  @$pb.TagNumber(2)
  TimelineRange ensureTimeline() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get clipId => $_getI64(2);
  @$pb.TagNumber(3)
  set clipId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasClipId() => $_has(2);
  @$pb.TagNumber(3)
  void clearClipId() => $_clearField(3);

  @$pb.TagNumber(4)
  InspectionRef get inspection => $_getN(3);
  @$pb.TagNumber(4)
  set inspection(InspectionRef value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasInspection() => $_has(3);
  @$pb.TagNumber(4)
  void clearInspection() => $_clearField(4);
  @$pb.TagNumber(4)
  InspectionRef ensureInspection() => $_ensure(3);

  @$pb.TagNumber(5)
  ClipRange get clipRange => $_getN(4);
  @$pb.TagNumber(5)
  set clipRange(ClipRange value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasClipRange() => $_has(4);
  @$pb.TagNumber(5)
  void clearClipRange() => $_clearField(5);
  @$pb.TagNumber(5)
  ClipRange ensureClipRange() => $_ensure(4);

  @$pb.TagNumber(6)
  $core.bool get job => $_getBF(5);
  @$pb.TagNumber(6)
  set job($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasJob() => $_has(5);
  @$pb.TagNumber(6)
  void clearJob() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get passId => $_getI64(6);
  @$pb.TagNumber(7)
  set passId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPassId() => $_has(6);
  @$pb.TagNumber(7)
  void clearPassId() => $_clearField(7);

  /// 이 대상의 작업. job · pass · timeline · inspection은 필수, clip · clip_range는 서버가 클립에서 채움, asset은 선택
  /// (주면 그 작업의 첨부여야 하고 그 작업에서만 그 자리에 그림, 비우면 에셋이 놓인 모든 곳). pass는 비우면 패스에서 채움.
  @$pb.TagNumber(10)
  $fixnum.Int64 get jobId => $_getI64(7);
  @$pb.TagNumber(10)
  set jobId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(10)
  $core.bool hasJobId() => $_has(7);
  @$pb.TagNumber(10)
  void clearJobId() => $_clearField(10);
}

/// 파일 축 위치. 시간은 start_ns · end_ns(첫 프레임 · 첫 샘플이 0, 시점이면 같음, 시간 없는 파일은 비움), 공간은 locator.
/// locator(0~1 비율 · 좌상단 원점, 쪽은 1부터):
///   영상 · 이미지: {x, y} 점 · {x, y, width, height} 박스(구간 동안 고정)
///   PDF: {page} · {page, x, y} · {page, x, y, width, height} · {page_start, page_end}
///   시계열: {channels: ["current_A"]} 열 · {channels, min, max} 값 구간
///   포인트클라우드: {points: [[x,y,z], …]} · 음성 · 자막: 없음
class AssetRange extends $pb.GeneratedMessage {
  factory AssetRange({
    $fixnum.Int64? assetId,
    $fixnum.Int64? startNs,
    $fixnum.Int64? endNs,
    $0.Struct? locator,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    if (startNs != null) result.startNs = startNs;
    if (endNs != null) result.endNs = endNs;
    if (locator != null) result.locator = locator;
    return result;
  }

  AssetRange._();

  factory AssetRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AssetRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssetRange',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..aInt64(2, _omitFieldNames ? '' : 'startNs')
    ..aInt64(3, _omitFieldNames ? '' : 'endNs')
    ..aOM<$0.Struct>(4, _omitFieldNames ? '' : 'locator',
        subBuilder: $0.Struct.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetRange clone() => AssetRange()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssetRange copyWith(void Function(AssetRange) updates) =>
      super.copyWith((message) => updates(message as AssetRange)) as AssetRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AssetRange create() => AssetRange._();
  @$core.override
  AssetRange createEmptyInstance() => create();
  static $pb.PbList<AssetRange> createRepeated() => $pb.PbList<AssetRange>();
  @$core.pragma('dart2js:noInline')
  static AssetRange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssetRange>(create);
  static AssetRange? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get startNs => $_getI64(1);
  @$pb.TagNumber(2)
  set startNs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartNs() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartNs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get endNs => $_getI64(2);
  @$pb.TagNumber(3)
  set endNs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndNs() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndNs() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Struct get locator => $_getN(3);
  @$pb.TagNumber(4)
  set locator($0.Struct value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocator() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocator() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Struct ensureLocator() => $_ensure(3);
}

class TimelineRange extends $pb.GeneratedMessage {
  factory TimelineRange({
    $fixnum.Int64? startNs,
    $fixnum.Int64? endNs,
  }) {
    final result = create();
    if (startNs != null) result.startNs = startNs;
    if (endNs != null) result.endNs = endNs;
    return result;
  }

  TimelineRange._();

  factory TimelineRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TimelineRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimelineRange',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'startNs')
    ..aInt64(2, _omitFieldNames ? '' : 'endNs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelineRange clone() => TimelineRange()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelineRange copyWith(void Function(TimelineRange) updates) =>
      super.copyWith((message) => updates(message as TimelineRange))
          as TimelineRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TimelineRange create() => TimelineRange._();
  @$core.override
  TimelineRange createEmptyInstance() => create();
  static $pb.PbList<TimelineRange> createRepeated() =>
      $pb.PbList<TimelineRange>();
  @$core.pragma('dart2js:noInline')
  static TimelineRange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TimelineRange>(create);
  static TimelineRange? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get startNs => $_getI64(0);
  @$pb.TagNumber(1)
  set startNs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStartNs() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartNs() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get endNs => $_getI64(1);
  @$pb.TagNumber(2)
  set endNs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEndNs() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndNs() => $_clearField(2);
}

/// 성적서 검사 행 — UpdateReportField와 같은 쌍(Section.table · 행 id).
class InspectionRef extends $pb.GeneratedMessage {
  factory InspectionRef({
    $core.String? table,
    $fixnum.Int64? rowId,
  }) {
    final result = create();
    if (table != null) result.table = table;
    if (rowId != null) result.rowId = rowId;
    return result;
  }

  InspectionRef._();

  factory InspectionRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InspectionRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InspectionRef',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'table')
    ..aInt64(2, _omitFieldNames ? '' : 'rowId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectionRef clone() => InspectionRef()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InspectionRef copyWith(void Function(InspectionRef) updates) =>
      super.copyWith((message) => updates(message as InspectionRef))
          as InspectionRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InspectionRef create() => InspectionRef._();
  @$core.override
  InspectionRef createEmptyInstance() => create();
  static $pb.PbList<InspectionRef> createRepeated() =>
      $pb.PbList<InspectionRef>();
  @$core.pragma('dart2js:noInline')
  static InspectionRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InspectionRef>(create);
  static InspectionRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get table => $_getSZ(0);
  @$pb.TagNumber(1)
  set table($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTable() => $_has(0);
  @$pb.TagNumber(1)
  void clearTable() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get rowId => $_getI64(1);
  @$pb.TagNumber(2)
  set rowId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRowId() => $_has(1);
  @$pb.TagNumber(2)
  void clearRowId() => $_clearField(2);
}

/// 타임라인에서 고른 클립 안의 구간(클립보다 짧아도 됨). 클립 구간 밖이면 InvalidArgument.
/// CommentPlacement는 에셋 대상 구간이 클립에 겹친 자리(타임라인 축). 겹친 부분만, 클립 배속 반영.
class CommentPlacement extends $pb.GeneratedMessage {
  factory CommentPlacement({
    $fixnum.Int64? clipId,
    $fixnum.Int64? trackId,
    $fixnum.Int64? timelineStartNs,
    $fixnum.Int64? timelineEndNs,
  }) {
    final result = create();
    if (clipId != null) result.clipId = clipId;
    if (trackId != null) result.trackId = trackId;
    if (timelineStartNs != null) result.timelineStartNs = timelineStartNs;
    if (timelineEndNs != null) result.timelineEndNs = timelineEndNs;
    return result;
  }

  CommentPlacement._();

  factory CommentPlacement.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommentPlacement.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentPlacement',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clipId')
    ..aInt64(2, _omitFieldNames ? '' : 'trackId')
    ..aInt64(3, _omitFieldNames ? '' : 'timelineStartNs')
    ..aInt64(4, _omitFieldNames ? '' : 'timelineEndNs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentPlacement clone() => CommentPlacement()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentPlacement copyWith(void Function(CommentPlacement) updates) =>
      super.copyWith((message) => updates(message as CommentPlacement))
          as CommentPlacement;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommentPlacement create() => CommentPlacement._();
  @$core.override
  CommentPlacement createEmptyInstance() => create();
  static $pb.PbList<CommentPlacement> createRepeated() =>
      $pb.PbList<CommentPlacement>();
  @$core.pragma('dart2js:noInline')
  static CommentPlacement getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentPlacement>(create);
  static CommentPlacement? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clipId => $_getI64(0);
  @$pb.TagNumber(1)
  set clipId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClipId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClipId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get trackId => $_getI64(1);
  @$pb.TagNumber(2)
  set trackId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTrackId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTrackId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timelineStartNs => $_getI64(2);
  @$pb.TagNumber(3)
  set timelineStartNs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimelineStartNs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimelineStartNs() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get timelineEndNs => $_getI64(3);
  @$pb.TagNumber(4)
  set timelineEndNs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTimelineEndNs() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimelineEndNs() => $_clearField(4);
}

class ClipRange extends $pb.GeneratedMessage {
  factory ClipRange({
    $fixnum.Int64? clipId,
    $fixnum.Int64? timelineStartNs,
    $fixnum.Int64? timelineEndNs,
    $0.Struct? locator,
  }) {
    final result = create();
    if (clipId != null) result.clipId = clipId;
    if (timelineStartNs != null) result.timelineStartNs = timelineStartNs;
    if (timelineEndNs != null) result.timelineEndNs = timelineEndNs;
    if (locator != null) result.locator = locator;
    return result;
  }

  ClipRange._();

  factory ClipRange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClipRange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClipRange',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clipId')
    ..aInt64(2, _omitFieldNames ? '' : 'timelineStartNs')
    ..aInt64(3, _omitFieldNames ? '' : 'timelineEndNs')
    ..aOM<$0.Struct>(4, _omitFieldNames ? '' : 'locator',
        subBuilder: $0.Struct.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipRange clone() => ClipRange()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipRange copyWith(void Function(ClipRange) updates) =>
      super.copyWith((message) => updates(message as ClipRange)) as ClipRange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClipRange create() => ClipRange._();
  @$core.override
  ClipRange createEmptyInstance() => create();
  static $pb.PbList<ClipRange> createRepeated() => $pb.PbList<ClipRange>();
  @$core.pragma('dart2js:noInline')
  static ClipRange getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClipRange>(create);
  static ClipRange? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clipId => $_getI64(0);
  @$pb.TagNumber(1)
  set clipId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClipId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClipId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get timelineStartNs => $_getI64(1);
  @$pb.TagNumber(2)
  set timelineStartNs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTimelineStartNs() => $_has(1);
  @$pb.TagNumber(2)
  void clearTimelineStartNs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get timelineEndNs => $_getI64(2);
  @$pb.TagNumber(3)
  set timelineEndNs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimelineEndNs() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimelineEndNs() => $_clearField(3);

  @$pb.TagNumber(4)
  $0.Struct get locator => $_getN(3);
  @$pb.TagNumber(4)
  set locator($0.Struct value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocator() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocator() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Struct ensureLocator() => $_ensure(3);
}

class CreateCommentRequest extends $pb.GeneratedMessage {
  factory CreateCommentRequest({
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.String? body,
    $fixnum.Int64? audioAssetId,
    $fixnum.Int64? videoAssetId,
    $0.ListValue? context,
    $1.Timestamp? startedAt,
    $core.Iterable<CommentNote>? notes,
    $core.Iterable<CommentTarget>? targets,
    $fixnum.Int64? parentCommentId,
    $fixnum.Int64? labelValueId,
    $fixnum.Int64? authorAccountId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (body != null) result.body = body;
    if (audioAssetId != null) result.audioAssetId = audioAssetId;
    if (videoAssetId != null) result.videoAssetId = videoAssetId;
    if (context != null) result.context = context;
    if (startedAt != null) result.startedAt = startedAt;
    if (notes != null) result.notes.addAll(notes);
    if (targets != null) result.targets.addAll(targets);
    if (parentCommentId != null) result.parentCommentId = parentCommentId;
    if (labelValueId != null) result.labelValueId = labelValueId;
    if (authorAccountId != null) result.authorAccountId = authorAccountId;
    return result;
  }

  CreateCommentRequest._();

  factory CreateCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCommentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..aOS(3, _omitFieldNames ? '' : 'body')
    ..aInt64(4, _omitFieldNames ? '' : 'audioAssetId')
    ..aInt64(5, _omitFieldNames ? '' : 'videoAssetId')
    ..aOM<$0.ListValue>(6, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..pc<CommentNote>(8, _omitFieldNames ? '' : 'notes', $pb.PbFieldType.PM,
        subBuilder: CommentNote.create)
    ..pc<CommentTarget>(9, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..aInt64(10, _omitFieldNames ? '' : 'parentCommentId')
    ..aInt64(11, _omitFieldNames ? '' : 'labelValueId')
    ..aInt64(12, _omitFieldNames ? '' : 'authorAccountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentRequest clone() =>
      CreateCommentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentRequest copyWith(void Function(CreateCommentRequest) updates) =>
      super.copyWith((message) => updates(message as CreateCommentRequest))
          as CreateCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateCommentRequest create() => CreateCommentRequest._();
  @$core.override
  CreateCommentRequest createEmptyInstance() => create();
  static $pb.PbList<CreateCommentRequest> createRepeated() =>
      $pb.PbList<CreateCommentRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCommentRequest>(create);
  static CreateCommentRequest? _defaultInstance;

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
  $core.String get body => $_getSZ(2);
  @$pb.TagNumber(3)
  set body($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBody() => $_has(2);
  @$pb.TagNumber(3)
  void clearBody() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get audioAssetId => $_getI64(3);
  @$pb.TagNumber(4)
  set audioAssetId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAudioAssetId() => $_has(3);
  @$pb.TagNumber(4)
  void clearAudioAssetId() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get videoAssetId => $_getI64(4);
  @$pb.TagNumber(5)
  set videoAssetId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVideoAssetId() => $_has(4);
  @$pb.TagNumber(5)
  void clearVideoAssetId() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.ListValue get context => $_getN(5);
  @$pb.TagNumber(6)
  set context($0.ListValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasContext() => $_has(5);
  @$pb.TagNumber(6)
  void clearContext() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.ListValue ensureContext() => $_ensure(5);

  @$pb.TagNumber(7)
  $1.Timestamp get startedAt => $_getN(6);
  @$pb.TagNumber(7)
  set startedAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasStartedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearStartedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureStartedAt() => $_ensure(6);

  @$pb.TagNumber(8)
  $pb.PbList<CommentNote> get notes => $_getList(7);

  @$pb.TagNumber(9)
  $pb.PbList<CommentTarget> get targets => $_getList(8);

  @$pb.TagNumber(10)
  $fixnum.Int64 get parentCommentId => $_getI64(9);
  @$pb.TagNumber(10)
  set parentCommentId($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasParentCommentId() => $_has(9);
  @$pb.TagNumber(10)
  void clearParentCommentId() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get labelValueId => $_getI64(10);
  @$pb.TagNumber(11)
  set labelValueId($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasLabelValueId() => $_has(10);
  @$pb.TagNumber(11)
  void clearLabelValueId() => $_clearField(11);

  /// 작성자로 지정할 계정(AuthService.ListAssignableAuthors). 0이나 내 계정이면 내가 작성자. 다른 계정이면 권한 comment.author가 필요(없으면 PermissionDenied).
  @$pb.TagNumber(12)
  $fixnum.Int64 get authorAccountId => $_getI64(11);
  @$pb.TagNumber(12)
  set authorAccountId($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAuthorAccountId() => $_has(11);
  @$pb.TagNumber(12)
  void clearAuthorAccountId() => $_clearField(12);
}

class CreateCommentResponse extends $pb.GeneratedMessage {
  factory CreateCommentResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  CreateCommentResponse._();

  factory CreateCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateCommentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentResponse clone() =>
      CreateCommentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateCommentResponse copyWith(
          void Function(CreateCommentResponse) updates) =>
      super.copyWith((message) => updates(message as CreateCommentResponse))
          as CreateCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateCommentResponse create() => CreateCommentResponse._();
  @$core.override
  CreateCommentResponse createEmptyInstance() => create();
  static $pb.PbList<CreateCommentResponse> createRepeated() =>
      $pb.PbList<CreateCommentResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateCommentResponse>(create);
  static CreateCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Comment get comment => $_getN(0);
  @$pb.TagNumber(1)
  set comment(Comment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasComment() => $_has(0);
  @$pb.TagNumber(1)
  void clearComment() => $_clearField(1);
  @$pb.TagNumber(1)
  Comment ensureComment() => $_ensure(0);
}

class UpdateCommentRequest extends $pb.GeneratedMessage {
  factory UpdateCommentRequest({
    $fixnum.Int64? commentId,
    $core.String? body,
    $core.Iterable<CommentNote>? notes,
    $core.Iterable<CommentTarget>? targets,
    $fixnum.Int64? labelValueId,
    $0.ListValue? context,
    $4.FieldMask? updateMask,
    $fixnum.Int64? authorAccountId,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (body != null) result.body = body;
    if (notes != null) result.notes.addAll(notes);
    if (targets != null) result.targets.addAll(targets);
    if (labelValueId != null) result.labelValueId = labelValueId;
    if (context != null) result.context = context;
    if (updateMask != null) result.updateMask = updateMask;
    if (authorAccountId != null) result.authorAccountId = authorAccountId;
    return result;
  }

  UpdateCommentRequest._();

  factory UpdateCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateCommentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..aOS(2, _omitFieldNames ? '' : 'body')
    ..pc<CommentNote>(3, _omitFieldNames ? '' : 'notes', $pb.PbFieldType.PM,
        subBuilder: CommentNote.create)
    ..pc<CommentTarget>(4, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..aInt64(5, _omitFieldNames ? '' : 'labelValueId')
    ..aOM<$0.ListValue>(6, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$4.FieldMask>(7, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..aInt64(8, _omitFieldNames ? '' : 'authorAccountId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCommentRequest clone() =>
      UpdateCommentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCommentRequest copyWith(void Function(UpdateCommentRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateCommentRequest))
          as UpdateCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateCommentRequest create() => UpdateCommentRequest._();
  @$core.override
  UpdateCommentRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateCommentRequest> createRepeated() =>
      $pb.PbList<UpdateCommentRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateCommentRequest>(create);
  static UpdateCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get body => $_getSZ(1);
  @$pb.TagNumber(2)
  set body($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBody() => $_has(1);
  @$pb.TagNumber(2)
  void clearBody() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<CommentNote> get notes => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<CommentTarget> get targets => $_getList(3);

  @$pb.TagNumber(5)
  $fixnum.Int64 get labelValueId => $_getI64(4);
  @$pb.TagNumber(5)
  set labelValueId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLabelValueId() => $_has(4);
  @$pb.TagNumber(5)
  void clearLabelValueId() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.ListValue get context => $_getN(5);
  @$pb.TagNumber(6)
  set context($0.ListValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasContext() => $_has(5);
  @$pb.TagNumber(6)
  void clearContext() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.ListValue ensureContext() => $_ensure(5);

  @$pb.TagNumber(7)
  $4.FieldMask get updateMask => $_getN(6);
  @$pb.TagNumber(7)
  set updateMask($4.FieldMask value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdateMask() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdateMask() => $_clearField(7);
  @$pb.TagNumber(7)
  $4.FieldMask ensureUpdateMask() => $_ensure(6);

  @$pb.TagNumber(8)
  $fixnum.Int64 get authorAccountId => $_getI64(7);
  @$pb.TagNumber(8)
  set authorAccountId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthorAccountId() => $_has(7);
  @$pb.TagNumber(8)
  void clearAuthorAccountId() => $_clearField(8);
}

class UpdateCommentResponse extends $pb.GeneratedMessage {
  factory UpdateCommentResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  UpdateCommentResponse._();

  factory UpdateCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateCommentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCommentResponse clone() =>
      UpdateCommentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateCommentResponse copyWith(
          void Function(UpdateCommentResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateCommentResponse))
          as UpdateCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateCommentResponse create() => UpdateCommentResponse._();
  @$core.override
  UpdateCommentResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateCommentResponse> createRepeated() =>
      $pb.PbList<UpdateCommentResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateCommentResponse>(create);
  static UpdateCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Comment get comment => $_getN(0);
  @$pb.TagNumber(1)
  set comment(Comment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasComment() => $_has(0);
  @$pb.TagNumber(1)
  void clearComment() => $_clearField(1);
  @$pb.TagNumber(1)
  Comment ensureComment() => $_ensure(0);
}

/// 조건은 모두 AND. 모두 비면 전체 코멘트(코멘트 관리 화면).
class GetCommentRequest extends $pb.GeneratedMessage {
  factory GetCommentRequest({
    $fixnum.Int64? commentId,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    return result;
  }

  GetCommentRequest._();

  factory GetCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCommentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCommentRequest clone() => GetCommentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCommentRequest copyWith(void Function(GetCommentRequest) updates) =>
      super.copyWith((message) => updates(message as GetCommentRequest))
          as GetCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCommentRequest create() => GetCommentRequest._();
  @$core.override
  GetCommentRequest createEmptyInstance() => create();
  static $pb.PbList<GetCommentRequest> createRepeated() =>
      $pb.PbList<GetCommentRequest>();
  @$core.pragma('dart2js:noInline')
  static GetCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCommentRequest>(create);
  static GetCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);
}

class GetCommentResponse extends $pb.GeneratedMessage {
  factory GetCommentResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  GetCommentResponse._();

  factory GetCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetCommentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCommentResponse clone() => GetCommentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetCommentResponse copyWith(void Function(GetCommentResponse) updates) =>
      super.copyWith((message) => updates(message as GetCommentResponse))
          as GetCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetCommentResponse create() => GetCommentResponse._();
  @$core.override
  GetCommentResponse createEmptyInstance() => create();
  static $pb.PbList<GetCommentResponse> createRepeated() =>
      $pb.PbList<GetCommentResponse>();
  @$core.pragma('dart2js:noInline')
  static GetCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetCommentResponse>(create);
  static GetCommentResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Comment get comment => $_getN(0);
  @$pb.TagNumber(1)
  set comment(Comment value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasComment() => $_has(0);
  @$pb.TagNumber(1)
  void clearComment() => $_clearField(1);
  @$pb.TagNumber(1)
  Comment ensureComment() => $_ensure(0);
}

class ListCommentsRequest extends $pb.GeneratedMessage {
  factory ListCommentsRequest({
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $fixnum.Int64? assetId,
    $core.int? pageSize,
    $core.String? pageToken,
    $fixnum.Int64? commentId,
    $fixnum.Int64? clipId,
    InspectionRef? inspection,
    $fixnum.Int64? assetStartNs,
    $fixnum.Int64? assetEndNs,
    $core.bool? onTimeline,
    $core.bool? includePlacements,
    $core.bool? includePending,
    $core.bool? relationsOnly,
    $core.Iterable<$fixnum.Int64>? labelValueIds,
    CommentOrigin? origin,
    $core.String? bodyQuery,
    $core.String? authorQuery,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (assetId != null) result.assetId = assetId;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (commentId != null) result.commentId = commentId;
    if (clipId != null) result.clipId = clipId;
    if (inspection != null) result.inspection = inspection;
    if (assetStartNs != null) result.assetStartNs = assetStartNs;
    if (assetEndNs != null) result.assetEndNs = assetEndNs;
    if (onTimeline != null) result.onTimeline = onTimeline;
    if (includePlacements != null) result.includePlacements = includePlacements;
    if (includePending != null) result.includePending = includePending;
    if (relationsOnly != null) result.relationsOnly = relationsOnly;
    if (labelValueIds != null) result.labelValueIds.addAll(labelValueIds);
    if (origin != null) result.origin = origin;
    if (bodyQuery != null) result.bodyQuery = bodyQuery;
    if (authorQuery != null) result.authorQuery = authorQuery;
    return result;
  }

  ListCommentsRequest._();

  factory ListCommentsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCommentsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommentsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..aInt64(3, _omitFieldNames ? '' : 'assetId')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(5, _omitFieldNames ? '' : 'pageToken')
    ..aInt64(6, _omitFieldNames ? '' : 'commentId')
    ..aInt64(7, _omitFieldNames ? '' : 'clipId')
    ..aOM<InspectionRef>(8, _omitFieldNames ? '' : 'inspection',
        subBuilder: InspectionRef.create)
    ..aInt64(9, _omitFieldNames ? '' : 'assetStartNs')
    ..aInt64(10, _omitFieldNames ? '' : 'assetEndNs')
    ..aOB(11, _omitFieldNames ? '' : 'onTimeline')
    ..aOB(12, _omitFieldNames ? '' : 'includePlacements')
    ..aOB(13, _omitFieldNames ? '' : 'includePending')
    ..aOB(14, _omitFieldNames ? '' : 'relationsOnly')
    ..p<$fixnum.Int64>(
        15, _omitFieldNames ? '' : 'labelValueIds', $pb.PbFieldType.K6)
    ..e<CommentOrigin>(16, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE,
        defaultOrMaker: CommentOrigin.COMMENT_ORIGIN_UNSPECIFIED,
        valueOf: CommentOrigin.valueOf,
        enumValues: CommentOrigin.values)
    ..aOS(17, _omitFieldNames ? '' : 'bodyQuery')
    ..aOS(18, _omitFieldNames ? '' : 'authorQuery')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsRequest clone() => ListCommentsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsRequest copyWith(void Function(ListCommentsRequest) updates) =>
      super.copyWith((message) => updates(message as ListCommentsRequest))
          as ListCommentsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCommentsRequest create() => ListCommentsRequest._();
  @$core.override
  ListCommentsRequest createEmptyInstance() => create();
  static $pb.PbList<ListCommentsRequest> createRepeated() =>
      $pb.PbList<ListCommentsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListCommentsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentsRequest>(create);
  static ListCommentsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  /// job_id와 함께 — 그 패스 화면에서 단 것 + 대상이 그 패스에 드는 것(pass 대상, 위치가 패스 구간에 걸친 클립 · 타임라인 대상,
  /// 그 패스로 첨부된 에셋 대상)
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

  @$pb.TagNumber(4)
  $core.int get pageSize => $_getIZ(3);
  @$pb.TagNumber(4)
  set pageSize($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageSize() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get pageToken => $_getSZ(4);
  @$pb.TagNumber(5)
  set pageToken($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPageToken() => $_has(4);
  @$pb.TagNumber(5)
  void clearPageToken() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get commentId => $_getI64(5);
  @$pb.TagNumber(6)
  set commentId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCommentId() => $_has(5);
  @$pb.TagNumber(6)
  void clearCommentId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get clipId => $_getI64(6);
  @$pb.TagNumber(7)
  set clipId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasClipId() => $_has(6);
  @$pb.TagNumber(7)
  void clearClipId() => $_clearField(7);

  @$pb.TagNumber(8)
  InspectionRef get inspection => $_getN(7);
  @$pb.TagNumber(8)
  set inspection(InspectionRef value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasInspection() => $_has(7);
  @$pb.TagNumber(8)
  void clearInspection() => $_clearField(8);
  @$pb.TagNumber(8)
  InspectionRef ensureInspection() => $_ensure(7);

  @$pb.TagNumber(9)
  $fixnum.Int64 get assetStartNs => $_getI64(8);
  @$pb.TagNumber(9)
  set assetStartNs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasAssetStartNs() => $_has(8);
  @$pb.TagNumber(9)
  void clearAssetStartNs() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get assetEndNs => $_getI64(9);
  @$pb.TagNumber(10)
  set assetEndNs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAssetEndNs() => $_has(9);
  @$pb.TagNumber(10)
  void clearAssetEndNs() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.bool get onTimeline => $_getBF(10);
  @$pb.TagNumber(11)
  set onTimeline($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasOnTimeline() => $_has(10);
  @$pb.TagNumber(11)
  void clearOnTimeline() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.bool get includePlacements => $_getBF(11);
  @$pb.TagNumber(12)
  set includePlacements($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasIncludePlacements() => $_has(11);
  @$pb.TagNumber(12)
  void clearIncludePlacements() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get includePending => $_getBF(12);
  @$pb.TagNumber(13)
  set includePending($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasIncludePending() => $_has(12);
  @$pb.TagNumber(13)
  void clearIncludePending() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.bool get relationsOnly => $_getBF(13);
  @$pb.TagNumber(14)
  set relationsOnly($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRelationsOnly() => $_has(13);
  @$pb.TagNumber(14)
  void clearRelationsOnly() => $_clearField(14);

  /// 이 라벨들이나 그 아래 라벨이 달린 것만(태그 트랙 = 판단 묶음 context · reasoning · action · result의 맨 위 id들). 비면 거르지 않음
  @$pb.TagNumber(15)
  $pb.PbList<$fixnum.Int64> get labelValueIds => $_getList(14);

  @$pb.TagNumber(16)
  CommentOrigin get origin => $_getN(15);
  @$pb.TagNumber(16)
  set origin(CommentOrigin value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasOrigin() => $_has(15);
  @$pb.TagNumber(16)
  void clearOrigin() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get bodyQuery => $_getSZ(16);
  @$pb.TagNumber(17)
  set bodyQuery($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasBodyQuery() => $_has(16);
  @$pb.TagNumber(17)
  void clearBodyQuery() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get authorQuery => $_getSZ(17);
  @$pb.TagNumber(18)
  set authorQuery($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasAuthorQuery() => $_has(17);
  @$pb.TagNumber(18)
  void clearAuthorQuery() => $_clearField(18);
}

class ListCommentsResponse extends $pb.GeneratedMessage {
  factory ListCommentsResponse({
    $core.Iterable<Comment>? comments,
    $core.String? nextPageToken,
    $core.int? totalCount,
  }) {
    final result = create();
    if (comments != null) result.comments.addAll(comments);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    return result;
  }

  ListCommentsResponse._();

  factory ListCommentsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCommentsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommentsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..pc<Comment>(1, _omitFieldNames ? '' : 'comments', $pb.PbFieldType.PM,
        subBuilder: Comment.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsResponse clone() =>
      ListCommentsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommentsResponse copyWith(void Function(ListCommentsResponse) updates) =>
      super.copyWith((message) => updates(message as ListCommentsResponse))
          as ListCommentsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCommentsResponse create() => ListCommentsResponse._();
  @$core.override
  ListCommentsResponse createEmptyInstance() => create();
  static $pb.PbList<ListCommentsResponse> createRepeated() =>
      $pb.PbList<ListCommentsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListCommentsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommentsResponse>(create);
  static ListCommentsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Comment> get comments => $_getList(0);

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

class DeleteCommentRequest extends $pb.GeneratedMessage {
  factory DeleteCommentRequest({
    $fixnum.Int64? commentId,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    return result;
  }

  DeleteCommentRequest._();

  factory DeleteCommentRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteCommentRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCommentRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentRequest clone() =>
      DeleteCommentRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentRequest copyWith(void Function(DeleteCommentRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteCommentRequest))
          as DeleteCommentRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteCommentRequest create() => DeleteCommentRequest._();
  @$core.override
  DeleteCommentRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteCommentRequest> createRepeated() =>
      $pb.PbList<DeleteCommentRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCommentRequest>(create);
  static DeleteCommentRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);
}

class DeleteCommentResponse extends $pb.GeneratedMessage {
  factory DeleteCommentResponse() => create();

  DeleteCommentResponse._();

  factory DeleteCommentResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteCommentResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteCommentResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.asset.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentResponse clone() =>
      DeleteCommentResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteCommentResponse copyWith(
          void Function(DeleteCommentResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteCommentResponse))
          as DeleteCommentResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteCommentResponse create() => DeleteCommentResponse._();
  @$core.override
  DeleteCommentResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteCommentResponse> createRepeated() =>
      $pb.PbList<DeleteCommentResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteCommentResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteCommentResponse>(create);
  static DeleteCommentResponse? _defaultInstance;
}

class AssetServiceApi {
  final $pb.RpcClient _client;

  AssetServiceApi(this._client);

  /// 외부 source URL(fileservice://...)에서 서버가 바이트를 가져와 Asset으로 등록한다.
  /// 미구현(UNIMPLEMENTED) — 허용 주소 규칙(SSRF 방지)과 함께 업로드 경로를 설계할 때 만든다.
  $async.Future<ImportAssetFromSourceResponse> importAssetFromSource(
          $pb.ClientContext? ctx, ImportAssetFromSourceRequest request) =>
      _client.invoke<ImportAssetFromSourceResponse>(ctx, 'AssetService',
          'ImportAssetFromSource', request, ImportAssetFromSourceResponse());

  /// Asset 목록(페이지 · kind · 부모 · 작업 필터). 작업의 첨부 목록은 job.job_id로(pass_ids에 패스).
  $async.Future<ListAssetsResponse> listAssets(
          $pb.ClientContext? ctx, ListAssetsRequest request) =>
      _client.invoke<ListAssetsResponse>(
          ctx, 'AssetService', 'ListAssets', request, ListAssetsResponse());
  $async.Future<GetAssetResponse> getAsset(
          $pb.ClientContext? ctx, GetAssetRequest request) =>
      _client.invoke<GetAssetResponse>(
          ctx, 'AssetService', 'GetAsset', request, GetAssetResponse());

  /// 사람이 정하는 칸을 고친다(update_mask: subject, situation, recorded_at, data_type_id, parent_asset_id). 글은 빈 글로 보내면 지운다. 파일 · 종류는 못 고친다.
  /// parent_asset_id: 도구 파생이면 FailedPrecondition, 고리면 InvalidArgument. 정하면 이 Asset과 후손을 부모가 붙은 작업들에 붙인다(해제는 첨부 그대로).
  /// recorded_at(기록 시작 시각 — 틀린 촬영 시각 · timeOrigin 바로잡기): 표준화본도 같은 만큼 옮기고, 그 자료의 자동 배치 클립 중
  /// 사람이 손대지 않은 것(옮기거나 고치거나 라벨 · 설명 · 관계를 붙이지 않은 것)을 지운 뒤 후처리를 다시 걸어 새 시각으로 놓는다
  /// (replace_run_id). 사람이 손댄 클립은 그대로 둔다. 비울 수는 없다.
  $async.Future<UpdateAssetResponse> updateAsset(
          $pb.ClientContext? ctx, UpdateAssetRequest request) =>
      _client.invoke<UpdateAssetResponse>(
          ctx, 'AssetService', 'UpdateAsset', request, UpdateAssetResponse());

  /// 후처리(파일 처리와, 아직 놓지 않은 첨부의 자동 배치)를 다시 건다. 이미 기다리거나 도는 중이면 새로 걸지 않고 그 실행 번호를 준다.
  /// 재시도는 도구 번호를 찾아 StartRun하지 말고 이것을 쓴다. 진행은 Asset.postprocess 또는 ToolService.GetRun(run_id)로 본다.
  $async.Future<RetryPostprocessResponse> retryPostprocess(
          $pb.ClientContext? ctx, RetryPostprocessRequest request) =>
      _client.invoke<RetryPostprocessResponse>(ctx, 'AssetService',
          'RetryPostprocess', request, RetryPostprocessResponse());

  /// 행과 저장된 파일을 실제로 지운다(되돌릴 수 없음).
  /// 첨부(job_asset)·파생 부모(다른 Asset의 parent_asset_id)·성적서 원본으로 쓰이는 Asset은 FailedPrecondition.
  $async.Future<DeleteAssetResponse> deleteAsset(
          $pb.ClientContext? ctx, DeleteAssetRequest request) =>
      _client.invoke<DeleteAssetResponse>(
          ctx, 'AssetService', 'DeleteAsset', request, DeleteAssetResponse());

  /// 내용(sha256)이 같은 Asset 묶음 목록. 중복은 등록을 막지 않고 여기서 확인해 사람이 정리한다.
  /// 묶음마다 합칠 수 있는지(mergeable)를 서버가 판정한다 — 화면이 같은 조건을 따로 들고 있지 않게.
  /// 기본은 사본마다 기록 시각이 다른 묶음(예시 사본)과 정리한 묶음을 뺀다. 정리한 묶음이라도 그 뒤 새 사본이 들어오면 다시 뜬다.
  $async.Future<ListDuplicateAssetsResponse> listDuplicateAssets(
          $pb.ClientContext? ctx, ListDuplicateAssetsRequest request) =>
      _client.invoke<ListDuplicateAssetsResponse>(ctx, 'AssetService',
          'ListDuplicateAssets', request, ListDuplicateAssetsResponse());

  /// 중복 묶음을 "그대로 둔다"고 기록한다(합치지 않음). 같은 sha256의 결정이 있으면 덮어쓴다.
  /// member_asset_ids가 지금 묶음의 사본과 다르면(그사이 새 사본이 들어왔거나 지워졌으면) FailedPrecondition — 다시 보고 결정한다.
  /// 묶음이 없으면(사본이 하나 이하) NotFound, keep_asset_id가 사본이 아니면 InvalidArgument.
  $async.Future<ResolveDuplicateGroupResponse> resolveDuplicateGroup(
          $pb.ClientContext? ctx, ResolveDuplicateGroupRequest request) =>
      _client.invoke<ResolveDuplicateGroupResponse>(ctx, 'AssetService',
          'ResolveDuplicateGroup', request, ResolveDuplicateGroupResponse());

  /// 같은 내용의 사본 여럿을 하나(keep)로 합친다. 첨부·클립·파생·성적서·도구 실행 참조를 keep으로 옮기고 사본 행을 지운다.
  /// 사본의 파일도 지운다(되돌릴 수 없음). dry_run이면 바꾸지 않고 옮겨질 수만 센다.
  /// 합칠 조건(ListDuplicateAssets의 mergeable과 같은 판정)이 안 맞으면 FailedPrecondition, 없는 번호면 NotFound.
  /// 성공하면 묶음의 결정이 MERGED(기준 keep)가 된다 — 같은 내용이 또 들어오면 그 사본만 새로 뜬다.
  $async.Future<MergeAssetsResponse> mergeAssets(
          $pb.ClientContext? ctx, MergeAssetsRequest request) =>
      _client.invoke<MergeAssetsResponse>(
          ctx, 'AssetService', 'MergeAssets', request, MergeAssetsResponse());

  /// 화면 업로드(POST /assets, multipart)가 받는 자료 형식. 서버는 파일 내용으로 종류를 정한다 — 확장자는 파일 선택 창에
  /// 쓸 안내 값이다. 표에 없는 파일도 올릴 수 있고(종류 미지정으로 등록만), 실행 파일은 거절한다.
  $async.Future<ListUploadFormatsResponse> listUploadFormats(
          $pb.ClientContext? ctx, ListUploadFormatsRequest request) =>
      _client.invoke<ListUploadFormatsResponse>(ctx, 'AssetService',
          'ListUploadFormats', request, ListUploadFormatsResponse());

  /// 첨부(job_asset) — "이 작업의 자료인가". Clip으로 놓으면 서버가 자동 첨부하므로, 이 RPC는
  /// 타임라인에 놓지 않고 작업 자료로만 둘 때(PDF 등)와 패스를 고칠 때 쓴다.
  /// 첨부. 이미 첨부돼 있으면 pass_id만 고친다(upsert).
  /// pass_id가 다른 작업의 패스면 InvalidArgument.
  $async.Future<AttachAssetResponse> attachAsset(
          $pb.ClientContext? ctx, AttachAssetRequest request) =>
      _client.invoke<AttachAssetResponse>(
          ctx, 'AssetService', 'AttachAsset', request, AttachAssetResponse());

  /// Clip이나 매칭된 성적서 세트가 쓰는 첨부면 FailedPrecondition.
  $async.Future<DetachAssetResponse> detachAsset(
          $pb.ClientContext? ctx, DetachAssetRequest request) =>
      _client.invoke<DetachAssetResponse>(
          ctx, 'AssetService', 'DetachAsset', request, DetachAssetResponse());

  /// 코멘트 = 말(notes · 녹음 · 녹화) + 가리키는 곳(targets, 두 개까지). 설계: tacit docs/설계/코멘트 대상 · 스레드 확장 설계.md
  /// 녹화가 있으면(audio_asset_id) 서버가 음성에 STT를 건다(stt_run_id) — 화면은 기다리지 않고 ListComments의 stt로 상태를 본다.
  /// 글도 녹화도 없이 만들 수 있다(녹화 대기 — 녹화 시작 때 만들고 나중에 붙인다). 답글은 parent_comment_id(대상은 InvalidArgument, 라벨은 받음).
  /// InvalidArgument: 영상만 있음, 녹화가 단 작업의 첨부가 아님, 음성 · 영상 종류가 틀림, 녹화가 있는데 context가 비었거나 모양이 틀림,
  ///   대상 셋 이상 · 같은 대상 두 번 · 대상이 그 작업의 것이 아님, 없는 라벨.
  /// STT를 맡기지 못해도(도구 꺼짐 등) 코멘트는 만들고 stt_run_id가 0이다.
  $async.Future<CreateCommentResponse> createComment(
          $pb.ClientContext? ctx, CreateCommentRequest request) =>
      _client.invoke<CreateCommentResponse>(ctx, 'AssetService',
          'CreateComment', request, CreateCommentResponse());

  /// update_mask의 칸만 고친다: notes · targets(통째 바꾸기) · label_value_id · context · author_account_id(권한 comment.author). 마스크가 비면 예전처럼 body만.
  /// 녹화는 고치지 않는다. 답글의 targets는 InvalidArgument(라벨은 받음). 도구가 만든 코멘트(origin AUTO)의 body · notes는 InvalidArgument —
  /// 고칠 수 있는 것은 라벨 · 대상(= 정정), 사람의 말은 답글로.
  $async.Future<UpdateCommentResponse> updateComment(
          $pb.ClientContext? ctx, UpdateCommentRequest request) =>
      _client.invoke<UpdateCommentResponse>(ctx, 'AssetService',
          'UpdateComment', request, UpdateCommentResponse());

  /// 코멘트 한 건(답글 · 녹화 대기 · 지운 코멘트도). 없으면 NotFound. placements는 비어 있다(ListComments include_placements로).
  $async.Future<GetCommentResponse> getComment(
          $pb.ClientContext? ctx, GetCommentRequest request) =>
      _client.invoke<GetCommentResponse>(
          ctx, 'AssetService', 'GetComment', request, GetCommentResponse());

  /// 조건(모두 AND): 작업(단 곳 또는 대상의 작업) · 패스 · 대상(에셋 · 클립 · 검사 행) · 답글(comment_id). 조건이 없으면 전체.
  /// 답글이 아닌 원 코멘트만 준다(답글은 comment_id로, 오래된 것 먼저). 원 코멘트는 최신 먼저. 녹화 대기는 include_pending일 때만.
  $async.Future<ListCommentsResponse> listComments(
          $pb.ClientContext? ctx, ListCommentsRequest request) =>
      _client.invoke<ListCommentsResponse>(
          ctx, 'AssetService', 'ListComments', request, ListCommentsResponse());

  /// 코멘트를 지운다. 답글이 있으면 행을 남기고 deleted_at을 채운 뒤 글 · 녹화 연결을 비운다(답글은 그대로). 녹화 에셋은 남는다.
  /// DeleteAsset · DetachAsset은 코멘트가 쓰는 녹화면 FailedPrecondition이다.
  $async.Future<DeleteCommentResponse> deleteComment(
          $pb.ClientContext? ctx, DeleteCommentRequest request) =>
      _client.invoke<DeleteCommentResponse>(ctx, 'AssetService',
          'DeleteComment', request, DeleteCommentResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
