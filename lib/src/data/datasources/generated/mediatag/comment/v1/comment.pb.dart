// This is a generated file - do not edit.
//
// Generated from mediatag/comment/v1/comment.proto.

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
import '../../auth/v1/auth.pb.dart' as $2;
import '../../run/v1/run.pb.dart' as $3;
import 'comment.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'comment.pbenum.dart';

/// 코멘트 = 말(body · 녹음 · 녹화)과 가리키는 곳(targets). 어느 작업인지도 targets에만 있다.
class Comment extends $pb.GeneratedMessage {
  factory Comment({
    $fixnum.Int64? commentId,
    $core.String? body,
    $0.ListValue? context,
    $1.Timestamp? startedAt,
    $1.Timestamp? createdAt,
    $1.Timestamp? updatedAt,
    $2.Author? createdBy,
    $2.Author? updatedBy,
    $core.Iterable<CommentTarget>? targets,
    $fixnum.Int64? parentCommentId,
    $core.int? replyCount,
    $1.Timestamp? deletedAt,
    $core.Iterable<CommentPlacement>? placements,
    CommentOrigin? origin,
    $fixnum.Int64? runId,
    $core.String? externalId,
    $2.Author? author,
    $core.double? confidence,
    $core.Iterable<CommentLabel>? labels,
    $core.String? title,
    $core.Iterable<CommentSource>? sources,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (body != null) result.body = body;
    if (context != null) result.context = context;
    if (startedAt != null) result.startedAt = startedAt;
    if (createdAt != null) result.createdAt = createdAt;
    if (updatedAt != null) result.updatedAt = updatedAt;
    if (createdBy != null) result.createdBy = createdBy;
    if (updatedBy != null) result.updatedBy = updatedBy;
    if (targets != null) result.targets.addAll(targets);
    if (parentCommentId != null) result.parentCommentId = parentCommentId;
    if (replyCount != null) result.replyCount = replyCount;
    if (deletedAt != null) result.deletedAt = deletedAt;
    if (placements != null) result.placements.addAll(placements);
    if (origin != null) result.origin = origin;
    if (runId != null) result.runId = runId;
    if (externalId != null) result.externalId = externalId;
    if (author != null) result.author = author;
    if (confidence != null) result.confidence = confidence;
    if (labels != null) result.labels.addAll(labels);
    if (title != null) result.title = title;
    if (sources != null) result.sources.addAll(sources);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..aOS(4, _omitFieldNames ? '' : 'body')
    ..aOM<$0.ListValue>(7, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$1.Timestamp>(8, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(9, _omitFieldNames ? '' : 'createdAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'updatedAt',
        subBuilder: $1.Timestamp.create)
    ..aOM<$2.Author>(13, _omitFieldNames ? '' : 'createdBy',
        subBuilder: $2.Author.create)
    ..aOM<$2.Author>(14, _omitFieldNames ? '' : 'updatedBy',
        subBuilder: $2.Author.create)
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
    ..e<CommentOrigin>(22, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE,
        defaultOrMaker: CommentOrigin.COMMENT_ORIGIN_UNSPECIFIED,
        valueOf: CommentOrigin.valueOf,
        enumValues: CommentOrigin.values)
    ..aInt64(23, _omitFieldNames ? '' : 'runId')
    ..aOS(24, _omitFieldNames ? '' : 'externalId')
    ..aOM<$2.Author>(25, _omitFieldNames ? '' : 'author',
        subBuilder: $2.Author.create)
    ..a<$core.double>(
        26, _omitFieldNames ? '' : 'confidence', $pb.PbFieldType.OD)
    ..pc<CommentLabel>(28, _omitFieldNames ? '' : 'labels', $pb.PbFieldType.PM,
        subBuilder: CommentLabel.create)
    ..aOS(29, _omitFieldNames ? '' : 'title')
    ..pc<CommentSource>(
        30, _omitFieldNames ? '' : 'sources', $pb.PbFieldType.PM,
        subBuilder: CommentSource.create)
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

  /// 바뀌고, 사람이 고친 뒤면 그대로 둔다). AUTO면 도구가 쓴 설명(누가 썼는지는 origin). 없으면 빈 글
  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(4)
  $core.String get body => $_getSZ(1);
  @$pb.TagNumber(4)
  set body($core.String value) => $_setString(1, value);
  @$pb.TagNumber(4)
  $core.bool hasBody() => $_has(1);
  @$pb.TagNumber(4)
  void clearBody() => $_clearField(4);

  /// 녹화 중(글만이면 쓰는 동안) 보던 페이지 상태의 줄들. 줄마다 {t_ms, screen, job_id?, pass_id?, media?, range?, selected?, view?}
  /// — t_ms(녹화 기준 ms, 첫 줄 0) · screen(quality | pass | multimodal …)은 필수. media = {asset_id, locator}(locator는
  /// Clip source_locator와 같은 규칙), range = {start_ns, end_ns}(작업 시간축), selected = [{clip_id} | {inspection:{table, id}} | {comment_id}],
  /// view = 보여 준 방식. 화면별 screen · selected · view 예시는 설계 §2 "화면별 예(전체)". 서버는 selected · view를 검사하지 않는다.
  @$pb.TagNumber(7)
  $0.ListValue get context => $_getN(2);
  @$pb.TagNumber(7)
  set context($0.ListValue value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasContext() => $_has(2);
  @$pb.TagNumber(7)
  void clearContext() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.ListValue ensureContext() => $_ensure(2);

  @$pb.TagNumber(8)
  $1.Timestamp get startedAt => $_getN(3);
  @$pb.TagNumber(8)
  set startedAt($1.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStartedAt() => $_has(3);
  @$pb.TagNumber(8)
  void clearStartedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $1.Timestamp ensureStartedAt() => $_ensure(3);

  @$pb.TagNumber(9)
  $1.Timestamp get createdAt => $_getN(4);
  @$pb.TagNumber(9)
  set createdAt($1.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasCreatedAt() => $_has(4);
  @$pb.TagNumber(9)
  void clearCreatedAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $1.Timestamp ensureCreatedAt() => $_ensure(4);

  @$pb.TagNumber(10)
  $1.Timestamp get updatedAt => $_getN(5);
  @$pb.TagNumber(10)
  set updatedAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdatedAt() => $_has(5);
  @$pb.TagNumber(10)
  void clearUpdatedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureUpdatedAt() => $_ensure(5);

  @$pb.TagNumber(13)
  $2.Author get createdBy => $_getN(6);
  @$pb.TagNumber(13)
  set createdBy($2.Author value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCreatedBy() => $_has(6);
  @$pb.TagNumber(13)
  void clearCreatedBy() => $_clearField(13);
  @$pb.TagNumber(13)
  $2.Author ensureCreatedBy() => $_ensure(6);

  @$pb.TagNumber(14)
  $2.Author get updatedBy => $_getN(7);
  @$pb.TagNumber(14)
  set updatedBy($2.Author value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdatedBy() => $_has(7);
  @$pb.TagNumber(14)
  void clearUpdatedBy() => $_clearField(14);
  @$pb.TagNumber(14)
  $2.Author ensureUpdatedBy() => $_ensure(7);

  @$pb.TagNumber(16)
  $pb.PbList<CommentTarget> get targets => $_getList(8);

  @$pb.TagNumber(17)
  $fixnum.Int64 get parentCommentId => $_getI64(9);
  @$pb.TagNumber(17)
  set parentCommentId($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(17)
  $core.bool hasParentCommentId() => $_has(9);
  @$pb.TagNumber(17)
  void clearParentCommentId() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.int get replyCount => $_getIZ(10);
  @$pb.TagNumber(18)
  set replyCount($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(18)
  $core.bool hasReplyCount() => $_has(10);
  @$pb.TagNumber(18)
  void clearReplyCount() => $_clearField(18);

  @$pb.TagNumber(19)
  $1.Timestamp get deletedAt => $_getN(11);
  @$pb.TagNumber(19)
  set deletedAt($1.Timestamp value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasDeletedAt() => $_has(11);
  @$pb.TagNumber(19)
  void clearDeletedAt() => $_clearField(19);
  @$pb.TagNumber(19)
  $1.Timestamp ensureDeletedAt() => $_ensure(11);

  @$pb.TagNumber(20)
  $pb.PbList<CommentPlacement> get placements => $_getList(12);

  /// 응답 전용 — 누가 만들었나. AUTO = 도구(오토 태깅)가 만든 것(run_id 있음), 고쳐도 바뀌지 않는다. 사람이 고쳤는지는 updated_by
  @$pb.TagNumber(22)
  CommentOrigin get origin => $_getN(13);
  @$pb.TagNumber(22)
  set origin(CommentOrigin value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasOrigin() => $_has(13);
  @$pb.TagNumber(22)
  void clearOrigin() => $_clearField(22);

  @$pb.TagNumber(23)
  $fixnum.Int64 get runId => $_getI64(14);
  @$pb.TagNumber(23)
  set runId($fixnum.Int64 value) => $_setInt64(14, value);
  @$pb.TagNumber(23)
  $core.bool hasRunId() => $_has(14);
  @$pb.TagNumber(23)
  void clearRunId() => $_clearField(23);

  @$pb.TagNumber(24)
  $core.String get externalId => $_getSZ(15);
  @$pb.TagNumber(24)
  set externalId($core.String value) => $_setString(15, value);
  @$pb.TagNumber(24)
  $core.bool hasExternalId() => $_has(15);
  @$pb.TagNumber(24)
  void clearExternalId() => $_clearField(24);

  /// 응답 전용 — 화면에 보일 작성자. 지정한 계정, 없으면 created_by와 같다(도구가 만든 것이면 빔). created_by는 늘 실제로 입력한 사람 —
  /// 둘의 account_id가 다르면 대신 남긴 코멘트다.
  @$pb.TagNumber(25)
  $2.Author get author => $_getN(16);
  @$pb.TagNumber(25)
  set author($2.Author value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasAuthor() => $_has(16);
  @$pb.TagNumber(25)
  void clearAuthor() => $_clearField(25);
  @$pb.TagNumber(25)
  $2.Author ensureAuthor() => $_ensure(16);

  /// 응답 전용 — 도구가 처음 낸 결과의 신뢰도 0~1(AUTO만, 도구가 안 주면 없음). 사람이 라벨 · 대상을 고쳐도 그대로라 고친 태그(updated_by)에는 뜻이 없다
  @$pb.TagNumber(26)
  $core.double get confidence => $_getN(17);
  @$pb.TagNumber(26)
  set confidence($core.double value) => $_setDouble(17, value);
  @$pb.TagNumber(26)
  $core.bool hasConfidence() => $_has(17);
  @$pb.TagNumber(26)
  void clearConfidence() => $_clearField(26);

  @$pb.TagNumber(28)
  $pb.PbList<CommentLabel> get labels => $_getList(18);

  @$pb.TagNumber(29)
  $core.String get title => $_getSZ(19);
  @$pb.TagNumber(29)
  set title($core.String value) => $_setString(19, value);
  @$pb.TagNumber(29)
  $core.bool hasTitle() => $_has(19);
  @$pb.TagNumber(29)
  void clearTitle() => $_clearField(29);

  /// 응답 전용 — body의 원본(음성 · 영상 · STT), 종류마다 몇 개든. 올린 순서이고 STT는 그 음성 · 영상 바로 다음. 글만이면 빔
  @$pb.TagNumber(30)
  $pb.PbList<CommentSource> get sources => $_getList(20);
}

/// 코멘트 원본 하나. 파일은 AssetService.GetAsset(asset_id)로 연다. 에셋 목록(ListAssets)에는 나오지 않는다.
class CommentSource extends $pb.GeneratedMessage {
  factory CommentSource({
    CommentSourceKind? kind,
    $fixnum.Int64? assetId,
    $fixnum.Int64? fromAssetId,
    $3.Run? run,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (assetId != null) result.assetId = assetId;
    if (fromAssetId != null) result.fromAssetId = fromAssetId;
    if (run != null) result.run = run;
    return result;
  }

  CommentSource._();

  factory CommentSource.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommentSource.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentSource',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..e<CommentSourceKind>(1, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: CommentSourceKind.COMMENT_SOURCE_KIND_UNSPECIFIED,
        valueOf: CommentSourceKind.valueOf,
        enumValues: CommentSourceKind.values)
    ..aInt64(2, _omitFieldNames ? '' : 'assetId')
    ..aInt64(3, _omitFieldNames ? '' : 'fromAssetId')
    ..aOM<$3.Run>(4, _omitFieldNames ? '' : 'run', subBuilder: $3.Run.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentSource clone() => CommentSource()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentSource copyWith(void Function(CommentSource) updates) =>
      super.copyWith((message) => updates(message as CommentSource))
          as CommentSource;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommentSource create() => CommentSource._();
  @$core.override
  CommentSource createEmptyInstance() => create();
  static $pb.PbList<CommentSource> createRepeated() =>
      $pb.PbList<CommentSource>();
  @$core.pragma('dart2js:noInline')
  static CommentSource getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentSource>(create);
  static CommentSource? _defaultInstance;

  @$pb.TagNumber(1)
  CommentSourceKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(CommentSourceKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get assetId => $_getI64(1);
  @$pb.TagNumber(2)
  set assetId($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAssetId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssetId() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get fromAssetId => $_getI64(2);
  @$pb.TagNumber(3)
  set fromAssetId($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromAssetId() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromAssetId() => $_clearField(3);

  @$pb.TagNumber(4)
  $3.Run get run => $_getN(3);
  @$pb.TagNumber(4)
  set run($3.Run value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRun() => $_has(3);
  @$pb.TagNumber(4)
  void clearRun() => $_clearField(4);
  @$pb.TagNumber(4)
  $3.Run ensureRun() => $_ensure(3);
}

/// 코멘트에 달린 라벨 하나.
class CommentLabel extends $pb.GeneratedMessage {
  factory CommentLabel({
    $fixnum.Int64? labelValueId,
    $core.Iterable<$core.String>? path,
  }) {
    final result = create();
    if (labelValueId != null) result.labelValueId = labelValueId;
    if (path != null) result.path.addAll(path);
    return result;
  }

  CommentLabel._();

  factory CommentLabel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommentLabel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentLabel',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'labelValueId')
    ..pPS(2, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentLabel clone() => CommentLabel()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommentLabel copyWith(void Function(CommentLabel) updates) =>
      super.copyWith((message) => updates(message as CommentLabel))
          as CommentLabel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommentLabel create() => CommentLabel._();
  @$core.override
  CommentLabel createEmptyInstance() => create();
  static $pb.PbList<CommentLabel> createRepeated() =>
      $pb.PbList<CommentLabel>();
  @$core.pragma('dart2js:noInline')
  static CommentLabel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommentLabel>(create);
  static CommentLabel? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get labelValueId => $_getI64(0);
  @$pb.TagNumber(1)
  set labelValueId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabelValueId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabelValueId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get path => $_getList(1);
}

enum CommentTarget_Target {
  asset,
  timeline,
  clipId,
  inspection,
  clipRange,
  job,
  passId,
  commentId,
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
    $fixnum.Int64? commentId,
    $fixnum.Int64? jobId,
    $fixnum.Int64? targetId,
  }) {
    final result = create();
    if (asset != null) result.asset = asset;
    if (timeline != null) result.timeline = timeline;
    if (clipId != null) result.clipId = clipId;
    if (inspection != null) result.inspection = inspection;
    if (clipRange != null) result.clipRange = clipRange;
    if (job != null) result.job = job;
    if (passId != null) result.passId = passId;
    if (commentId != null) result.commentId = commentId;
    if (jobId != null) result.jobId = jobId;
    if (targetId != null) result.targetId = targetId;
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
    8: CommentTarget_Target.commentId,
    0: CommentTarget_Target.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommentTarget',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3, 4, 5, 6, 7, 8])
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
    ..aInt64(8, _omitFieldNames ? '' : 'commentId')
    ..aInt64(10, _omitFieldNames ? '' : 'jobId')
    ..aInt64(11, _omitFieldNames ? '' : 'targetId')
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

  @$pb.TagNumber(8)
  $fixnum.Int64 get commentId => $_getI64(7);
  @$pb.TagNumber(8)
  set commentId($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCommentId() => $_has(7);
  @$pb.TagNumber(8)
  void clearCommentId() => $_clearField(8);

  /// 이 대상의 작업. job · pass · timeline · inspection은 필수, clip · clip_range는 서버가 클립에서 채움, asset은 선택
  /// (주면 그 작업의 첨부여야 하고 그 작업에서만 그 자리에 그림, 비우면 에셋이 놓인 모든 곳). pass는 비우면 패스에서 채움.
  @$pb.TagNumber(10)
  $fixnum.Int64 get jobId => $_getI64(8);
  @$pb.TagNumber(10)
  set jobId($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(10)
  $core.bool hasJobId() => $_has(8);
  @$pb.TagNumber(10)
  void clearJobId() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get targetId => $_getI64(9);
  @$pb.TagNumber(11)
  set targetId($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(11)
  $core.bool hasTargetId() => $_has(9);
  @$pb.TagNumber(11)
  void clearTargetId() => $_clearField(11);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
    $core.String? body,
    $0.ListValue? context,
    $1.Timestamp? startedAt,
    $core.Iterable<CommentTarget>? targets,
    $fixnum.Int64? parentCommentId,
    $fixnum.Int64? authorAccountId,
    $core.Iterable<$fixnum.Int64>? labelValueIds,
    $core.String? title,
    $core.Iterable<$fixnum.Int64>? sourceAssetIds,
  }) {
    final result = create();
    if (body != null) result.body = body;
    if (context != null) result.context = context;
    if (startedAt != null) result.startedAt = startedAt;
    if (targets != null) result.targets.addAll(targets);
    if (parentCommentId != null) result.parentCommentId = parentCommentId;
    if (authorAccountId != null) result.authorAccountId = authorAccountId;
    if (labelValueIds != null) result.labelValueIds.addAll(labelValueIds);
    if (title != null) result.title = title;
    if (sourceAssetIds != null) result.sourceAssetIds.addAll(sourceAssetIds);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aOS(3, _omitFieldNames ? '' : 'body')
    ..aOM<$0.ListValue>(6, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $1.Timestamp.create)
    ..pc<CommentTarget>(9, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..aInt64(10, _omitFieldNames ? '' : 'parentCommentId')
    ..aInt64(12, _omitFieldNames ? '' : 'authorAccountId')
    ..p<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'labelValueIds', $pb.PbFieldType.K6)
    ..aOS(14, _omitFieldNames ? '' : 'title')
    ..p<$fixnum.Int64>(
        15, _omitFieldNames ? '' : 'sourceAssetIds', $pb.PbFieldType.K6)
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

  @$pb.TagNumber(3)
  $core.String get body => $_getSZ(0);
  @$pb.TagNumber(3)
  set body($core.String value) => $_setString(0, value);
  @$pb.TagNumber(3)
  $core.bool hasBody() => $_has(0);
  @$pb.TagNumber(3)
  void clearBody() => $_clearField(3);

  @$pb.TagNumber(6)
  $0.ListValue get context => $_getN(1);
  @$pb.TagNumber(6)
  set context($0.ListValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasContext() => $_has(1);
  @$pb.TagNumber(6)
  void clearContext() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.ListValue ensureContext() => $_ensure(1);

  @$pb.TagNumber(7)
  $1.Timestamp get startedAt => $_getN(2);
  @$pb.TagNumber(7)
  set startedAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasStartedAt() => $_has(2);
  @$pb.TagNumber(7)
  void clearStartedAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureStartedAt() => $_ensure(2);

  @$pb.TagNumber(9)
  $pb.PbList<CommentTarget> get targets => $_getList(3);

  @$pb.TagNumber(10)
  $fixnum.Int64 get parentCommentId => $_getI64(4);
  @$pb.TagNumber(10)
  set parentCommentId($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(10)
  $core.bool hasParentCommentId() => $_has(4);
  @$pb.TagNumber(10)
  void clearParentCommentId() => $_clearField(10);

  /// 작성자로 지정할 계정(AuthService.ListAssignableAuthors). 0이나 내 계정이면 내가 작성자. 다른 계정이면 권한 comment.author가 필요(없으면 PermissionDenied).
  @$pb.TagNumber(12)
  $fixnum.Int64 get authorAccountId => $_getI64(5);
  @$pb.TagNumber(12)
  set authorAccountId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(12)
  $core.bool hasAuthorAccountId() => $_has(5);
  @$pb.TagNumber(12)
  void clearAuthorAccountId() => $_clearField(12);

  @$pb.TagNumber(13)
  $pb.PbList<$fixnum.Int64> get labelValueIds => $_getList(6);

  @$pb.TagNumber(14)
  $core.String get title => $_getSZ(7);
  @$pb.TagNumber(14)
  set title($core.String value) => $_setString(7, value);
  @$pb.TagNumber(14)
  $core.bool hasTitle() => $_has(7);
  @$pb.TagNumber(14)
  void clearTitle() => $_clearField(14);

  /// 선택 — 이미 올린 음성 · 영상 에셋, 몇 개든. 보통은 비우고 업로드 metadata의 commentId로 붙인다
  @$pb.TagNumber(15)
  $pb.PbList<$fixnum.Int64> get sourceAssetIds => $_getList(8);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
    $core.Iterable<CommentTarget>? targets,
    $0.ListValue? context,
    $4.FieldMask? updateMask,
    $fixnum.Int64? authorAccountId,
    $core.Iterable<$fixnum.Int64>? labelValueIds,
    $core.String? title,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (body != null) result.body = body;
    if (targets != null) result.targets.addAll(targets);
    if (context != null) result.context = context;
    if (updateMask != null) result.updateMask = updateMask;
    if (authorAccountId != null) result.authorAccountId = authorAccountId;
    if (labelValueIds != null) result.labelValueIds.addAll(labelValueIds);
    if (title != null) result.title = title;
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..aOS(2, _omitFieldNames ? '' : 'body')
    ..pc<CommentTarget>(4, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..aOM<$0.ListValue>(6, _omitFieldNames ? '' : 'context',
        subBuilder: $0.ListValue.create)
    ..aOM<$4.FieldMask>(7, _omitFieldNames ? '' : 'updateMask',
        subBuilder: $4.FieldMask.create)
    ..aInt64(8, _omitFieldNames ? '' : 'authorAccountId')
    ..p<$fixnum.Int64>(
        9, _omitFieldNames ? '' : 'labelValueIds', $pb.PbFieldType.K6)
    ..aOS(10, _omitFieldNames ? '' : 'title')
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

  @$pb.TagNumber(4)
  $pb.PbList<CommentTarget> get targets => $_getList(2);

  @$pb.TagNumber(6)
  $0.ListValue get context => $_getN(3);
  @$pb.TagNumber(6)
  set context($0.ListValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasContext() => $_has(3);
  @$pb.TagNumber(6)
  void clearContext() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.ListValue ensureContext() => $_ensure(3);

  @$pb.TagNumber(7)
  $4.FieldMask get updateMask => $_getN(4);
  @$pb.TagNumber(7)
  set updateMask($4.FieldMask value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdateMask() => $_has(4);
  @$pb.TagNumber(7)
  void clearUpdateMask() => $_clearField(7);
  @$pb.TagNumber(7)
  $4.FieldMask ensureUpdateMask() => $_ensure(4);

  @$pb.TagNumber(8)
  $fixnum.Int64 get authorAccountId => $_getI64(5);
  @$pb.TagNumber(8)
  set authorAccountId($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(8)
  $core.bool hasAuthorAccountId() => $_has(5);
  @$pb.TagNumber(8)
  void clearAuthorAccountId() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<$fixnum.Int64> get labelValueIds => $_getList(6);

  @$pb.TagNumber(10)
  $core.String get title => $_getSZ(7);
  @$pb.TagNumber(10)
  set title($core.String value) => $_setString(7, value);
  @$pb.TagNumber(10)
  $core.bool hasTitle() => $_has(7);
  @$pb.TagNumber(10)
  void clearTitle() => $_clearField(10);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
    $core.Iterable<$fixnum.Int64>? labelValueIds,
    CommentOrigin? origin,
    $core.String? bodyQuery,
    $core.String? authorQuery,
    $fixnum.Int64? targetCommentId,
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
    if (labelValueIds != null) result.labelValueIds.addAll(labelValueIds);
    if (origin != null) result.origin = origin;
    if (bodyQuery != null) result.bodyQuery = bodyQuery;
    if (authorQuery != null) result.authorQuery = authorQuery;
    if (targetCommentId != null) result.targetCommentId = targetCommentId;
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
    ..p<$fixnum.Int64>(
        15, _omitFieldNames ? '' : 'labelValueIds', $pb.PbFieldType.K6)
    ..e<CommentOrigin>(16, _omitFieldNames ? '' : 'origin', $pb.PbFieldType.OE,
        defaultOrMaker: CommentOrigin.COMMENT_ORIGIN_UNSPECIFIED,
        valueOf: CommentOrigin.valueOf,
        enumValues: CommentOrigin.values)
    ..aOS(17, _omitFieldNames ? '' : 'bodyQuery')
    ..aOS(18, _omitFieldNames ? '' : 'authorQuery')
    ..aInt64(19, _omitFieldNames ? '' : 'targetCommentId')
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

  /// job_id와 함께 — 대상이 그 패스에 드는 것(pass 대상, 위치가 패스 구간에 걸친 클립 · 타임라인 대상, 그 패스로 첨부된 에셋 대상)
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

  /// 이 라벨들이나 그 아래 라벨이 하나라도 달린 것만(태그 트랙 = 판단 묶음 context · reasoning · action · result의 맨 위 id들). 비면 거르지 않음
  @$pb.TagNumber(15)
  $pb.PbList<$fixnum.Int64> get labelValueIds => $_getList(13);

  @$pb.TagNumber(16)
  CommentOrigin get origin => $_getN(14);
  @$pb.TagNumber(16)
  set origin(CommentOrigin value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasOrigin() => $_has(14);
  @$pb.TagNumber(16)
  void clearOrigin() => $_clearField(16);

  @$pb.TagNumber(17)
  $core.String get bodyQuery => $_getSZ(15);
  @$pb.TagNumber(17)
  set bodyQuery($core.String value) => $_setString(15, value);
  @$pb.TagNumber(17)
  $core.bool hasBodyQuery() => $_has(15);
  @$pb.TagNumber(17)
  void clearBodyQuery() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get authorQuery => $_getSZ(16);
  @$pb.TagNumber(18)
  set authorQuery($core.String value) => $_setString(16, value);
  @$pb.TagNumber(18)
  $core.bool hasAuthorQuery() => $_has(16);
  @$pb.TagNumber(18)
  void clearAuthorQuery() => $_clearField(18);

  @$pb.TagNumber(19)
  $fixnum.Int64 get targetCommentId => $_getI64(17);
  @$pb.TagNumber(19)
  set targetCommentId($fixnum.Int64 value) => $_setInt64(17, value);
  @$pb.TagNumber(19)
  $core.bool hasTargetCommentId() => $_has(17);
  @$pb.TagNumber(19)
  void clearTargetCommentId() => $_clearField(19);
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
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

class AddCommentTargetsRequest extends $pb.GeneratedMessage {
  factory AddCommentTargetsRequest({
    $fixnum.Int64? commentId,
    $core.Iterable<CommentTarget>? targets,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (targets != null) result.targets.addAll(targets);
    return result;
  }

  AddCommentTargetsRequest._();

  factory AddCommentTargetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddCommentTargetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddCommentTargetsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..pc<CommentTarget>(2, _omitFieldNames ? '' : 'targets', $pb.PbFieldType.PM,
        subBuilder: CommentTarget.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentTargetsRequest clone() =>
      AddCommentTargetsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentTargetsRequest copyWith(
          void Function(AddCommentTargetsRequest) updates) =>
      super.copyWith((message) => updates(message as AddCommentTargetsRequest))
          as AddCommentTargetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddCommentTargetsRequest create() => AddCommentTargetsRequest._();
  @$core.override
  AddCommentTargetsRequest createEmptyInstance() => create();
  static $pb.PbList<AddCommentTargetsRequest> createRepeated() =>
      $pb.PbList<AddCommentTargetsRequest>();
  @$core.pragma('dart2js:noInline')
  static AddCommentTargetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentTargetsRequest>(create);
  static AddCommentTargetsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<CommentTarget> get targets => $_getList(1);
}

class AddCommentTargetsResponse extends $pb.GeneratedMessage {
  factory AddCommentTargetsResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  AddCommentTargetsResponse._();

  factory AddCommentTargetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddCommentTargetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddCommentTargetsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentTargetsResponse clone() =>
      AddCommentTargetsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentTargetsResponse copyWith(
          void Function(AddCommentTargetsResponse) updates) =>
      super.copyWith((message) => updates(message as AddCommentTargetsResponse))
          as AddCommentTargetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddCommentTargetsResponse create() => AddCommentTargetsResponse._();
  @$core.override
  AddCommentTargetsResponse createEmptyInstance() => create();
  static $pb.PbList<AddCommentTargetsResponse> createRepeated() =>
      $pb.PbList<AddCommentTargetsResponse>();
  @$core.pragma('dart2js:noInline')
  static AddCommentTargetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentTargetsResponse>(create);
  static AddCommentTargetsResponse? _defaultInstance;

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

class RemoveCommentTargetsRequest extends $pb.GeneratedMessage {
  factory RemoveCommentTargetsRequest({
    $fixnum.Int64? commentId,
    $core.Iterable<$fixnum.Int64>? targetIds,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (targetIds != null) result.targetIds.addAll(targetIds);
    return result;
  }

  RemoveCommentTargetsRequest._();

  factory RemoveCommentTargetsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveCommentTargetsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveCommentTargetsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..p<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'targetIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentTargetsRequest clone() =>
      RemoveCommentTargetsRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentTargetsRequest copyWith(
          void Function(RemoveCommentTargetsRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveCommentTargetsRequest))
          as RemoveCommentTargetsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveCommentTargetsRequest create() =>
      RemoveCommentTargetsRequest._();
  @$core.override
  RemoveCommentTargetsRequest createEmptyInstance() => create();
  static $pb.PbList<RemoveCommentTargetsRequest> createRepeated() =>
      $pb.PbList<RemoveCommentTargetsRequest>();
  @$core.pragma('dart2js:noInline')
  static RemoveCommentTargetsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveCommentTargetsRequest>(create);
  static RemoveCommentTargetsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get targetIds => $_getList(1);
}

class RemoveCommentTargetsResponse extends $pb.GeneratedMessage {
  factory RemoveCommentTargetsResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  RemoveCommentTargetsResponse._();

  factory RemoveCommentTargetsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveCommentTargetsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveCommentTargetsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentTargetsResponse clone() =>
      RemoveCommentTargetsResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentTargetsResponse copyWith(
          void Function(RemoveCommentTargetsResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveCommentTargetsResponse))
          as RemoveCommentTargetsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveCommentTargetsResponse create() =>
      RemoveCommentTargetsResponse._();
  @$core.override
  RemoveCommentTargetsResponse createEmptyInstance() => create();
  static $pb.PbList<RemoveCommentTargetsResponse> createRepeated() =>
      $pb.PbList<RemoveCommentTargetsResponse>();
  @$core.pragma('dart2js:noInline')
  static RemoveCommentTargetsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveCommentTargetsResponse>(create);
  static RemoveCommentTargetsResponse? _defaultInstance;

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

class AddCommentSourcesRequest extends $pb.GeneratedMessage {
  factory AddCommentSourcesRequest({
    $fixnum.Int64? commentId,
    $core.Iterable<$fixnum.Int64>? assetIds,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (assetIds != null) result.assetIds.addAll(assetIds);
    return result;
  }

  AddCommentSourcesRequest._();

  factory AddCommentSourcesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddCommentSourcesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddCommentSourcesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'assetIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentSourcesRequest clone() =>
      AddCommentSourcesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentSourcesRequest copyWith(
          void Function(AddCommentSourcesRequest) updates) =>
      super.copyWith((message) => updates(message as AddCommentSourcesRequest))
          as AddCommentSourcesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddCommentSourcesRequest create() => AddCommentSourcesRequest._();
  @$core.override
  AddCommentSourcesRequest createEmptyInstance() => create();
  static $pb.PbList<AddCommentSourcesRequest> createRepeated() =>
      $pb.PbList<AddCommentSourcesRequest>();
  @$core.pragma('dart2js:noInline')
  static AddCommentSourcesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentSourcesRequest>(create);
  static AddCommentSourcesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get assetIds => $_getList(1);
}

class AddCommentSourcesResponse extends $pb.GeneratedMessage {
  factory AddCommentSourcesResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  AddCommentSourcesResponse._();

  factory AddCommentSourcesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AddCommentSourcesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddCommentSourcesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentSourcesResponse clone() =>
      AddCommentSourcesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddCommentSourcesResponse copyWith(
          void Function(AddCommentSourcesResponse) updates) =>
      super.copyWith((message) => updates(message as AddCommentSourcesResponse))
          as AddCommentSourcesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AddCommentSourcesResponse create() => AddCommentSourcesResponse._();
  @$core.override
  AddCommentSourcesResponse createEmptyInstance() => create();
  static $pb.PbList<AddCommentSourcesResponse> createRepeated() =>
      $pb.PbList<AddCommentSourcesResponse>();
  @$core.pragma('dart2js:noInline')
  static AddCommentSourcesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddCommentSourcesResponse>(create);
  static AddCommentSourcesResponse? _defaultInstance;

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

class RemoveCommentSourcesRequest extends $pb.GeneratedMessage {
  factory RemoveCommentSourcesRequest({
    $fixnum.Int64? commentId,
    $core.Iterable<$fixnum.Int64>? assetIds,
  }) {
    final result = create();
    if (commentId != null) result.commentId = commentId;
    if (assetIds != null) result.assetIds.addAll(assetIds);
    return result;
  }

  RemoveCommentSourcesRequest._();

  factory RemoveCommentSourcesRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveCommentSourcesRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveCommentSourcesRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aInt64(1, _omitFieldNames ? '' : 'commentId')
    ..p<$fixnum.Int64>(2, _omitFieldNames ? '' : 'assetIds', $pb.PbFieldType.K6)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentSourcesRequest clone() =>
      RemoveCommentSourcesRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentSourcesRequest copyWith(
          void Function(RemoveCommentSourcesRequest) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveCommentSourcesRequest))
          as RemoveCommentSourcesRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveCommentSourcesRequest create() =>
      RemoveCommentSourcesRequest._();
  @$core.override
  RemoveCommentSourcesRequest createEmptyInstance() => create();
  static $pb.PbList<RemoveCommentSourcesRequest> createRepeated() =>
      $pb.PbList<RemoveCommentSourcesRequest>();
  @$core.pragma('dart2js:noInline')
  static RemoveCommentSourcesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveCommentSourcesRequest>(create);
  static RemoveCommentSourcesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get commentId => $_getI64(0);
  @$pb.TagNumber(1)
  set commentId($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommentId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$fixnum.Int64> get assetIds => $_getList(1);
}

class RemoveCommentSourcesResponse extends $pb.GeneratedMessage {
  factory RemoveCommentSourcesResponse({
    Comment? comment,
  }) {
    final result = create();
    if (comment != null) result.comment = comment;
    return result;
  }

  RemoveCommentSourcesResponse._();

  factory RemoveCommentSourcesResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveCommentSourcesResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveCommentSourcesResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'mediatag.comment.v1'),
      createEmptyInstance: create)
    ..aOM<Comment>(1, _omitFieldNames ? '' : 'comment',
        subBuilder: Comment.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentSourcesResponse clone() =>
      RemoveCommentSourcesResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommentSourcesResponse copyWith(
          void Function(RemoveCommentSourcesResponse) updates) =>
      super.copyWith(
              (message) => updates(message as RemoveCommentSourcesResponse))
          as RemoveCommentSourcesResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveCommentSourcesResponse create() =>
      RemoveCommentSourcesResponse._();
  @$core.override
  RemoveCommentSourcesResponse createEmptyInstance() => create();
  static $pb.PbList<RemoveCommentSourcesResponse> createRepeated() =>
      $pb.PbList<RemoveCommentSourcesResponse>();
  @$core.pragma('dart2js:noInline')
  static RemoveCommentSourcesResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveCommentSourcesResponse>(create);
  static RemoveCommentSourcesResponse? _defaultInstance;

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

class CommentServiceApi {
  final $pb.RpcClient _client;

  CommentServiceApi(this._client);

  /// 코멘트를 만든다. 원본이 있으면(source_asset_ids) 서버가 STT를 걸고 끝나면 받아쓴 글을 body 아래에 이어 붙인다 — 화면은 기다리지 않고 sources의 STT 줄로 상태를 본다.
  /// STT는 음성마다, 영상은 그 코멘트에 음성이 없을 때만(같은 녹화의 음성 · 영상을 둘 다 올려도 글이 두 번 붙지 않게). 소리 트랙이 없는 영상은
  /// 건너뛴다(sources에 STT 줄이 없음). 소리는 있는데 말이 없으면 STT는 SUCCEEDED이고 body는 그대로다.
  /// 글도 녹화도 없이 만들 수 있다(녹화 대기 — 녹화 시작 때 만들고 업로드 commentId로 붙인다). 답글은 parent_comment_id(대상은 InvalidArgument, 라벨은 받음).
  /// 작업 · 패스 화면에서 단 말은 job · pass 대상으로 보낸다. 서버는 context로 대상 · 답글을 정하지 않는다.
  /// InvalidArgument: 원본이 음성 · 영상이 아님 · 같은 원본 두 번, 녹화가 있는데 context가 비었거나 모양이 틀림, started_at이 필요한데 없음,
  ///   같은 대상 두 번 · 대상이 그 작업의 것이 아님, 없는 라벨 · 같은 라벨 두 번, 제목이 여러 줄이거나 200자를 넘음 · 답글에 제목.
  $async.Future<CreateCommentResponse> createComment(
          $pb.ClientContext? ctx, CreateCommentRequest request) =>
      _client.invoke<CreateCommentResponse>(ctx, 'CommentService',
          'CreateComment', request, CreateCommentResponse());

  /// update_mask(필수)의 칸만 고친다: title(답글은 InvalidArgument) · body · targets(통째 바꾸기 — 순서 바꾸기용, 빈 목록은 InvalidArgument) · label_value_ids(통째 바꾸기, 빈 목록 = 다 뗌) · context ·
  /// author_account_id(권한 comment.author). 녹화는 고치지 않는다. 답글의 targets는 InvalidArgument(라벨은 받음).
  /// 도구가 만든 코멘트(origin AUTO)의 title · body는 InvalidArgument — 고칠 수 있는 것은 라벨 · 대상(= 정정), 사람의 말은 답글로.
  $async.Future<UpdateCommentResponse> updateComment(
          $pb.ClientContext? ctx, UpdateCommentRequest request) =>
      _client.invoke<UpdateCommentResponse>(ctx, 'CommentService',
          'UpdateComment', request, UpdateCommentResponse());

  /// 대상을 뒤에 이어 붙인다. 답글 · 같은 대상 두 번은 InvalidArgument.
  $async.Future<AddCommentTargetsResponse> addCommentTargets(
          $pb.ClientContext? ctx, AddCommentTargetsRequest request) =>
      _client.invoke<AddCommentTargetsResponse>(ctx, 'CommentService',
          'AddCommentTargets', request, AddCommentTargetsResponse());

  /// 대상을 번호(CommentTarget.target_id)로 뺀다. 이 코멘트의 대상이 아닌 번호가 하나라도 있으면 InvalidArgument(아무것도 안 뺌).
  $async.Future<RemoveCommentTargetsResponse> removeCommentTargets(
          $pb.ClientContext? ctx, RemoveCommentTargetsRequest request) =>
      _client.invoke<RemoveCommentTargetsResponse>(ctx, 'CommentService',
          'RemoveCommentTargets', request, RemoveCommentTargetsResponse());

  /// 이미 올린 음성 · 영상을 코멘트 원본에 더한다(모두 아니면 아무것도). 새로 올리는 파일은 업로드 metadata의 commentId로 — 이것은 업로드의 붙이기만
  /// 실패했을 때나 있던 에셋을 쓸 때. 빈 장비 · 주제 · 상황 채우기와 STT는 업로드로 붙일 때와 같다.
  /// InvalidArgument: 비었음 · 음성 · 영상이 아님 · 없는 에셋. FailedPrecondition: 이미 그 코멘트의 원본 · 없거나 지운 코멘트.
  $async.Future<AddCommentSourcesResponse> addCommentSources(
          $pb.ClientContext? ctx, AddCommentSourcesRequest request) =>
      _client.invoke<AddCommentSourcesResponse>(ctx, 'CommentService',
          'AddCommentSources', request, AddCommentSourcesResponse());

  /// 원본을 음성 · 영상 에셋 번호로 뺀다. 이 코멘트의 원본이 아닌 번호가 하나라도 있으면 InvalidArgument(아무것도 안 뺌).
  /// 그 파일을 받아쓴 글도 body에서 지운다 — 사람이 고쳤으면 남긴다. 파일은 지우지 않는다(에셋 목록에 나옴, 지우려면 AssetService.DeleteAsset).
  /// 도는 중이던 STT는 끝나도 이 코멘트에 붙지 않는다. 다 빼서 글 · 제목 · 라벨도 없으면 녹화 대기가 되어 목록에서 빠진다.
  $async.Future<RemoveCommentSourcesResponse> removeCommentSources(
          $pb.ClientContext? ctx, RemoveCommentSourcesRequest request) =>
      _client.invoke<RemoveCommentSourcesResponse>(ctx, 'CommentService',
          'RemoveCommentSources', request, RemoveCommentSourcesResponse());

  /// 코멘트 한 건(답글 · 녹화 대기 · 지운 코멘트도). 없으면 NotFound. placements는 비어 있다(ListComments include_placements로).
  $async.Future<GetCommentResponse> getComment(
          $pb.ClientContext? ctx, GetCommentRequest request) =>
      _client.invoke<GetCommentResponse>(
          ctx, 'CommentService', 'GetComment', request, GetCommentResponse());

  /// 조건(모두 AND): 작업 · 패스(대상 기준) · 대상(에셋 · 클립 · 검사 행 · 코멘트) · 답글(comment_id). 조건이 없으면 전체.
  /// 답글이 아닌 원 코멘트만 준다(답글은 comment_id로, 오래된 것 먼저). 원 코멘트는 최신 먼저. 녹화 대기는 include_pending일 때만.
  $async.Future<ListCommentsResponse> listComments(
          $pb.ClientContext? ctx, ListCommentsRequest request) =>
      _client.invoke<ListCommentsResponse>(ctx, 'CommentService',
          'ListComments', request, ListCommentsResponse());

  /// 코멘트를 지운다. 답글이 있거나 다른 코멘트의 대상이면 행을 남기고 deleted_at을 채운 뒤 글 · 녹화 연결을 비운다. 녹화 에셋은 남는다(원본이 아니게 되어 에셋 목록에 나온다).
  /// AssetService DeleteAsset · DetachAsset은 코멘트가 쓰는 녹화면 FailedPrecondition이다.
  $async.Future<DeleteCommentResponse> deleteComment(
          $pb.ClientContext? ctx, DeleteCommentRequest request) =>
      _client.invoke<DeleteCommentResponse>(ctx, 'CommentService',
          'DeleteComment', request, DeleteCommentResponse());
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
