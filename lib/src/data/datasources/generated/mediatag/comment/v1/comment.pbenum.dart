// This is a generated file - do not edit.
//
// Generated from mediatag/comment/v1/comment.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class CommentSourceKind extends $pb.ProtobufEnum {
  static const CommentSourceKind COMMENT_SOURCE_KIND_UNSPECIFIED =
      CommentSourceKind._(
          0, _omitEnumNames ? '' : 'COMMENT_SOURCE_KIND_UNSPECIFIED');
  static const CommentSourceKind COMMENT_SOURCE_KIND_AUDIO =
      CommentSourceKind._(1, _omitEnumNames ? '' : 'COMMENT_SOURCE_KIND_AUDIO');
  static const CommentSourceKind COMMENT_SOURCE_KIND_VIDEO =
      CommentSourceKind._(2, _omitEnumNames ? '' : 'COMMENT_SOURCE_KIND_VIDEO');
  static const CommentSourceKind COMMENT_SOURCE_KIND_STT =
      CommentSourceKind._(3, _omitEnumNames ? '' : 'COMMENT_SOURCE_KIND_STT');

  static const $core.List<CommentSourceKind> values = <CommentSourceKind>[
    COMMENT_SOURCE_KIND_UNSPECIFIED,
    COMMENT_SOURCE_KIND_AUDIO,
    COMMENT_SOURCE_KIND_VIDEO,
    COMMENT_SOURCE_KIND_STT,
  ];

  static final $core.List<CommentSourceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static CommentSourceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentSourceKind._(super.value, super.name);
}

/// 코멘트를 누가 만들었나(Comment.origin). 만든 뒤 바뀌지 않는다.
class CommentOrigin extends $pb.ProtobufEnum {
  static const CommentOrigin COMMENT_ORIGIN_UNSPECIFIED =
      CommentOrigin._(0, _omitEnumNames ? '' : 'COMMENT_ORIGIN_UNSPECIFIED');
  static const CommentOrigin COMMENT_ORIGIN_MANUAL =
      CommentOrigin._(1, _omitEnumNames ? '' : 'COMMENT_ORIGIN_MANUAL');
  static const CommentOrigin COMMENT_ORIGIN_AUTO =
      CommentOrigin._(2, _omitEnumNames ? '' : 'COMMENT_ORIGIN_AUTO');

  static const $core.List<CommentOrigin> values = <CommentOrigin>[
    COMMENT_ORIGIN_UNSPECIFIED,
    COMMENT_ORIGIN_MANUAL,
    COMMENT_ORIGIN_AUTO,
  ];

  static final $core.List<CommentOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommentOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommentOrigin._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
