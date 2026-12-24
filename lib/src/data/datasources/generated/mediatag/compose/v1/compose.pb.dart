// This is a generated file - do not edit.
//
// Generated from mediatag/compose/v1/compose.proto.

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
import '../../../google/protobuf/struct.pb.dart' as $2;
import '../../../google/protobuf/timestamp.pb.dart' as $0;
import '../../asset/v1/asset.pb.dart' as $3;
import '../../auth/v1/auth.pb.dart' as $1;
import 'compose.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'compose.pbenum.dart';

class Timeline extends $pb.GeneratedMessage {
  factory Timeline({
    $fixnum.Int64? jobId,
    $core.String? name,
    $core.String? description,
    $0.Timestamp? createdAt,
    $0.Timestamp? updatedAt,
    $1.Author? createdBy,
    $1.Author? updatedBy,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Timeline._();

  factory Timeline.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Timeline.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Timeline',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.Author>(9, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.Author.create)
    ..aOM<$1.Author>(10, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $1.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timeline clone() => Timeline()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Timeline copyWith(void Function(Timeline) updates) =>
      super.copyWith((message) => updates(message as Timeline)) as Timeline;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Timeline create() => Timeline._();
  @$core.override
  Timeline createEmptyInstance() => create();
  static $pb.PbList<Timeline> createRepeated() => $pb.PbList<Timeline>();
  @$core.pragma('dart2js:noInline')
  static Timeline getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Timeline>(create);
  static Timeline? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(7)
  $0.Timestamp get createdAt => $_getN(3);
  @$pb.TagNumber(7)
  set createdAt($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedAt() => $_has(3);
  @$pb.TagNumber(7)
  void clearCreatedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureCreatedAt() => $_ensure(3);

  @$pb.TagNumber(8)
  $0.Timestamp get updatedAt => $_getN(4);
  @$pb.TagNumber(8)
  set updatedAt($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUpdatedAt() => $_has(4);
  @$pb.TagNumber(8)
  void clearUpdatedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureUpdatedAt() => $_ensure(4);

  @$pb.TagNumber(9)
  $1.Author get createdBy => $_getN(5);
  @$pb.TagNumber(9)
  set createdBy($1.Author value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedBy() => $_has(5);
  @$pb.TagNumber(9)
  void clearCreatedBy() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Author ensureCreatedBy() => $_ensure(5);

  @$pb.TagNumber(10)
  $1.Author get updatedBy => $_getN(6);
  @$pb.TagNumber(10)
  set updatedBy($1.Author value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedBy() => $_has(6);
  @$pb.TagNumber(10)
  void clearUpdatedBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Author ensureUpdatedBy() => $_ensure(6);
}

class Track extends $pb.GeneratedMessage {
  factory Track({
    $fixnum.Int64? trackId,
    $fixnum.Int64? jobId,
    $core.String? name,
    $core.int? order,
    $core.bool? visible,
    $0.Timestamp? createdAt,
    $0.Timestamp? updatedAt,
    $1.Author? createdBy,
    $1.Author? updatedBy,
  }) {
    final result = create();
    if (trackId != null) result.trackId = trackId;
    if (jobId != null) result.jobId = jobId;
    if (name != null) result.name = name;
    if (order != null) result.order = order;
    if (visible != null) result.visible = visible;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    return result;
  }

  Track._();

  factory Track.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Track.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Track',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'trackId')
    ..aInt64(2, _omitFieldNames ? '' : 'jobId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'order', $pb.PbFieldType.O3)
    ..aOB(5, _omitFieldNames ? '' : 'visible')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.Author>(8, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.Author.create)
    ..aOM<$1.Author>(9, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $1.Author.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Track clone() => Track()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Track copyWith(void Function(Track) updates) =>
      super.copyWith((message) => updates(message as Track)) as Track;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Track create() => Track._();
  @$core.override
  Track createEmptyInstance() => create();
  static $pb.PbList<Track> createRepeated() => $pb.PbList<Track>();
  @$core.pragma('dart2js:noInline')
  static Track getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Track>(create);
  static Track? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get trackId => $_getI64(0);
  @$pb.TagNumber(1)
  set trackId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTrackId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrackId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get jobId => $_getI64(1);
  @$pb.TagNumber(2)
  set jobId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJobId() => $_has(1);
  @$pb.TagNumber(2)
  void clearJobId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get order => $_getIZ(3);
  @$pb.TagNumber(4)
  set order($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOrder() => $_has(3);
  @$pb.TagNumber(4)
  void clearOrder() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get visible => $_getBF(4);
  @$pb.TagNumber(5)
  set visible($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasVisible() => $_has(4);
  @$pb.TagNumber(5)
  void clearVisible() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Timestamp get createdAt => $_getN(5);
  @$pb.TagNumber(6)
  set createdAt($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureCreatedAt() => $_ensure(5);

  @$pb.TagNumber(7)
  $0.Timestamp get updatedAt => $_getN(6);
  @$pb.TagNumber(7)
  set updatedAt($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureUpdatedAt() => $_ensure(6);

  @$pb.TagNumber(8)
  $1.Author get createdBy => $_getN(7);
  @$pb.TagNumber(8)
  set createdBy($1.Author value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedBy() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedBy() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Author ensureCreatedBy() => $_ensure(7);

  @$pb.TagNumber(9)
  $1.Author get updatedBy => $_getN(8);
  @$pb.TagNumber(9)
  set updatedBy($1.Author value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasUpdatedBy() => $_has(8);
  @$pb.TagNumber(9)
  void clearUpdatedBy() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Author ensureUpdatedBy() => $_ensure(8);
}

class Clip extends $pb.GeneratedMessage {
  factory Clip({
    $fixnum.Int64? clipId,
    $fixnum.Int64? trackId,
    ClipKind? kind,
    $fixnum.Int64? timelineStartNs,
    $fixnum.Int64? timelineEndNs,
    ClipSource? source,
    $fixnum.Int64? labelValueId,
    $core.String? description,
    ClipProvenance? provenance,
    $0.Timestamp? embeddedAt,
    $0.Timestamp? createdAt,
    $0.Timestamp? updatedAt,
    ClipRelation? relation,
    $core.double? value,
    $1.Author? createdBy,
    $1.Author? updatedBy,
    ClipOrigin? origin,
    $fixnum.Int64? sourceClipId,
  }) {
    final result = create();
    if (clipId != null) result.clipId = clipId;
    if (trackId != null) result.trackId = trackId;
    if (kind != null) result.kind = kind;
    if (timelineStartNs != null) result.timelineStartNs = timelineStartNs;
    if (timelineEndNs != null) result.timelineEndNs = timelineEndNs;
    if (source != null) result.source = source;
    if (labelValueId != null) result.labelValueId = labelValueId;
    if (description != null) result.description = description;
    if (provenance != null) result.provenance = provenance;
    if (embeddedAt != null) result.embeddedAt = embeddedAt;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (relation != null) result.relation = relation;
    if (value != null) result.value = value;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (origin != null) result.origin = origin;
    if (sourceClipId != null) result.sourceClipId = sourceClipId;
    return result;
  }

  Clip._();

  factory Clip.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Clip.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Clip',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clipId')
    ..aInt64(2, _omitFieldNames ? '' : 'trackId')
    ..e<ClipKind>(3, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: ClipKind.CLIP_KIND_UNSPECIFIED,
        valueOf: ClipKind.valueOf,
        enumValues: ClipKind.values)
    ..aInt64(4, _omitFieldNames ? '' : 'timelineStartNs')
    ..aInt64(5, _omitFieldNames ? '' : 'timelineEndNs')
    ..aOM<ClipSource>(6, _omitFieldNames ? '' : 'source',
        subBuilder: ClipSource.create)
    ..aInt64(7, _omitFieldNames ? '' : 'labelValueId')
    ..aOS(8, _omitFieldNames ? '' : 'description')
    ..aOM<ClipProvenance>(9, _omitFieldNames ? '' : 'provenance',
        subBuilder: ClipProvenance.create)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'embeddedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(12, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<ClipRelation>(13, _omitFieldNames ? '' : 'relation',
        subBuilder: ClipRelation.create)
    ..a<$core.double>(14, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OD)
    ..aOM<$1.Author>(15, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.Author.create)
    ..aOM<$1.Author>(16, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $1.Author.create)
    ..e<ClipOrigin>(17, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE,
        defaultOrMaker: ClipOrigin.CLIP_ORIGIN_UNSPECIFIED,
        valueOf: ClipOrigin.valueOf,
        enumValues: ClipOrigin.values)
    ..aInt64(18, _omitFieldNames ? '' : 'sourceClipId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Clip clone() => Clip()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Clip copyWith(void Function(Clip) updates) =>
      super.copyWith((message) => updates(message as Clip)) as Clip;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Clip create() => Clip._();
  @$core.override
  Clip createEmptyInstance() => create();
  static $pb.PbList<Clip> createRepeated() => $pb.PbList<Clip>();
  @$core.pragma('dart2js:noInline')
  static Clip getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Clip>(create);
  static Clip? _defaultInstance;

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
  ClipKind get kind => $_getN(2);
  @$pb.TagNumber(3)
  set kind(ClipKind value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKind() => $_has(2);
  @$pb.TagNumber(3)
  void clearKind() => $_clearField(3);

  /// 타임라인 위 구간 [start, end), 필수. kind=tag만 start = end(시점 — 그 순간의 판단·이벤트·측정 표시)를 허용한다. 같은 트랙의 Clip끼리 겹쳐도 된다(화면이 줄을 나눠 그린다). 자동 배치만 겹치지 않게 놓는다
  @$pb.TagNumber(4)
  $fixnum.Int64 get timelineStartNs => $_getI64(3);
  @$pb.TagNumber(4)
  set timelineStartNs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTimelineStartNs() => $_has(3);
  @$pb.TagNumber(4)
  void clearTimelineStartNs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get timelineEndNs => $_getI64(4);
  @$pb.TagNumber(5)
  set timelineEndNs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTimelineEndNs() => $_has(4);
  @$pb.TagNumber(5)
  void clearTimelineEndNs() => $_clearField(5);

  /// 배치 클립(파일 kind)은 필수. kind=tag는 새로 쓰면 InvalidArgument(근거는 source_clip_id — 레거시 태그의 기존 값은 읽기만),
  /// kind=relation이면 비어 있음
  @$pb.TagNumber(6)
  ClipSource get source => $_getN(5);
  @$pb.TagNumber(6)
  set source(ClipSource value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSource() => $_has(5);
  @$pb.TagNumber(6)
  void clearSource() => $_clearField(6);
  @$pb.TagNumber(6)
  ClipSource ensureSource() => $_ensure(5);

  /// kind=tag면 필수. kind=relation이면 관계 종류(선택). 배치 클립에 새로 달면 InvalidArgument(판단은 태그로, 12-08) — 기존 값은 읽기만
  @$pb.TagNumber(7)
  $fixnum.Int64 get labelValueId => $_getI64(6);
  @$pb.TagNumber(7)
  set labelValueId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLabelValueId() => $_has(6);
  @$pb.TagNumber(7)
  void clearLabelValueId() => $_clearField(7);

  /// 배치 클립: 짧은 표시 이름(120자까지). kind=tag: 새로 쓰면 InvalidArgument(판정에 대한 말은 코멘트로) — 레거시 피드백 라벨
  /// (맨 위 좋아요 · 싫어요 · 코멘트) 태그만 받는다
  @$pb.TagNumber(8)
  $core.String get description => $_getSZ(7);
  @$pb.TagNumber(8)
  set description($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDescription() => $_has(7);
  @$pb.TagNumber(8)
  void clearDescription() => $_clearField(8);

  @$pb.TagNumber(9)
  ClipProvenance get provenance => $_getN(8);
  @$pb.TagNumber(9)
  set provenance(ClipProvenance value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasProvenance() => $_has(8);
  @$pb.TagNumber(9)
  void clearProvenance() => $_clearField(9);
  @$pb.TagNumber(9)
  ClipProvenance ensureProvenance() => $_ensure(8);

  @$pb.TagNumber(10)
  $0.Timestamp get embeddedAt => $_getN(9);
  @$pb.TagNumber(10)
  set embeddedAt($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasEmbeddedAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearEmbeddedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureEmbeddedAt() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Timestamp get createdAt => $_getN(10);
  @$pb.TagNumber(11)
  set createdAt($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCreatedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearCreatedAt() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureCreatedAt() => $_ensure(10);

  @$pb.TagNumber(12)
  $0.Timestamp get updatedAt => $_getN(11);
  @$pb.TagNumber(12)
  set updatedAt($0.Timestamp value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasUpdatedAt() => $_has(11);
  @$pb.TagNumber(12)
  void clearUpdatedAt() => $_clearField(12);
  @$pb.TagNumber(12)
  $0.Timestamp ensureUpdatedAt() => $_ensure(11);

  @$pb.TagNumber(13)
  ClipRelation get relation => $_getN(12);
  @$pb.TagNumber(13)
  set relation(ClipRelation value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasRelation() => $_has(12);
  @$pb.TagNumber(13)
  void clearRelation() => $_clearField(13);
  @$pb.TagNumber(13)
  ClipRelation ensureRelation() => $_ensure(12);

  /// 수치. kind=tag만 — 라벨에 unit이 있으면(측정 항목) 필수, 없으면 선택(점수·지표). 단위는 라벨의 unit을 따른다
  /// (예: 라벨 Gap[mm] + 4.2 → 4.2 mm). 그 밖의 kind에 넣으면 InvalidArgument
  @$pb.TagNumber(14)
  $core.double get value => $_getN(13);
  @$pb.TagNumber(14)
  set value($core.double value) => $_setDouble(13, value);
  @$pb.TagNumber(14)
  $core.bool hasValue() => $_has(13);
  @$pb.TagNumber(14)
  void clearValue() => $_clearField(14);

  @$pb.TagNumber(15)
  $1.Author get createdBy => $_getN(14);
  @$pb.TagNumber(15)
  set createdBy($1.Author value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasCreatedBy() => $_has(14);
  @$pb.TagNumber(15)
  void clearCreatedBy() => $_clearField(15);
  @$pb.TagNumber(15)
  $1.Author ensureCreatedBy() => $_ensure(14);

  @$pb.TagNumber(16)
  $1.Author get updatedBy => $_getN(15);
  @$pb.TagNumber(16)
  set updatedBy($1.Author value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasUpdatedBy() => $_has(15);
  @$pb.TagNumber(16)
  void clearUpdatedBy() => $_clearField(16);
  @$pb.TagNumber(16)
  $1.Author ensureUpdatedBy() => $_ensure(15);

  @$pb.TagNumber(17)
  ClipOrigin get origin => $_getN(16);
  @$pb.TagNumber(17)
  set origin(ClipOrigin value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasOrigin() => $_has(16);
  @$pb.TagNumber(17)
  void clearOrigin() => $_clearField(17);

  /// 폐기 예정(12-11) — 레거시 태그 클립용. 태그 코멘트는 근거를 대상(clip · asset)으로 바로 가리킨다.
  /// kind=tag만: 근거 클립(무엇을 보고 판단했나) — 같은 작업의 태그 · 관계가 아닌 클립. 0 = 없음. 근거 클립을 지우면 0이 된다.
  /// 오토 태깅 태그의 근거는 provenance(도구가 받은 클립)
  @$pb.TagNumber(18)
  $fixnum.Int64 get sourceClipId => $_getI64(17);
  @$pb.TagNumber(18)
  set sourceClipId($fixnum.Int64 value) => $_setInt64(17, value);
  @$pb.TagNumber(18)
  $core.bool hasSourceClipId() => $_has(17);
  @$pb.TagNumber(18)
  void clearSourceClipId() => $_clearField(18);
}

/// 관계 클립이 잇는 두 클립. "이 구간(timeline_start_ns~end_ns)에서 from이 to와 관련 있다"는 뜻이다 — 구간은 관계 클립이
/// 스스로 갖는다(from 클립의 구간 전체면 그 값을 그대로 넣는다). 방향이 있고, 대등한 관계는 화면이 방향을 무시한다.
/// 두 클립은 관계 클립과 같은 작업의 것이어야 하고 서로 달라야 한다. 잇는 클립을 지우면 관계 클립도 지워진다.
/// 관계 종류는 Clip.label_value_id(라벨, 선택) — 태그와 같은 라벨 트리를 쓴다. 관계 종류용 맨 위 분류를 LabelService로 하나 만든다.
class ClipRelation extends $pb.GeneratedMessage {
  factory ClipRelation({
    $fixnum.Int64? fromClipId,
    $fixnum.Int64? toClipId,
  }) {
    final result = create();
    if (fromClipId != null) result.fromClipId = fromClipId;
    if (toClipId != null) result.toClipId = toClipId;
    return result;
  }

  ClipRelation._();

  factory ClipRelation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClipRelation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClipRelation',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'fromClipId')
    ..aInt64(2, _omitFieldNames ? '' : 'toClipId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipRelation clone() => ClipRelation()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipRelation copyWith(void Function(ClipRelation) updates) =>
      super.copyWith((message) => updates(message as ClipRelation))
          as ClipRelation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClipRelation create() => ClipRelation._();
  @$core.override
  ClipRelation createEmptyInstance() => create();
  static $pb.PbList<ClipRelation> createRepeated() =>
      $pb.PbList<ClipRelation>();
  @$core.pragma('dart2js:noInline')
  static ClipRelation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClipRelation>(create);
  static ClipRelation? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get fromClipId => $_getI64(0);
  @$pb.TagNumber(1)
  set fromClipId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFromClipId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFromClipId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get toClipId => $_getI64(1);
  @$pb.TagNumber(2)
  set toClipId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToClipId() => $_has(1);
  @$pb.TagNumber(2)
  void clearToClipId() => $_clearField(2);
}

/// 가리키는 Asset과 그 안의 범위. start/end·locator가 모두 비면 Asset 전체.
class ClipSource extends $pb.GeneratedMessage {
  factory ClipSource({
    $fixnum.Int64? assetId,
    $fixnum.Int64? startNs,
    $fixnum.Int64? endNs,
    $2.Struct? locator,
    $fixnum.Int64? assetDurationNs,
    $fixnum.Int64? assetStartTimeNs,
  }) {
    final result = create();
    if (assetId != null) result.assetId = assetId;
    if (startNs != null) result.startNs = startNs;
    if (endNs != null) result.endNs = endNs;
    if (locator != null) result.locator = locator;
    if (assetDurationNs != null) result.assetDurationNs = assetDurationNs;
    if (assetStartTimeNs != null) result.assetStartTimeNs = assetStartTimeNs;
    return result;
  }

  ClipSource._();

  factory ClipSource.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClipSource.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClipSource',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'assetId')
    ..aInt64(2, _omitFieldNames ? '' : 'startNs')
    ..aInt64(3, _omitFieldNames ? '' : 'endNs')
    ..aOM<$2.Struct>(4, _omitFieldNames ? '' : 'locator',
        subBuilder: $2.Struct.create)
    ..aInt64(5, _omitFieldNames ? '' : 'assetDurationNs')
    ..aInt64(6, _omitFieldNames ? '' : 'assetStartTimeNs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipSource clone() => ClipSource()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipSource copyWith(void Function(ClipSource) updates) =>
      super.copyWith((message) => updates(message as ClipSource)) as ClipSource;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClipSource create() => ClipSource._();
  @$core.override
  ClipSource createEmptyInstance() => create();
  static $pb.PbList<ClipSource> createRepeated() => $pb.PbList<ClipSource>();
  @$core.pragma('dart2js:noInline')
  static ClipSource getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClipSource>(create);
  static ClipSource? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get assetId => $_getI64(0);
  @$pb.TagNumber(1)
  set assetId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAssetId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAssetId() => $_clearField(1);

  /// Asset 자신의 시간축(첫 프레임·첫 샘플이 0). 0 ≤ start_ns ≤ end_ns ≤ Asset.duration_ns여야 한다 — 어기면 InvalidArgument.
  /// 끝이 반올림만큼(100ms 이내) 넘으면 서버가 Asset 길이로 맞춘다. 길이를 모르는 Asset은 끝을 검사하지 않는다.
  /// 타임라인 구간과 길이가 달라도 된다 — 다르면 화면이 소스 구간을 타임라인 구간에 맞춰 보인다(배속 = 소스 길이 ÷ 클립 길이).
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

  /// kind별 위치(JSON, 모양은 kind가 정한다 — 다른 모양·다른 kind에 쓰면 InvalidArgument). 2D 좌표는 0~1 비율·좌상단
  /// 원점, 쪽은 1부터.
  ///   pdf:        {"page": N} 한 쪽 · {"page": N, "x","y","width","height"} 그 쪽 안의 박스 ·
  ///               {"page_start": A, "page_end": B} 쪽 범위. 글자·문단을 골라도 그 사각형을 박스로 보낸다
  ///   image:      {"x","y","width","height"}
  ///   pointcloud: {"points": [[x,y,z], ...]}
  /// 영상 속 영역은 locator가 아니라 REGION Clip으로 둔다.
  @$pb.TagNumber(4)
  $2.Struct get locator => $_getN(3);
  @$pb.TagNumber(4)
  set locator($2.Struct value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasLocator() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocator() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Struct ensureLocator() => $_ensure(3);

  /// 아래 둘은 읽기 전용 — 서버가 가리키는 Asset에서 채운다(저장하지 않고, 요청에 넣어도 무시한다). Asset을 따로 찾지 않고도
  /// 재생 위치와 자를 수 있는 한계를 계산할 수 있게 한다.
  /// asset_duration_ns: 소스 전체 길이(Asset.duration_ns). start_ns·end_ns의 한계다. 시간이 없는 소스(이미지·PDF 등)는 비어 있다.
  /// asset_start_time_ns: 파일에 적힌 첫 시각(Asset.properties.start_time_ns). 영상·음성에만 있다. 브라우저에서는
  ///   video.currentTime = (asset_start_time_ns + Asset 축 위치) ÷ 1e9로 찾아간다. 비어 있으면 0으로 본다.
  @$pb.TagNumber(5)
  $fixnum.Int64 get assetDurationNs => $_getI64(4);
  @$pb.TagNumber(5)
  set assetDurationNs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAssetDurationNs() => $_has(4);
  @$pb.TagNumber(5)
  void clearAssetDurationNs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get assetStartTimeNs => $_getI64(5);
  @$pb.TagNumber(6)
  set assetStartTimeNs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAssetStartTimeNs() => $_has(5);
  @$pb.TagNumber(6)
  void clearAssetStartTimeNs() => $_clearField(6);
}

class ClipProvenance extends $pb.GeneratedMessage {
  factory ClipProvenance({
    $core.double? confidence,
    $core.bool? reviewed,
    $fixnum.Int64? runId,
    $fixnum.Int64? toolId,
    $core.String? toolVersion,
    ClipTargetKind? targetKind,
    $fixnum.Int64? targetId,
    $1.Author? reviewedBy,
    $0.Timestamp? reviewedAt,
  }) {
    final result = create();
    if (confidence != null) result.confidence = confidence;
    if (reviewed != null) result.reviewed = reviewed;
    if (runId != null) result.runId = runId;
    if (toolId != null) result.toolId = toolId;
    if (toolVersion != null) result.toolVersion = toolVersion;
    if (targetKind != null) result.targetKind = targetKind;
    if (targetId != null) result.targetId = targetId;
    if (reviewedBy != null) result.reviewedBy = reviewedBy;
    if (reviewedAt != null) result.reviewedAt = reviewedAt;
    return result;
  }

  ClipProvenance._();

  factory ClipProvenance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClipProvenance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClipProvenance',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..a<$core.double>(
        1, _omitFieldNames ? '' : 'confidence', $pb.PbFieldType.OD)
    ..aOB(2, _omitFieldNames ? '' : 'reviewed')
    ..aInt64(3, _omitFieldNames ? '' : 'runId')
    ..aInt64(4, _omitFieldNames ? '' : 'toolId')
    ..aOS(5, _omitFieldNames ? '' : 'toolVersion')
    ..e<ClipTargetKind>(
        7, _omitFieldNames ? '' : 'targetKind', $pb.PbFieldType.OE,
        defaultOrMaker: ClipTargetKind.CLIP_TARGET_KIND_UNSPECIFIED,
        valueOf: ClipTargetKind.valueOf,
        enumValues: ClipTargetKind.values)
    ..aInt64(8, _omitFieldNames ? '' : 'targetId')
    ..aOM<$1.Author>(9, _omitFieldNames ? '' : 'reviewedBy',
        subBuilder: $1.Author.create)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'reviewedAt',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipProvenance clone() => ClipProvenance()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClipProvenance copyWith(void Function(ClipProvenance) updates) =>
      super.copyWith((message) => updates(message as ClipProvenance))
          as ClipProvenance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClipProvenance create() => ClipProvenance._();
  @$core.override
  ClipProvenance createEmptyInstance() => create();
  static $pb.PbList<ClipProvenance> createRepeated() =>
      $pb.PbList<ClipProvenance>();
  @$core.pragma('dart2js:noInline')
  static ClipProvenance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClipProvenance>(create);
  static ClipProvenance? _defaultInstance;

  @$pb.TagNumber(1)
  $core.double get confidence => $_getN(0);
  @$pb.TagNumber(1)
  set confidence($core.double value) => $_setDouble(0, value);
  @$pb.TagNumber(1)
  $core.bool hasConfidence() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfidence() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get reviewed => $_getBF(1);
  @$pb.TagNumber(2)
  set reviewed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReviewed() => $_has(1);
  @$pb.TagNumber(2)
  void clearReviewed() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get runId => $_getI64(2);
  @$pb.TagNumber(3)
  set runId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRunId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRunId() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get toolId => $_getI64(3);
  @$pb.TagNumber(4)
  set toolId($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToolId() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get toolVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set toolVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasToolVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearToolVersion() => $_clearField(5);

  /// 이 클립을 만든 실행의 대상(ToolRun.target과 같은 값). 읽기 전용 — 서버가 run_id로 찾아 채운다(저장하지 않음).
  /// target_id는 target_kind가 가리키는 종류의 번호다(CLIP이면 clip_id, ASSET이면 asset_id) — 번호는 종류마다 따로 세므로
  /// 반드시 target_kind를 먼저 본다. 대상이 지워졌으면 UNSPECIFIED·0이다.
  @$pb.TagNumber(7)
  ClipTargetKind get targetKind => $_getN(5);
  @$pb.TagNumber(7)
  set targetKind(ClipTargetKind value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTargetKind() => $_has(5);
  @$pb.TagNumber(7)
  void clearTargetKind() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get targetId => $_getI64(6);
  @$pb.TagNumber(8)
  set targetId($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(8)
  $core.bool hasTargetId() => $_has(6);
  @$pb.TagNumber(8)
  void clearTargetId() => $_clearField(8);

  /// 응답 전용 — 검수한 사람 · 시각(ReviewClips). 검수를 끄면 비고, 2026-11-27 전에 검수된 클립도 비어 있다(모름).
  /// 로그인을 끈 전환 모드에서 로그인 없이 검수하면 reviewed_by만 비어 있다
  @$pb.TagNumber(9)
  $1.Author get reviewedBy => $_getN(7);
  @$pb.TagNumber(9)
  set reviewedBy($1.Author value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasReviewedBy() => $_has(7);
  @$pb.TagNumber(9)
  void clearReviewedBy() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Author ensureReviewedBy() => $_ensure(7);

  @$pb.TagNumber(10)
  $0.Timestamp get reviewedAt => $_getN(8);
  @$pb.TagNumber(10)
  set reviewedAt($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasReviewedAt() => $_has(8);
  @$pb.TagNumber(10)
  void clearReviewedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureReviewedAt() => $_ensure(8);
}

class GetTimelineRequest extends $pb.GeneratedMessage {
  factory GetTimelineRequest({
    $fixnum.Int64? jobId,
    $fixnum.Int64? passId,
    $core.bool? includeAssets,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    if (passId != null) result.passId = passId;
    if (includeAssets != null) result.includeAssets = includeAssets;
    return result;
  }

  GetTimelineRequest._();

  factory GetTimelineRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTimelineRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTimelineRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..aInt64(2, _omitFieldNames ? '' : 'passId')
    ..aOB(3, _omitFieldNames ? '' : 'includeAssets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTimelineRequest clone() => GetTimelineRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTimelineRequest copyWith(void Function(GetTimelineRequest) updates) =>
      super.copyWith((message) => updates(message as GetTimelineRequest))
          as GetTimelineRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTimelineRequest create() => GetTimelineRequest._();
  @$core.override
  GetTimelineRequest createEmptyInstance() => create();
  static $pb.PbList<GetTimelineRequest> createRepeated() =>
      $pb.PbList<GetTimelineRequest>();
  @$core.pragma('dart2js:noInline')
  static GetTimelineRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTimelineRequest>(create);
  static GetTimelineRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);

  /// 선택. 주면 그 패스 구간(pass.started_at~ended_at을 job.started_at 기준 ns로 바꾼 값)과
  /// 겹치는 클립만 준다. 트랙은 전부 준다(빈 트랙도 행으로 보이게).
  @$pb.TagNumber(2)
  $fixnum.Int64 get passId => $_getI64(1);
  @$pb.TagNumber(2)
  set passId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeAssets => $_getBF(2);
  @$pb.TagNumber(3)
  set includeAssets($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeAssets() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeAssets() => $_clearField(3);
}

class GetTimelineResponse extends $pb.GeneratedMessage {
  factory GetTimelineResponse({
    Timeline? timeline,
    $core.Iterable<Track>? tracks,
    $core.Iterable<Clip>? clips,
    $core.Iterable<$3.Asset>? assets,
    $fixnum.Int64? windowStartNs,
    $fixnum.Int64? windowEndNs,
  }) {
    final result = create();
    if (timeline != null) result.timeline = timeline;
    if (tracks != null) result.tracks.addAll(tracks);
    if (clips != null) result.clips.addAll(clips);
    if (assets != null) result.assets.addAll(assets);
    if (windowStartNs != null) result.windowStartNs = windowStartNs;
    if (windowEndNs != null) result.windowEndNs = windowEndNs;
    return result;
  }

  GetTimelineResponse._();

  factory GetTimelineResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTimelineResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTimelineResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Timeline>(1, _omitFieldNames ? '' : 'timeline',
        subBuilder: Timeline.create)
    ..pc<Track>(2, _omitFieldNames ? '' : 'tracks', $pb.PbFieldType.PM,
        subBuilder: Track.create)
    ..pc<Clip>(3, _omitFieldNames ? '' : 'clips', $pb.PbFieldType.PM,
        subBuilder: Clip.create)
    ..pc<$3.Asset>(4, _omitFieldNames ? '' : 'assets', $pb.PbFieldType.PM,
        subBuilder: $3.Asset.create)
    ..aInt64(5, _omitFieldNames ? '' : 'windowStartNs')
    ..aInt64(6, _omitFieldNames ? '' : 'windowEndNs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTimelineResponse clone() => GetTimelineResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTimelineResponse copyWith(void Function(GetTimelineResponse) updates) =>
      super.copyWith((message) => updates(message as GetTimelineResponse))
          as GetTimelineResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTimelineResponse create() => GetTimelineResponse._();
  @$core.override
  GetTimelineResponse createEmptyInstance() => create();
  static $pb.PbList<GetTimelineResponse> createRepeated() =>
      $pb.PbList<GetTimelineResponse>();
  @$core.pragma('dart2js:noInline')
  static GetTimelineResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTimelineResponse>(create);
  static GetTimelineResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Timeline get timeline => $_getN(0);
  @$pb.TagNumber(1)
  set timeline(Timeline value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTimeline() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimeline() => $_clearField(1);
  @$pb.TagNumber(1)
  Timeline ensureTimeline() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<Track> get tracks => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<Clip> get clips => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<$3.Asset> get assets => $_getList(3);

  /// pass_id를 줬을 때 그 패스 구간(Timeline 시간축, [start, end)). 화면이 이 구간으로 확대해 연다.
  @$pb.TagNumber(5)
  $fixnum.Int64 get windowStartNs => $_getI64(4);
  @$pb.TagNumber(5)
  set windowStartNs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWindowStartNs() => $_has(4);
  @$pb.TagNumber(5)
  void clearWindowStartNs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get windowEndNs => $_getI64(5);
  @$pb.TagNumber(6)
  set windowEndNs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWindowEndNs() => $_has(5);
  @$pb.TagNumber(6)
  void clearWindowEndNs() => $_clearField(6);
}

class ListTimelinesRequest extends $pb.GeneratedMessage {
  factory ListTimelinesRequest({
    $core.String? projectNo,
    $core.int? pageSize,
    $core.String? pageToken,
  }) {
    final result = create();
    if (projectNo != null) result.projectNo = projectNo;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    return result;
  }

  ListTimelinesRequest._();

  factory ListTimelinesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListTimelinesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTimelinesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'projectNo')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTimelinesRequest clone() =>
      ListTimelinesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTimelinesRequest copyWith(void Function(ListTimelinesRequest) updates) =>
      super.copyWith((message) => updates(message as ListTimelinesRequest))
          as ListTimelinesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListTimelinesRequest create() => ListTimelinesRequest._();
  @$core.override
  ListTimelinesRequest createEmptyInstance() => create();
  static $pb.PbList<ListTimelinesRequest> createRepeated() =>
      $pb.PbList<ListTimelinesRequest>();
  @$core.pragma('dart2js:noInline')
  static ListTimelinesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTimelinesRequest>(create);
  static ListTimelinesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get projectNo => $_getSZ(0);
  @$pb.TagNumber(1)
  set projectNo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProjectNo() => $_has(0);
  @$pb.TagNumber(1)
  void clearProjectNo() => $_clearField(1);

  @$pb.TagNumber(3)
  $core.int get pageSize => $_getIZ(1);
  @$pb.TagNumber(3)
  set pageSize($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(3)
  $core.bool hasPageSize() => $_has(1);
  @$pb.TagNumber(3)
  void clearPageSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get pageToken => $_getSZ(2);
  @$pb.TagNumber(4)
  set pageToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasPageToken() => $_has(2);
  @$pb.TagNumber(4)
  void clearPageToken() => $_clearField(4);
}

class ListTimelinesResponse extends $pb.GeneratedMessage {
  factory ListTimelinesResponse({
    $core.Iterable<Timeline>? timelines,
    $core.String? nextPageToken,
  }) {
    final result = create();
    if (timelines != null) result.timelines.addAll(timelines);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    return result;
  }

  ListTimelinesResponse._();

  factory ListTimelinesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListTimelinesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListTimelinesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..pc<Timeline>(1, _omitFieldNames ? '' : 'timelines', $pb.PbFieldType.PM,
        subBuilder: Timeline.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTimelinesResponse clone() =>
      ListTimelinesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListTimelinesResponse copyWith(
          void Function(ListTimelinesResponse) updates) =>
      super.copyWith((message) => updates(message as ListTimelinesResponse))
          as ListTimelinesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListTimelinesResponse create() => ListTimelinesResponse._();
  @$core.override
  ListTimelinesResponse createEmptyInstance() => create();
  static $pb.PbList<ListTimelinesResponse> createRepeated() =>
      $pb.PbList<ListTimelinesResponse>();
  @$core.pragma('dart2js:noInline')
  static ListTimelinesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListTimelinesResponse>(create);
  static ListTimelinesResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Timeline> get timelines => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get nextPageToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set nextPageToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNextPageToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearNextPageToken() => $_clearField(2);
}

class UpdateTimelineRequest extends $pb.GeneratedMessage {
  factory UpdateTimelineRequest({
    Timeline? timeline,
    $4.FieldMask? updateMask,
  }) {
    final result = create();
    if (timeline != null) result.timeline = timeline;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateTimelineRequest._();

  factory UpdateTimelineRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTimelineRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTimelineRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Timeline>(1, _omitFieldNames ? '' : 'timeline',
        subBuilder: Timeline.create)
    ..aOM<$4.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTimelineRequest clone() =>
      UpdateTimelineRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTimelineRequest copyWith(
          void Function(UpdateTimelineRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTimelineRequest))
          as UpdateTimelineRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTimelineRequest create() => UpdateTimelineRequest._();
  @$core.override
  UpdateTimelineRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateTimelineRequest> createRepeated() =>
      $pb.PbList<UpdateTimelineRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateTimelineRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTimelineRequest>(create);
  static UpdateTimelineRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Timeline get timeline => $_getN(0);
  @$pb.TagNumber(1)
  set timeline(Timeline value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTimeline() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimeline() => $_clearField(1);
  @$pb.TagNumber(1)
  Timeline ensureTimeline() => $_ensure(0);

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

class UpdateTimelineResponse extends $pb.GeneratedMessage {
  factory UpdateTimelineResponse({
    Timeline? timeline,
  }) {
    final result = create();
    if (timeline != null) result.timeline = timeline;
    return result;
  }

  UpdateTimelineResponse._();

  factory UpdateTimelineResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTimelineResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTimelineResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Timeline>(1, _omitFieldNames ? '' : 'timeline',
        subBuilder: Timeline.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTimelineResponse clone() =>
      UpdateTimelineResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTimelineResponse copyWith(
          void Function(UpdateTimelineResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateTimelineResponse))
          as UpdateTimelineResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTimelineResponse create() => UpdateTimelineResponse._();
  @$core.override
  UpdateTimelineResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateTimelineResponse> createRepeated() =>
      $pb.PbList<UpdateTimelineResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateTimelineResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTimelineResponse>(create);
  static UpdateTimelineResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Timeline get timeline => $_getN(0);
  @$pb.TagNumber(1)
  set timeline(Timeline value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTimeline() => $_has(0);
  @$pb.TagNumber(1)
  void clearTimeline() => $_clearField(1);
  @$pb.TagNumber(1)
  Timeline ensureTimeline() => $_ensure(0);
}

class DeleteTimelineRequest extends $pb.GeneratedMessage {
  factory DeleteTimelineRequest({
    $fixnum.Int64? jobId,
  }) {
    final result = create();
    if (jobId != null) result.jobId = jobId;
    return result;
  }

  DeleteTimelineRequest._();

  factory DeleteTimelineRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTimelineRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTimelineRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'jobId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTimelineRequest clone() =>
      DeleteTimelineRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTimelineRequest copyWith(
          void Function(DeleteTimelineRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteTimelineRequest))
          as DeleteTimelineRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTimelineRequest create() => DeleteTimelineRequest._();
  @$core.override
  DeleteTimelineRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteTimelineRequest> createRepeated() =>
      $pb.PbList<DeleteTimelineRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteTimelineRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTimelineRequest>(create);
  static DeleteTimelineRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get jobId => $_getI64(0);
  @$pb.TagNumber(1)
  set jobId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJobId() => $_has(0);
  @$pb.TagNumber(1)
  void clearJobId() => $_clearField(1);
}

class DeleteTimelineResponse extends $pb.GeneratedMessage {
  factory DeleteTimelineResponse() => create();

  DeleteTimelineResponse._();

  factory DeleteTimelineResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTimelineResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTimelineResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTimelineResponse clone() =>
      DeleteTimelineResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTimelineResponse copyWith(
          void Function(DeleteTimelineResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteTimelineResponse))
          as DeleteTimelineResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTimelineResponse create() => DeleteTimelineResponse._();
  @$core.override
  DeleteTimelineResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteTimelineResponse> createRepeated() =>
      $pb.PbList<DeleteTimelineResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteTimelineResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTimelineResponse>(create);
  static DeleteTimelineResponse? _defaultInstance;
}

class CreateTrackRequest extends $pb.GeneratedMessage {
  factory CreateTrackRequest({
    Track? track,
  }) {
    final result = create();
    if (track != null) result.track = track;
    return result;
  }

  CreateTrackRequest._();

  factory CreateTrackRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateTrackRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTrackRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Track>(1, _omitFieldNames ? '' : 'track', subBuilder: Track.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTrackRequest clone() => CreateTrackRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTrackRequest copyWith(void Function(CreateTrackRequest) updates) =>
      super.copyWith((message) => updates(message as CreateTrackRequest))
          as CreateTrackRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateTrackRequest create() => CreateTrackRequest._();
  @$core.override
  CreateTrackRequest createEmptyInstance() => create();
  static $pb.PbList<CreateTrackRequest> createRepeated() =>
      $pb.PbList<CreateTrackRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateTrackRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTrackRequest>(create);
  static CreateTrackRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Track get track => $_getN(0);
  @$pb.TagNumber(1)
  set track(Track value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTrack() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrack() => $_clearField(1);
  @$pb.TagNumber(1)
  Track ensureTrack() => $_ensure(0);
}

class CreateTrackResponse extends $pb.GeneratedMessage {
  factory CreateTrackResponse({
    Track? track,
  }) {
    final result = create();
    if (track != null) result.track = track;
    return result;
  }

  CreateTrackResponse._();

  factory CreateTrackResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateTrackResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTrackResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Track>(1, _omitFieldNames ? '' : 'track', subBuilder: Track.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTrackResponse clone() => CreateTrackResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTrackResponse copyWith(void Function(CreateTrackResponse) updates) =>
      super.copyWith((message) => updates(message as CreateTrackResponse))
          as CreateTrackResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateTrackResponse create() => CreateTrackResponse._();
  @$core.override
  CreateTrackResponse createEmptyInstance() => create();
  static $pb.PbList<CreateTrackResponse> createRepeated() =>
      $pb.PbList<CreateTrackResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateTrackResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTrackResponse>(create);
  static CreateTrackResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Track get track => $_getN(0);
  @$pb.TagNumber(1)
  set track(Track value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTrack() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrack() => $_clearField(1);
  @$pb.TagNumber(1)
  Track ensureTrack() => $_ensure(0);
}

class UpdateTrackRequest extends $pb.GeneratedMessage {
  factory UpdateTrackRequest({
    Track? track,
    $4.FieldMask? updateMask,
  }) {
    final result = create();
    if (track != null) result.track = track;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateTrackRequest._();

  factory UpdateTrackRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTrackRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTrackRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Track>(1, _omitFieldNames ? '' : 'track', subBuilder: Track.create)
    ..aOM<$4.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTrackRequest clone() => UpdateTrackRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTrackRequest copyWith(void Function(UpdateTrackRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTrackRequest))
          as UpdateTrackRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTrackRequest create() => UpdateTrackRequest._();
  @$core.override
  UpdateTrackRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateTrackRequest> createRepeated() =>
      $pb.PbList<UpdateTrackRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateTrackRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTrackRequest>(create);
  static UpdateTrackRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Track get track => $_getN(0);
  @$pb.TagNumber(1)
  set track(Track value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTrack() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrack() => $_clearField(1);
  @$pb.TagNumber(1)
  Track ensureTrack() => $_ensure(0);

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

class UpdateTrackResponse extends $pb.GeneratedMessage {
  factory UpdateTrackResponse({
    Track? track,
  }) {
    final result = create();
    if (track != null) result.track = track;
    return result;
  }

  UpdateTrackResponse._();

  factory UpdateTrackResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTrackResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTrackResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Track>(1, _omitFieldNames ? '' : 'track', subBuilder: Track.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTrackResponse clone() => UpdateTrackResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTrackResponse copyWith(void Function(UpdateTrackResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateTrackResponse))
          as UpdateTrackResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTrackResponse create() => UpdateTrackResponse._();
  @$core.override
  UpdateTrackResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateTrackResponse> createRepeated() =>
      $pb.PbList<UpdateTrackResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateTrackResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTrackResponse>(create);
  static UpdateTrackResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Track get track => $_getN(0);
  @$pb.TagNumber(1)
  set track(Track value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTrack() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrack() => $_clearField(1);
  @$pb.TagNumber(1)
  Track ensureTrack() => $_ensure(0);
}

class DeleteTrackRequest extends $pb.GeneratedMessage {
  factory DeleteTrackRequest({
    $fixnum.Int64? trackId,
  }) {
    final result = create();
    if (trackId != null) result.trackId = trackId;
    return result;
  }

  DeleteTrackRequest._();

  factory DeleteTrackRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTrackRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTrackRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'trackId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTrackRequest clone() => DeleteTrackRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTrackRequest copyWith(void Function(DeleteTrackRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteTrackRequest))
          as DeleteTrackRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTrackRequest create() => DeleteTrackRequest._();
  @$core.override
  DeleteTrackRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteTrackRequest> createRepeated() =>
      $pb.PbList<DeleteTrackRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteTrackRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTrackRequest>(create);
  static DeleteTrackRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get trackId => $_getI64(0);
  @$pb.TagNumber(1)
  set trackId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTrackId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTrackId() => $_clearField(1);
}

class DeleteTrackResponse extends $pb.GeneratedMessage {
  factory DeleteTrackResponse() => create();

  DeleteTrackResponse._();

  factory DeleteTrackResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTrackResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTrackResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTrackResponse clone() => DeleteTrackResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTrackResponse copyWith(void Function(DeleteTrackResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteTrackResponse))
          as DeleteTrackResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTrackResponse create() => DeleteTrackResponse._();
  @$core.override
  DeleteTrackResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteTrackResponse> createRepeated() =>
      $pb.PbList<DeleteTrackResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteTrackResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTrackResponse>(create);
  static DeleteTrackResponse? _defaultInstance;
}

class CreateClipRequest extends $pb.GeneratedMessage {
  factory CreateClipRequest({
    Clip? clip,
  }) {
    final result = create();
    if (clip != null) result.clip = clip;
    return result;
  }

  CreateClipRequest._();

  factory CreateClipRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateClipRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateClipRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Clip>(1, _omitFieldNames ? '' : 'clip', subBuilder: Clip.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateClipRequest clone() => CreateClipRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateClipRequest copyWith(void Function(CreateClipRequest) updates) =>
      super.copyWith((message) => updates(message as CreateClipRequest))
          as CreateClipRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateClipRequest create() => CreateClipRequest._();
  @$core.override
  CreateClipRequest createEmptyInstance() => create();
  static $pb.PbList<CreateClipRequest> createRepeated() =>
      $pb.PbList<CreateClipRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateClipRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateClipRequest>(create);
  static CreateClipRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Clip get clip => $_getN(0);
  @$pb.TagNumber(1)
  set clip(Clip value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasClip() => $_has(0);
  @$pb.TagNumber(1)
  void clearClip() => $_clearField(1);
  @$pb.TagNumber(1)
  Clip ensureClip() => $_ensure(0);
}

class CreateClipResponse extends $pb.GeneratedMessage {
  factory CreateClipResponse({
    Clip? clip,
  }) {
    final result = create();
    if (clip != null) result.clip = clip;
    return result;
  }

  CreateClipResponse._();

  factory CreateClipResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateClipResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateClipResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Clip>(1, _omitFieldNames ? '' : 'clip', subBuilder: Clip.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateClipResponse clone() => CreateClipResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateClipResponse copyWith(void Function(CreateClipResponse) updates) =>
      super.copyWith((message) => updates(message as CreateClipResponse))
          as CreateClipResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateClipResponse create() => CreateClipResponse._();
  @$core.override
  CreateClipResponse createEmptyInstance() => create();
  static $pb.PbList<CreateClipResponse> createRepeated() =>
      $pb.PbList<CreateClipResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateClipResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateClipResponse>(create);
  static CreateClipResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Clip get clip => $_getN(0);
  @$pb.TagNumber(1)
  set clip(Clip value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasClip() => $_has(0);
  @$pb.TagNumber(1)
  void clearClip() => $_clearField(1);
  @$pb.TagNumber(1)
  Clip ensureClip() => $_ensure(0);
}

class GetClipRequest extends $pb.GeneratedMessage {
  factory GetClipRequest({
    $fixnum.Int64? clipId,
    $core.bool? includeAssets,
    $core.bool? includeTarget,
  }) {
    final result = create();
    if (clipId != null) result.clipId = clipId;
    if (includeAssets != null) result.includeAssets = includeAssets;
    if (includeTarget != null) result.includeTarget = includeTarget;
    return result;
  }

  GetClipRequest._();

  factory GetClipRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetClipRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetClipRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clipId')
    ..aOB(2, _omitFieldNames ? '' : 'includeAssets')
    ..aOB(3, _omitFieldNames ? '' : 'includeTarget')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetClipRequest clone() => GetClipRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetClipRequest copyWith(void Function(GetClipRequest) updates) =>
      super.copyWith((message) => updates(message as GetClipRequest))
          as GetClipRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetClipRequest create() => GetClipRequest._();
  @$core.override
  GetClipRequest createEmptyInstance() => create();
  static $pb.PbList<GetClipRequest> createRepeated() =>
      $pb.PbList<GetClipRequest>();
  @$core.pragma('dart2js:noInline')
  static GetClipRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetClipRequest>(create);
  static GetClipRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clipId => $_getI64(0);
  @$pb.TagNumber(1)
  set clipId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClipId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClipId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeAssets => $_getBF(1);
  @$pb.TagNumber(2)
  set includeAssets($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeAssets() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeAssets() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get includeTarget => $_getBF(2);
  @$pb.TagNumber(3)
  set includeTarget($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIncludeTarget() => $_has(2);
  @$pb.TagNumber(3)
  void clearIncludeTarget() => $_clearField(3);
}

class GetClipResponse extends $pb.GeneratedMessage {
  factory GetClipResponse({
    Clip? clip,
    $3.Asset? asset,
    Clip? targetClip,
    $3.Asset? targetAsset,
  }) {
    final result = create();
    if (clip != null) result.clip = clip;
    if (asset != null) result.asset = asset;
    if (targetClip != null) result.targetClip = targetClip;
    if (targetAsset != null) result.targetAsset = targetAsset;
    return result;
  }

  GetClipResponse._();

  factory GetClipResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetClipResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetClipResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Clip>(1, _omitFieldNames ? '' : 'clip', subBuilder: Clip.create)
    ..aOM<$3.Asset>(2, _omitFieldNames ? '' : 'asset',
        subBuilder: $3.Asset.create)
    ..aOM<Clip>(3, _omitFieldNames ? '' : 'targetClip', subBuilder: Clip.create)
    ..aOM<$3.Asset>(4, _omitFieldNames ? '' : 'targetAsset',
        subBuilder: $3.Asset.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetClipResponse clone() => GetClipResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetClipResponse copyWith(void Function(GetClipResponse) updates) =>
      super.copyWith((message) => updates(message as GetClipResponse))
          as GetClipResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetClipResponse create() => GetClipResponse._();
  @$core.override
  GetClipResponse createEmptyInstance() => create();
  static $pb.PbList<GetClipResponse> createRepeated() =>
      $pb.PbList<GetClipResponse>();
  @$core.pragma('dart2js:noInline')
  static GetClipResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetClipResponse>(create);
  static GetClipResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Clip get clip => $_getN(0);
  @$pb.TagNumber(1)
  set clip(Clip value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasClip() => $_has(0);
  @$pb.TagNumber(1)
  void clearClip() => $_clearField(1);
  @$pb.TagNumber(1)
  Clip ensureClip() => $_ensure(0);

  @$pb.TagNumber(2)
  $3.Asset get asset => $_getN(1);
  @$pb.TagNumber(2)
  set asset($3.Asset value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAsset() => $_has(1);
  @$pb.TagNumber(2)
  void clearAsset() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.Asset ensureAsset() => $_ensure(1);

  /// include_target이고 clip.provenance.target_kind가 CLIP일 때 그 대상 클립. 한 단계만 따라간다(대상의 대상은 안 본다).
  @$pb.TagNumber(3)
  Clip get targetClip => $_getN(2);
  @$pb.TagNumber(3)
  set targetClip(Clip value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetClip() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetClip() => $_clearField(3);
  @$pb.TagNumber(3)
  Clip ensureTargetClip() => $_ensure(2);

  /// include_target일 때 대상 Asset — target_kind가 CLIP이면 target_clip.source가 가리키는 Asset(source가 없으면 비어 있음),
  /// ASSET이면 target_id의 Asset. 대상이 없거나 지워졌으면 둘 다 비어 있음(오류 아님).
  @$pb.TagNumber(4)
  $3.Asset get targetAsset => $_getN(3);
  @$pb.TagNumber(4)
  set targetAsset($3.Asset value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetAsset() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetAsset() => $_clearField(4);
  @$pb.TagNumber(4)
  $3.Asset ensureTargetAsset() => $_ensure(3);
}

class UpdateClipRequest extends $pb.GeneratedMessage {
  factory UpdateClipRequest({
    Clip? clip,
    $4.FieldMask? updateMask,
  }) {
    final result = create();
    if (clip != null) result.clip = clip;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateClipRequest._();

  factory UpdateClipRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateClipRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateClipRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Clip>(1, _omitFieldNames ? '' : 'clip', subBuilder: Clip.create)
    ..aOM<$4.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateClipRequest clone() => UpdateClipRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateClipRequest copyWith(void Function(UpdateClipRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateClipRequest))
          as UpdateClipRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateClipRequest create() => UpdateClipRequest._();
  @$core.override
  UpdateClipRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateClipRequest> createRepeated() =>
      $pb.PbList<UpdateClipRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateClipRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateClipRequest>(create);
  static UpdateClipRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Clip get clip => $_getN(0);
  @$pb.TagNumber(1)
  set clip(Clip value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasClip() => $_has(0);
  @$pb.TagNumber(1)
  void clearClip() => $_clearField(1);
  @$pb.TagNumber(1)
  Clip ensureClip() => $_ensure(0);

  /// track_id, timeline_start_ns, timeline_end_ns, source, label_value_id, description,
  /// value, source_clip_id. 검수(provenance.reviewed)는 ReviewClips — 넣으면 INVALID_ARGUMENT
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

class UpdateClipResponse extends $pb.GeneratedMessage {
  factory UpdateClipResponse({
    Clip? clip,
  }) {
    final result = create();
    if (clip != null) result.clip = clip;
    return result;
  }

  UpdateClipResponse._();

  factory UpdateClipResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateClipResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateClipResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<Clip>(1, _omitFieldNames ? '' : 'clip', subBuilder: Clip.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateClipResponse clone() => UpdateClipResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateClipResponse copyWith(void Function(UpdateClipResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateClipResponse))
          as UpdateClipResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateClipResponse create() => UpdateClipResponse._();
  @$core.override
  UpdateClipResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateClipResponse> createRepeated() =>
      $pb.PbList<UpdateClipResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateClipResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateClipResponse>(create);
  static UpdateClipResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Clip get clip => $_getN(0);
  @$pb.TagNumber(1)
  set clip(Clip value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasClip() => $_has(0);
  @$pb.TagNumber(1)
  void clearClip() => $_clearField(1);
  @$pb.TagNumber(1)
  Clip ensureClip() => $_ensure(0);
}

class DeleteClipRequest extends $pb.GeneratedMessage {
  factory DeleteClipRequest({
    $fixnum.Int64? clipId,
  }) {
    final result = create();
    if (clipId != null) result.clipId = clipId;
    return result;
  }

  DeleteClipRequest._();

  factory DeleteClipRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteClipRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteClipRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'clipId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteClipRequest clone() => DeleteClipRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteClipRequest copyWith(void Function(DeleteClipRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteClipRequest))
          as DeleteClipRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteClipRequest create() => DeleteClipRequest._();
  @$core.override
  DeleteClipRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteClipRequest> createRepeated() =>
      $pb.PbList<DeleteClipRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteClipRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteClipRequest>(create);
  static DeleteClipRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get clipId => $_getI64(0);
  @$pb.TagNumber(1)
  set clipId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasClipId() => $_has(0);
  @$pb.TagNumber(1)
  void clearClipId() => $_clearField(1);
}

class DeleteClipResponse extends $pb.GeneratedMessage {
  factory DeleteClipResponse() => create();

  DeleteClipResponse._();

  factory DeleteClipResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteClipResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteClipResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteClipResponse clone() => DeleteClipResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteClipResponse copyWith(void Function(DeleteClipResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteClipResponse))
          as DeleteClipResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteClipResponse create() => DeleteClipResponse._();
  @$core.override
  DeleteClipResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteClipResponse> createRepeated() =>
      $pb.PbList<DeleteClipResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteClipResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteClipResponse>(create);
  static DeleteClipResponse? _defaultInstance;
}

class ReviewClipsRequest extends $pb.GeneratedMessage {
  factory ReviewClipsRequest({
    $core.Iterable<$fixnum.Int64>? clipIds,
    $core.bool? reviewed,
  }) {
    final result = create();
    if (clipIds != null) result.clipIds.addAll(clipIds);
    if (reviewed != null) result.reviewed = reviewed;
    return result;
  }

  ReviewClipsRequest._();

  factory ReviewClipsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReviewClipsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReviewClipsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..p<$fixnum.Int64>(1, _omitFieldNames ? '' : 'clipIds', $pb.PbFieldType.K6)
    ..aOB(2, _omitFieldNames ? '' : 'reviewed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewClipsRequest clone() => ReviewClipsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewClipsRequest copyWith(void Function(ReviewClipsRequest) updates) =>
      super.copyWith((message) => updates(message as ReviewClipsRequest))
          as ReviewClipsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReviewClipsRequest create() => ReviewClipsRequest._();
  @$core.override
  ReviewClipsRequest createEmptyInstance() => create();
  static $pb.PbList<ReviewClipsRequest> createRepeated() =>
      $pb.PbList<ReviewClipsRequest>();
  @$core.pragma('dart2js:noInline')
  static ReviewClipsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReviewClipsRequest>(create);
  static ReviewClipsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$fixnum.Int64> get clipIds => $_getList(0);

  @$pb.TagNumber(2)
  $core.bool get reviewed => $_getBF(1);
  @$pb.TagNumber(2)
  set reviewed($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReviewed() => $_has(1);
  @$pb.TagNumber(2)
  void clearReviewed() => $_clearField(2);
}

class ReviewClipsResponse extends $pb.GeneratedMessage {
  factory ReviewClipsResponse({
    $core.Iterable<Clip>? clips,
  }) {
    final result = create();
    if (clips != null) result.clips.addAll(clips);
    return result;
  }

  ReviewClipsResponse._();

  factory ReviewClipsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReviewClipsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReviewClipsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..pc<Clip>(1, _omitFieldNames ? '' : 'clips', $pb.PbFieldType.PM,
        subBuilder: Clip.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewClipsResponse clone() => ReviewClipsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReviewClipsResponse copyWith(void Function(ReviewClipsResponse) updates) =>
      super.copyWith((message) => updates(message as ReviewClipsResponse))
          as ReviewClipsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReviewClipsResponse create() => ReviewClipsResponse._();
  @$core.override
  ReviewClipsResponse createEmptyInstance() => create();
  static $pb.PbList<ReviewClipsResponse> createRepeated() =>
      $pb.PbList<ReviewClipsResponse>();
  @$core.pragma('dart2js:noInline')
  static ReviewClipsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReviewClipsResponse>(create);
  static ReviewClipsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Clip> get clips => $_getList(0);
}

/// 라벨 하나. 맨 위 분류(루트)도 그 아래 값도 같은 모양이다. 찾을 때는 value_id로 찾는다 — 이름은 사람이 보는 값이다.
class LabelValue extends $pb.GeneratedMessage {
  factory LabelValue({
    $fixnum.Int64? valueId,
    $core.String? name,
    $core.bool? deprecated,
    $core.String? description,
    $fixnum.Int64? parentValueId,
    @$core.Deprecated('This field is deprecated.') $core.String? code,
    $core.String? unit,
    $1.Author? createdBy,
    $1.Author? updatedBy,
    $core.Iterable<$core.String>? path,
    $core.int? childCount,
  }) {
    final result = create();
    if (valueId != null) result.valueId = valueId;
    if (name != null) result.name = name;
    if (deprecated != null) result.deprecated = deprecated;
    if (description != null) result.description = description;
    if (parentValueId != null) result.parentValueId = parentValueId;
    if (code != null) result.code = code;
    if (unit != null) result.unit = unit;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (path != null) result.path.addAll(path);
    if (childCount != null) result.childCount = childCount;
    return result;
  }

  LabelValue._();

  factory LabelValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LabelValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LabelValue',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'valueId')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOB(4, _omitFieldNames ? '' : 'deprecated')
    ..aOS(5, _omitFieldNames ? '' : 'description')
    ..aInt64(6, _omitFieldNames ? '' : 'parentValueId')
    ..aOS(7, _omitFieldNames ? '' : 'code')
    ..aOS(8, _omitFieldNames ? '' : 'unit')
    ..aOM<$1.Author>(9, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $1.Author.create)
    ..aOM<$1.Author>(10, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $1.Author.create)
    ..pPS(11, _omitFieldNames ? '' : 'path')
    ..a<$core.int>(12, _omitFieldNames ? '' : 'childCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelValue clone() => LabelValue()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LabelValue copyWith(void Function(LabelValue) updates) =>
      super.copyWith((message) => updates(message as LabelValue)) as LabelValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LabelValue create() => LabelValue._();
  @$core.override
  LabelValue createEmptyInstance() => create();
  static $pb.PbList<LabelValue> createRepeated() => $pb.PbList<LabelValue>();
  @$core.pragma('dart2js:noInline')
  static LabelValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LabelValue>(create);
  static LabelValue? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get valueId => $_getI64(0);
  @$pb.TagNumber(1)
  set valueId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValueId() => $_has(0);
  @$pb.TagNumber(1)
  void clearValueId() => $_clearField(1);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get deprecated => $_getBF(2);
  @$pb.TagNumber(4)
  set deprecated($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(4)
  $core.bool hasDeprecated() => $_has(2);
  @$pb.TagNumber(4)
  void clearDeprecated() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(5)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(5)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(5)
  void clearDescription() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get parentValueId => $_getI64(4);
  @$pb.TagNumber(6)
  set parentValueId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(6)
  $core.bool hasParentValueId() => $_has(4);
  @$pb.TagNumber(6)
  void clearParentValueId() => $_clearField(6);

  /// 기계가 쓰는 이름(NORMAL·Heat_Control·back_bead_height). 내보낸 데이터의 열·값 이름이 된다 — 화면에는 name을 보인다.
  /// 영문·숫자·밑줄, 같은 부모 아래에서 유일(겹치면 AlreadyExists). 비어 있어도 된다
  /// 폐기 예정(2026-12-23): 새로 쓰지 않는다. 라벨은 value_id로 가리키고 화면에는 name · path를 보인다. 지금은 그대로 받고 준다.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  $core.String get code => $_getSZ(5);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  set code($core.String value) => $_setString(5, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  $core.bool hasCode() => $_has(5);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  void clearCode() => $_clearField(7);

  /// 측정 항목 라벨의 단위(mm·°C·A·V·rpm·deg·s). 있으면 이 라벨을 쓰는 태그는 value가 필수다. 판단 라벨과 단위 없는 지표는 비워 둔다
  @$pb.TagNumber(8)
  $core.String get unit => $_getSZ(6);
  @$pb.TagNumber(8)
  set unit($core.String value) => $_setString(6, value);
  @$pb.TagNumber(8)
  $core.bool hasUnit() => $_has(6);
  @$pb.TagNumber(8)
  void clearUnit() => $_clearField(8);

  @$pb.TagNumber(9)
  $1.Author get createdBy => $_getN(7);
  @$pb.TagNumber(9)
  set createdBy($1.Author value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedBy() => $_has(7);
  @$pb.TagNumber(9)
  void clearCreatedBy() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Author ensureCreatedBy() => $_ensure(7);

  @$pb.TagNumber(10)
  $1.Author get updatedBy => $_getN(8);
  @$pb.TagNumber(10)
  set updatedBy($1.Author value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedBy() => $_has(8);
  @$pb.TagNumber(10)
  void clearUpdatedBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Author ensureUpdatedBy() => $_ensure(8);

  /// 응답 전용, ListLabels에만 — 맨 위 분류부터 이 라벨까지 이름(Comment.labels의 path와 같음). 평면 목록에서 상위를 보이려고
  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get path => $_getList(9);

  @$pb.TagNumber(12)
  $core.int get childCount => $_getIZ(10);
  @$pb.TagNumber(12)
  set childCount($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(12)
  $core.bool hasChildCount() => $_has(10);
  @$pb.TagNumber(12)
  void clearChildCount() => $_clearField(12);
}

/// page_size를 비우면 전체를, 주면 나눠서 준다. 순서는 order만 정한다. 라벨이 많으면 parent_value_id로 한 단계씩 펼치거나 query로 찾는다.
class ListLabelsRequest extends $pb.GeneratedMessage {
  factory ListLabelsRequest({
    $core.bool? includeDeprecated,
    $core.String? query,
    $core.int? pageSize,
    $core.String? pageToken,
    $fixnum.Int64? parentValueId,
    LabelOrder? order,
    $core.Iterable<$fixnum.Int64>? valueIds,
  }) {
    final result = create();
    if (includeDeprecated != null) result.includeDeprecated = includeDeprecated;
    if (query != null) result.query = query;
    if (pageSize != null) result.pageSize = pageSize;
    if (pageToken != null) result.pageToken = pageToken;
    if (parentValueId != null) result.parentValueId = parentValueId;
    if (order != null) result.order = order;
    if (valueIds != null) result.valueIds.addAll(valueIds);
    return result;
  }

  ListLabelsRequest._();

  factory ListLabelsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListLabelsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListLabelsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeDeprecated')
    ..aOS(2, _omitFieldNames ? '' : 'query')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'pageSize', $pb.PbFieldType.O3)
    ..aOS(4, _omitFieldNames ? '' : 'pageToken')
    ..aInt64(5, _omitFieldNames ? '' : 'parentValueId')
    ..e<LabelOrder>(6, _omitFieldNames ? '' : 'order', $pb.PbFieldType.OE,
        defaultOrMaker: LabelOrder.LABEL_ORDER_UNSPECIFIED,
        valueOf: LabelOrder.valueOf,
        enumValues: LabelOrder.values)
    ..p<$fixnum.Int64>(7, _omitFieldNames ? '' : 'valueIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLabelsRequest clone() => ListLabelsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLabelsRequest copyWith(void Function(ListLabelsRequest) updates) =>
      super.copyWith((message) => updates(message as ListLabelsRequest))
          as ListLabelsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListLabelsRequest create() => ListLabelsRequest._();
  @$core.override
  ListLabelsRequest createEmptyInstance() => create();
  static $pb.PbList<ListLabelsRequest> createRepeated() =>
      $pb.PbList<ListLabelsRequest>();
  @$core.pragma('dart2js:noInline')
  static ListLabelsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListLabelsRequest>(create);
  static ListLabelsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeDeprecated => $_getBF(0);
  @$pb.TagNumber(1)
  set includeDeprecated($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeDeprecated() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeDeprecated() => $_clearField(1);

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

  /// 주면 그 라벨의 바로 아래 것만(트리를 한 단계 펼칠 때), 0 = 맨 위 분류만. 안 주면 깊이를 가리지 않는다. query와 함께면 그 안에서만 찾는다
  /// (이때 query는 이름 · code만 본다 — 상위 이름까지 보면 자식이 모두 걸린다)
  @$pb.TagNumber(5)
  $fixnum.Int64 get parentValueId => $_getI64(4);
  @$pb.TagNumber(5)
  set parentValueId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasParentValueId() => $_has(4);
  @$pb.TagNumber(5)
  void clearParentValueId() => $_clearField(5);

  @$pb.TagNumber(6)
  LabelOrder get order => $_getN(5);
  @$pb.TagNumber(6)
  set order(LabelOrder value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasOrder() => $_has(5);
  @$pb.TagNumber(6)
  void clearOrder() => $_clearField(6);

  /// 주면 그 번호의 라벨만(번호 → 이름). 숨긴 라벨도 준다 — 옛 기록에 달려 있을 수 있다. 없는 번호는 빠진다(오류 아님).
  /// 차례는 요청 차례가 아니라 order를 따른다. 다른 조건과 함께면 모두 맞는 것만
  @$pb.TagNumber(7)
  $pb.PbList<$fixnum.Int64> get valueIds => $_getList(6);
}

class ListLabelsResponse extends $pb.GeneratedMessage {
  factory ListLabelsResponse({
    $core.Iterable<LabelValue>? labels,
    $core.String? nextPageToken,
    $core.int? totalCount,
  }) {
    final result = create();
    if (labels != null) result.labels.addAll(labels);
    if (nextPageToken != null) result.nextPageToken = nextPageToken;
    if (totalCount != null) result.totalCount = totalCount;
    return result;
  }

  ListLabelsResponse._();

  factory ListLabelsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListLabelsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListLabelsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..pc<LabelValue>(1, _omitFieldNames ? '' : 'labels', $pb.PbFieldType.PM,
        subBuilder: LabelValue.create)
    ..aOS(2, _omitFieldNames ? '' : 'nextPageToken')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'totalCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLabelsResponse clone() => ListLabelsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLabelsResponse copyWith(void Function(ListLabelsResponse) updates) =>
      super.copyWith((message) => updates(message as ListLabelsResponse))
          as ListLabelsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListLabelsResponse create() => ListLabelsResponse._();
  @$core.override
  ListLabelsResponse createEmptyInstance() => create();
  static $pb.PbList<ListLabelsResponse> createRepeated() =>
      $pb.PbList<ListLabelsResponse>();
  @$core.pragma('dart2js:noInline')
  static ListLabelsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListLabelsResponse>(create);
  static ListLabelsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LabelValue> get labels => $_getList(0);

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

class CreateLabelValueRequest extends $pb.GeneratedMessage {
  factory CreateLabelValueRequest({
    $core.String? name,
    $core.String? description,
    $fixnum.Int64? parentValueId,
    @$core.Deprecated('This field is deprecated.') $core.String? code,
    $core.String? unit,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (parentValueId != null) result.parentValueId = parentValueId;
    if (code != null) result.code = code;
    if (unit != null) result.unit = unit;
    return result;
  }

  CreateLabelValueRequest._();

  factory CreateLabelValueRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateLabelValueRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateLabelValueRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..aInt64(4, _omitFieldNames ? '' : 'parentValueId')
    ..aOS(5, _omitFieldNames ? '' : 'code')
    ..aOS(6, _omitFieldNames ? '' : 'unit')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLabelValueRequest clone() =>
      CreateLabelValueRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLabelValueRequest copyWith(
          void Function(CreateLabelValueRequest) updates) =>
      super.copyWith((message) => updates(message as CreateLabelValueRequest))
          as CreateLabelValueRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateLabelValueRequest create() => CreateLabelValueRequest._();
  @$core.override
  CreateLabelValueRequest createEmptyInstance() => create();
  static $pb.PbList<CreateLabelValueRequest> createRepeated() =>
      $pb.PbList<CreateLabelValueRequest>();
  @$core.pragma('dart2js:noInline')
  static CreateLabelValueRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateLabelValueRequest>(create);
  static CreateLabelValueRequest? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get parentValueId => $_getI64(2);
  @$pb.TagNumber(4)
  set parentValueId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(4)
  $core.bool hasParentValueId() => $_has(2);
  @$pb.TagNumber(4)
  void clearParentValueId() => $_clearField(4);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(5)
  $core.String get code => $_getSZ(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(5)
  set code($core.String value) => $_setString(3, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(5)
  $core.bool hasCode() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(5)
  void clearCode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get unit => $_getSZ(4);
  @$pb.TagNumber(6)
  set unit($core.String value) => $_setString(4, value);
  @$pb.TagNumber(6)
  $core.bool hasUnit() => $_has(4);
  @$pb.TagNumber(6)
  void clearUnit() => $_clearField(6);
}

class CreateLabelValueResponse extends $pb.GeneratedMessage {
  factory CreateLabelValueResponse({
    LabelValue? value,
  }) {
    final result = create();
    if (value != null) result.value = value;
    return result;
  }

  CreateLabelValueResponse._();

  factory CreateLabelValueResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateLabelValueResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateLabelValueResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<LabelValue>(1, _omitFieldNames ? '' : 'value',
        subBuilder: LabelValue.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLabelValueResponse clone() =>
      CreateLabelValueResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLabelValueResponse copyWith(
          void Function(CreateLabelValueResponse) updates) =>
      super.copyWith((message) => updates(message as CreateLabelValueResponse))
          as CreateLabelValueResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateLabelValueResponse create() => CreateLabelValueResponse._();
  @$core.override
  CreateLabelValueResponse createEmptyInstance() => create();
  static $pb.PbList<CreateLabelValueResponse> createRepeated() =>
      $pb.PbList<CreateLabelValueResponse>();
  @$core.pragma('dart2js:noInline')
  static CreateLabelValueResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateLabelValueResponse>(create);
  static CreateLabelValueResponse? _defaultInstance;

  @$pb.TagNumber(1)
  LabelValue get value => $_getN(0);
  @$pb.TagNumber(1)
  set value(LabelValue value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);
  @$pb.TagNumber(1)
  LabelValue ensureValue() => $_ensure(0);
}

class UpdateLabelValueRequest extends $pb.GeneratedMessage {
  factory UpdateLabelValueRequest({
    LabelValue? value,
    $4.FieldMask? updateMask,
  }) {
    final result = create();
    if (value != null) result.value = value;
    if (updateMask != null) result.updateMask = updateMask;
    return result;
  }

  UpdateLabelValueRequest._();

  factory UpdateLabelValueRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateLabelValueRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateLabelValueRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<LabelValue>(1, _omitFieldNames ? '' : 'value',
        subBuilder: LabelValue.create)
    ..aOM<$4.FieldMask>(2, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateLabelValueRequest clone() =>
      UpdateLabelValueRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateLabelValueRequest copyWith(
          void Function(UpdateLabelValueRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateLabelValueRequest))
          as UpdateLabelValueRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateLabelValueRequest create() => UpdateLabelValueRequest._();
  @$core.override
  UpdateLabelValueRequest createEmptyInstance() => create();
  static $pb.PbList<UpdateLabelValueRequest> createRepeated() =>
      $pb.PbList<UpdateLabelValueRequest>();
  @$core.pragma('dart2js:noInline')
  static UpdateLabelValueRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateLabelValueRequest>(create);
  static UpdateLabelValueRequest? _defaultInstance;

  @$pb.TagNumber(1)
  LabelValue get value => $_getN(0);
  @$pb.TagNumber(1)
  set value(LabelValue value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);
  @$pb.TagNumber(1)
  LabelValue ensureValue() => $_ensure(0);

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

class UpdateLabelValueResponse extends $pb.GeneratedMessage {
  factory UpdateLabelValueResponse({
    LabelValue? value,
  }) {
    final result = create();
    if (value != null) result.value = value;
    return result;
  }

  UpdateLabelValueResponse._();

  factory UpdateLabelValueResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateLabelValueResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateLabelValueResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aOM<LabelValue>(1, _omitFieldNames ? '' : 'value',
        subBuilder: LabelValue.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateLabelValueResponse clone() =>
      UpdateLabelValueResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateLabelValueResponse copyWith(
          void Function(UpdateLabelValueResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateLabelValueResponse))
          as UpdateLabelValueResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateLabelValueResponse create() => UpdateLabelValueResponse._();
  @$core.override
  UpdateLabelValueResponse createEmptyInstance() => create();
  static $pb.PbList<UpdateLabelValueResponse> createRepeated() =>
      $pb.PbList<UpdateLabelValueResponse>();
  @$core.pragma('dart2js:noInline')
  static UpdateLabelValueResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateLabelValueResponse>(create);
  static UpdateLabelValueResponse? _defaultInstance;

  @$pb.TagNumber(1)
  LabelValue get value => $_getN(0);
  @$pb.TagNumber(1)
  set value(LabelValue value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasValue() => $_has(0);
  @$pb.TagNumber(1)
  void clearValue() => $_clearField(1);
  @$pb.TagNumber(1)
  LabelValue ensureValue() => $_ensure(0);
}

class DeleteLabelValueRequest extends $pb.GeneratedMessage {
  factory DeleteLabelValueRequest({
    $fixnum.Int64? valueId,
  }) {
    final result = create();
    if (valueId != null) result.valueId = valueId;
    return result;
  }

  DeleteLabelValueRequest._();

  factory DeleteLabelValueRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteLabelValueRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteLabelValueRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'valueId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteLabelValueRequest clone() =>
      DeleteLabelValueRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteLabelValueRequest copyWith(
          void Function(DeleteLabelValueRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteLabelValueRequest))
          as DeleteLabelValueRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteLabelValueRequest create() => DeleteLabelValueRequest._();
  @$core.override
  DeleteLabelValueRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteLabelValueRequest> createRepeated() =>
      $pb.PbList<DeleteLabelValueRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteLabelValueRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteLabelValueRequest>(create);
  static DeleteLabelValueRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get valueId => $_getI64(0);
  @$pb.TagNumber(1)
  set valueId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasValueId() => $_has(0);
  @$pb.TagNumber(1)
  void clearValueId() => $_clearField(1);
}

class DeleteLabelValueResponse extends $pb.GeneratedMessage {
  factory DeleteLabelValueResponse() => create();

  DeleteLabelValueResponse._();

  factory DeleteLabelValueResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteLabelValueResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteLabelValueResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.compose.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteLabelValueResponse clone() =>
      DeleteLabelValueResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteLabelValueResponse copyWith(
          void Function(DeleteLabelValueResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteLabelValueResponse))
          as DeleteLabelValueResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteLabelValueResponse create() => DeleteLabelValueResponse._();
  @$core.override
  DeleteLabelValueResponse createEmptyInstance() => create();
  static $pb.PbList<DeleteLabelValueResponse> createRepeated() =>
      $pb.PbList<DeleteLabelValueResponse>();
  @$core.pragma('dart2js:noInline')
  static DeleteLabelValueResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteLabelValueResponse>(create);
  static DeleteLabelValueResponse? _defaultInstance;
}

class MediaComposeServiceApi {
  final $pb.RpcClient _client;

  MediaComposeServiceApi(this._client);

  /// 타임라인 + 전 트랙 + 클립(+ 클립이 가리키는 Asset)을 한 번에. 아직 편집 안 한 작업이면
  /// 빈 draft 타임라인을 준다(행은 만들지 않음). pass_id를 주면 그 패스 구간과 겹치는 클립만 준다.
  $async.Future<GetTimelineResponse> getTimeline(
          $pb.ClientContext? ctx, GetTimelineRequest request) =>
      _client.invoke<GetTimelineResponse>(ctx, 'MediaComposeService',
          'GetTimeline', request, GetTimelineResponse());
  $async.Future<ListTimelinesResponse> listTimelines(
          $pb.ClientContext? ctx, ListTimelinesRequest request) =>
      _client.invoke<ListTimelinesResponse>(ctx, 'MediaComposeService',
          'ListTimelines', request, ListTimelinesResponse());

  /// name, description
  $async.Future<UpdateTimelineResponse> updateTimeline(
          $pb.ClientContext? ctx, UpdateTimelineRequest request) =>
      _client.invoke<UpdateTimelineResponse>(ctx, 'MediaComposeService',
          'UpdateTimeline', request, UpdateTimelineResponse());

  /// 편집 초기화: 타임라인과 트랙·클립의 행을 실제로 지운다(되돌릴 수 없음. 작업·첨부는 그대로).
  $async.Future<DeleteTimelineResponse> deleteTimeline(
          $pb.ClientContext? ctx, DeleteTimelineRequest request) =>
      _client.invoke<DeleteTimelineResponse>(ctx, 'MediaComposeService',
          'DeleteTimeline', request, DeleteTimelineResponse());
  $async.Future<CreateTrackResponse> createTrack(
          $pb.ClientContext? ctx, CreateTrackRequest request) =>
      _client.invoke<CreateTrackResponse>(ctx, 'MediaComposeService',
          'CreateTrack', request, CreateTrackResponse());

  /// name, order, visible
  $async.Future<UpdateTrackResponse> updateTrack(
          $pb.ClientContext? ctx, UpdateTrackRequest request) =>
      _client.invoke<UpdateTrackResponse>(ctx, 'MediaComposeService',
          'UpdateTrack', request, UpdateTrackResponse());

  /// 행을 실제로 지운다(되돌릴 수 없음). 트랙의 클립도 함께 지워진다.
  $async.Future<DeleteTrackResponse> deleteTrack(
          $pb.ClientContext? ctx, DeleteTrackRequest request) =>
      _client.invoke<DeleteTrackResponse>(ctx, 'MediaComposeService',
          'DeleteTrack', request, DeleteTrackResponse());

  /// 같은 트랙의 클립과 구간이 겹쳐도 된다. source 구간이 Asset 길이를 넘으면 InvalidArgument. source.asset_id가 이 작업에
  /// 첨부되지 않았으면 같은 트랜잭션에서 작업 공용으로 첨부한다.
  $async.Future<CreateClipResponse> createClip(
          $pb.ClientContext? ctx, CreateClipRequest request) =>
      _client.invoke<CreateClipResponse>(ctx, 'MediaComposeService',
          'CreateClip', request, CreateClipResponse());

  /// 클립 하나. include_assets를 주면 그 클립이 가리키는 Asset도. 없으면 NOT_FOUND.
  $async.Future<GetClipResponse> getClip(
          $pb.ClientContext? ctx, GetClipRequest request) =>
      _client.invoke<GetClipResponse>(
          ctx, 'MediaComposeService', 'GetClip', request, GetClipResponse());

  /// 오류 조건·자동 첨부는 CreateClip과 같다. 검수는 여기서 못 한다(ReviewClips) — 고쳐도 검수 상태는 그대로다.
  $async.Future<UpdateClipResponse> updateClip(
          $pb.ClientContext? ctx, UpdateClipRequest request) =>
      _client.invoke<UpdateClipResponse>(ctx, 'MediaComposeService',
          'UpdateClip', request, UpdateClipResponse());

  /// 행을 실제로 지운다(되돌릴 수 없음).
  $async.Future<DeleteClipResponse> deleteClip(
          $pb.ClientContext? ctx, DeleteClipRequest request) =>
      _client.invoke<DeleteClipResponse>(ctx, 'MediaComposeService',
          'DeleteClip', request, DeleteClipResponse());

  /// 도구가 만든 클립(provenance 있음)들의 검수를 켜거나 끈다. 한 트랜잭션 — 하나라도 걸리면 아무것도 안 바뀐다:
  /// 없는 번호 NOT_FOUND, provenance 없는 클립(사람이 놓은 것 · 파일만 놓은 자동 배치) INVALID_ARGUMENT(메시지에 번호).
  /// 켜면 reviewed_by = 부른 계정 · reviewed_at = 지금, 끄면 둘 다 비운다. 이미 같은 상태인 클립은 건드리지 않는다(처음 검수한 사람 유지).
  /// 클립의 updated_at · updated_by는 바뀌지 않는다 — 검수는 임베딩할 내용이 아니라 다시 임베딩하지 않는다.
  /// 고치면서 검수하려면 UpdateClip 뒤에 이것을 부른다. 검수 이력(켜고 끈 사람 · 시각)은 DB 변경 이력에 남는다.
  $async.Future<ReviewClipsResponse> reviewClips(
          $pb.ClientContext? ctx, ReviewClipsRequest request) =>
      _client.invoke<ReviewClipsResponse>(ctx, 'MediaComposeService',
          'ReviewClips', request, ReviewClipsResponse());
}

/// 라벨(통제 어휘). 모든 공사가 같이 쓴다. 쓰인 라벨은 deprecated로 숨기고, 안 쓰인 것만 지울 수 있다.
class LabelServiceApi {
  final $pb.RpcClient _client;

  LabelServiceApi(this._client);

  /// 라벨 전부. 라벨은 한 그루의 트리다: 상위가 없는 것(parent_value_id = 0)이 맨 위 분류(루트)이고 그 아래로 값이 달린다
  /// (에셋 트리와 같은 모양). 평평한 목록으로 주니 parent_value_id로 엮거나,
  /// 요청 parent_value_id로 한 단계씩 펼친다(0 = 맨 위부터, child_count가 0보다 크면 더 펼칠 수 있음).
  $async.Future<ListLabelsResponse> listLabels(
          $pb.ClientContext? ctx, ListLabelsRequest request) =>
      _client.invoke<ListLabelsResponse>(
          ctx, 'LabelService', 'ListLabels', request, ListLabelsResponse());

  /// 라벨을 만든다. name 필수. parent_value_id를 주면 그 아래에, 안 주면 맨 위 분류(루트)로 만든다.
  /// 같은 부모 아래 같은 이름(대소문자 · 띄어쓰기 무시, 숨긴 것 포함)이 있으면 AlreadyExists.
  $async.Future<CreateLabelValueResponse> createLabelValue(
          $pb.ClientContext? ctx, CreateLabelValueRequest request) =>
      _client.invoke<CreateLabelValueResponse>(ctx, 'LabelService',
          'CreateLabelValue', request, CreateLabelValueResponse());

  /// name·deprecated·description·code·unit만 바꿀 수 있다. 이름을 바꿔도 Clip은 value_id로
  /// 가리키므로 따로 갱신할 게 없다. code는 비어 있을 때만 채울 수 있고(정한 뒤에는 못 바꾼다 — 내보낸 데이터의 열·값 이름이다),
  /// unit은 그 라벨을 쓰는 클립이 있으면 FailedPrecondition(이미 넣은 값의 뜻이 바뀐다).
  /// name은 만들 때와 같은 겹침 규칙(AlreadyExists).
  $async.Future<UpdateLabelValueResponse> updateLabelValue(
          $pb.ClientContext? ctx, UpdateLabelValueRequest request) =>
      _client.invoke<UpdateLabelValueResponse>(ctx, 'LabelService',
          'UpdateLabelValue', request, UpdateLabelValueResponse());

  /// 라벨을 지운다(되돌릴 수 없음, delete 권한). 코멘트(지운 것 포함) · 클립이 쓰거나 하위 라벨이 있으면 FailedPrecondition —
  /// 그때는 deprecated로 숨긴다. 없으면 NotFound.
  $async.Future<DeleteLabelValueResponse> deleteLabelValue(
          $pb.ClientContext? ctx, DeleteLabelValueRequest request) =>
      _client.invoke<DeleteLabelValueResponse>(ctx, 'LabelService',
          'DeleteLabelValue', request, DeleteLabelValueResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
