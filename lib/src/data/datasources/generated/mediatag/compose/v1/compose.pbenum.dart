// This is a generated file - do not edit.
//
// Generated from mediatag/compose/v1/compose.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// 타임라인 상태. 화면의 작업 흐름 표시용이고 서버는 이 값으로 아무것도 거르지 않는다(임베딩 대상도 상태와 무관 —
/// 타임라인 단위 임베딩은 없다). 화면이 흐름을 쓰지 않으면 무시해도 된다.
/// Clip이 무엇을 가리키는지(화면이 어떤 렌더러로 그릴지).
class ClipKind extends $pb.ProtobufEnum {
  static const ClipKind CLIP_KIND_UNSPECIFIED =
      ClipKind._(0, _omitEnumNames ? '' : 'CLIP_KIND_UNSPECIFIED');
  static const ClipKind CLIP_KIND_VIDEO =
      ClipKind._(1, _omitEnumNames ? '' : 'CLIP_KIND_VIDEO');
  static const ClipKind CLIP_KIND_AUDIO =
      ClipKind._(2, _omitEnumNames ? '' : 'CLIP_KIND_AUDIO');
  static const ClipKind CLIP_KIND_IMAGE =
      ClipKind._(3, _omitEnumNames ? '' : 'CLIP_KIND_IMAGE');
  static const ClipKind CLIP_KIND_PDF =
      ClipKind._(4, _omitEnumNames ? '' : 'CLIP_KIND_PDF');
  static const ClipKind CLIP_KIND_SUBTITLE =
      ClipKind._(5, _omitEnumNames ? '' : 'CLIP_KIND_SUBTITLE');
  static const ClipKind CLIP_KIND_POSE =
      ClipKind._(6, _omitEnumNames ? '' : 'CLIP_KIND_POSE');
  static const ClipKind CLIP_KIND_TIMESERIES =
      ClipKind._(7, _omitEnumNames ? '' : 'CLIP_KIND_TIMESERIES');
  static const ClipKind CLIP_KIND_POINTCLOUD =
      ClipKind._(8, _omitEnumNames ? '' : 'CLIP_KIND_POINTCLOUD');
  static const ClipKind CLIP_KIND_FILE =
      ClipKind._(9, _omitEnumNames ? '' : 'CLIP_KIND_FILE');
  static const ClipKind CLIP_KIND_TAG =
      ClipKind._(10, _omitEnumNames ? '' : 'CLIP_KIND_TAG');
  static const ClipKind CLIP_KIND_REGION =
      ClipKind._(11, _omitEnumNames ? '' : 'CLIP_KIND_REGION');
  static const ClipKind CLIP_KIND_RELATION =
      ClipKind._(12, _omitEnumNames ? '' : 'CLIP_KIND_RELATION');

  static const $core.List<ClipKind> values = <ClipKind>[
    CLIP_KIND_UNSPECIFIED,
    CLIP_KIND_VIDEO,
    CLIP_KIND_AUDIO,
    CLIP_KIND_IMAGE,
    CLIP_KIND_PDF,
    CLIP_KIND_SUBTITLE,
    CLIP_KIND_POSE,
    CLIP_KIND_TIMESERIES,
    CLIP_KIND_POINTCLOUD,
    CLIP_KIND_FILE,
    CLIP_KIND_TAG,
    CLIP_KIND_REGION,
    CLIP_KIND_RELATION,
  ];

  static final $core.List<ClipKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 12);
  static ClipKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClipKind._(super.value, super.name);
}

/// 누가 놓았나(Clip.origin). 만든 뒤 바뀌지 않는다. provenance와 다르다 — 파일만 놓은 자동 클립은 provenance가 없다(검수할 판단 없음).
class ClipOrigin extends $pb.ProtobufEnum {
  static const ClipOrigin CLIP_ORIGIN_UNSPECIFIED =
      ClipOrigin._(0, _omitEnumNames ? '' : 'CLIP_ORIGIN_UNSPECIFIED');
  static const ClipOrigin CLIP_ORIGIN_MANUAL =
      ClipOrigin._(1, _omitEnumNames ? '' : 'CLIP_ORIGIN_MANUAL');
  static const ClipOrigin CLIP_ORIGIN_AUTO =
      ClipOrigin._(2, _omitEnumNames ? '' : 'CLIP_ORIGIN_AUTO');

  static const $core.List<ClipOrigin> values = <ClipOrigin>[
    CLIP_ORIGIN_UNSPECIFIED,
    CLIP_ORIGIN_MANUAL,
    CLIP_ORIGIN_AUTO,
  ];

  static final $core.List<ClipOrigin?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ClipOrigin? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClipOrigin._(super.value, super.name);
}

/// 클립을 만든 실행이 무엇을 대상으로 돌았는지(ClipProvenance.target_kind).
class ClipTargetKind extends $pb.ProtobufEnum {
  static const ClipTargetKind CLIP_TARGET_KIND_UNSPECIFIED =
      ClipTargetKind._(0, _omitEnumNames ? '' : 'CLIP_TARGET_KIND_UNSPECIFIED');
  static const ClipTargetKind CLIP_TARGET_KIND_CLIP =
      ClipTargetKind._(1, _omitEnumNames ? '' : 'CLIP_TARGET_KIND_CLIP');
  static const ClipTargetKind CLIP_TARGET_KIND_ASSET =
      ClipTargetKind._(2, _omitEnumNames ? '' : 'CLIP_TARGET_KIND_ASSET');

  static const $core.List<ClipTargetKind> values = <ClipTargetKind>[
    CLIP_TARGET_KIND_UNSPECIFIED,
    CLIP_TARGET_KIND_CLIP,
    CLIP_TARGET_KIND_ASSET,
  ];

  static final $core.List<ClipTargetKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ClipTargetKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClipTargetKind._(super.value, super.name);
}

/// 라벨 목록 순서.
class LabelOrder extends $pb.ProtobufEnum {
  static const LabelOrder LABEL_ORDER_UNSPECIFIED =
      LabelOrder._(0, _omitEnumNames ? '' : 'LABEL_ORDER_UNSPECIFIED');
  static const LabelOrder LABEL_ORDER_ID =
      LabelOrder._(1, _omitEnumNames ? '' : 'LABEL_ORDER_ID');
  static const LabelOrder LABEL_ORDER_PATH =
      LabelOrder._(2, _omitEnumNames ? '' : 'LABEL_ORDER_PATH');
  static const LabelOrder LABEL_ORDER_NAME =
      LabelOrder._(3, _omitEnumNames ? '' : 'LABEL_ORDER_NAME');

  static const $core.List<LabelOrder> values = <LabelOrder>[
    LABEL_ORDER_UNSPECIFIED,
    LABEL_ORDER_ID,
    LABEL_ORDER_PATH,
    LABEL_ORDER_NAME,
  ];

  static final $core.List<LabelOrder?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static LabelOrder? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LabelOrder._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
