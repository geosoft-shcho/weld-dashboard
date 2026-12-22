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
