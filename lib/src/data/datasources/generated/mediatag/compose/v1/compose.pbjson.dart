// This is a generated file - do not edit.
//
// Generated from mediatag/compose/v1/compose.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import '../../../google/protobuf/field_mask.pbjson.dart' as $4;
import '../../../google/protobuf/struct.pbjson.dart' as $2;
import '../../../google/protobuf/timestamp.pbjson.dart' as $0;
import '../../asset/v1/asset.pbjson.dart' as $3;
import '../../auth/v1/auth.pbjson.dart' as $1;
import '../../run/v1/run.pbjson.dart' as $5;

@$core.Deprecated('Use clipKindDescriptor instead')
const ClipKind$json = {
  '1': 'ClipKind',
  '2': [
    {'1': 'CLIP_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CLIP_KIND_VIDEO', '2': 1},
    {'1': 'CLIP_KIND_AUDIO', '2': 2},
    {'1': 'CLIP_KIND_IMAGE', '2': 3},
    {'1': 'CLIP_KIND_PDF', '2': 4},
    {'1': 'CLIP_KIND_SUBTITLE', '2': 5},
    {'1': 'CLIP_KIND_POSE', '2': 6},
    {'1': 'CLIP_KIND_TIMESERIES', '2': 7},
    {'1': 'CLIP_KIND_POINTCLOUD', '2': 8},
    {'1': 'CLIP_KIND_FILE', '2': 9},
    {'1': 'CLIP_KIND_TAG', '2': 10},
    {'1': 'CLIP_KIND_REGION', '2': 11},
    {'1': 'CLIP_KIND_RELATION', '2': 12},
  ],
};

/// Descriptor for `ClipKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List clipKindDescriptor = $convert.base64Decode(
    'CghDbGlwS2luZBIZChVDTElQX0tJTkRfVU5TUEVDSUZJRUQQABITCg9DTElQX0tJTkRfVklERU'
    '8QARITCg9DTElQX0tJTkRfQVVESU8QAhITCg9DTElQX0tJTkRfSU1BR0UQAxIRCg1DTElQX0tJ'
    'TkRfUERGEAQSFgoSQ0xJUF9LSU5EX1NVQlRJVExFEAUSEgoOQ0xJUF9LSU5EX1BPU0UQBhIYCh'
    'RDTElQX0tJTkRfVElNRVNFUklFUxAHEhgKFENMSVBfS0lORF9QT0lOVENMT1VEEAgSEgoOQ0xJ'
    'UF9LSU5EX0ZJTEUQCRIRCg1DTElQX0tJTkRfVEFHEAoSFAoQQ0xJUF9LSU5EX1JFR0lPThALEh'
    'YKEkNMSVBfS0lORF9SRUxBVElPThAM');

@$core.Deprecated('Use clipOriginDescriptor instead')
const ClipOrigin$json = {
  '1': 'ClipOrigin',
  '2': [
    {'1': 'CLIP_ORIGIN_UNSPECIFIED', '2': 0},
    {'1': 'CLIP_ORIGIN_MANUAL', '2': 1},
    {'1': 'CLIP_ORIGIN_AUTO', '2': 2},
  ],
};

/// Descriptor for `ClipOrigin`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List clipOriginDescriptor = $convert.base64Decode(
    'CgpDbGlwT3JpZ2luEhsKF0NMSVBfT1JJR0lOX1VOU1BFQ0lGSUVEEAASFgoSQ0xJUF9PUklHSU'
    '5fTUFOVUFMEAESFAoQQ0xJUF9PUklHSU5fQVVUTxAC');

@$core.Deprecated('Use clipTargetKindDescriptor instead')
const ClipTargetKind$json = {
  '1': 'ClipTargetKind',
  '2': [
    {'1': 'CLIP_TARGET_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CLIP_TARGET_KIND_CLIP', '2': 1},
    {'1': 'CLIP_TARGET_KIND_ASSET', '2': 2},
  ],
};

/// Descriptor for `ClipTargetKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List clipTargetKindDescriptor = $convert.base64Decode(
    'Cg5DbGlwVGFyZ2V0S2luZBIgChxDTElQX1RBUkdFVF9LSU5EX1VOU1BFQ0lGSUVEEAASGQoVQ0'
    'xJUF9UQVJHRVRfS0lORF9DTElQEAESGgoWQ0xJUF9UQVJHRVRfS0lORF9BU1NFVBAC');

@$core.Deprecated('Use labelOrderDescriptor instead')
const LabelOrder$json = {
  '1': 'LabelOrder',
  '2': [
    {'1': 'LABEL_ORDER_UNSPECIFIED', '2': 0},
    {'1': 'LABEL_ORDER_ID', '2': 1},
    {'1': 'LABEL_ORDER_PATH', '2': 2},
    {'1': 'LABEL_ORDER_NAME', '2': 3},
  ],
};

/// Descriptor for `LabelOrder`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List labelOrderDescriptor = $convert.base64Decode(
    'CgpMYWJlbE9yZGVyEhsKF0xBQkVMX09SREVSX1VOU1BFQ0lGSUVEEAASEgoOTEFCRUxfT1JERV'
    'JfSUQQARIUChBMQUJFTF9PUkRFUl9QQVRIEAISFAoQTEFCRUxfT1JERVJfTkFNRRAD');

@$core.Deprecated('Use timelineDescriptor instead')
const Timeline$json = {
  '1': 'Timeline',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'created_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'updated_at',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updatedAt'
    },
    {
      '1': 'created_by',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
  ],
  '9': [
    {'1': 3, '2': 4},
    {'1': 5, '2': 6},
    {'1': 6, '2': 7},
  ],
  '10': ['status', 'labels', 'embedded_at'],
};

/// Descriptor for `Timeline`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timelineDescriptor = $convert.base64Decode(
    'CghUaW1lbGluZRIVCgZqb2JfaWQYASABKANSBWpvYklkEhIKBG5hbWUYAiABKAlSBG5hbWUSIA'
    'oLZGVzY3JpcHRpb24YBCABKAlSC2Rlc2NyaXB0aW9uEjkKCmNyZWF0ZWRfYXQYByABKAsyGi5n'
    'b29nbGUucHJvdG9idWYuVGltZXN0YW1wUgljcmVhdGVkQXQSOQoKdXBkYXRlZF9hdBgIIAEoCz'
    'IaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXVwZGF0ZWRBdBI3CgpjcmVhdGVkX2J5GAkg'
    'ASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCWNyZWF0ZWRCeRI3Cgp1cGRhdGVkX2J5GA'
    'ogASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCXVwZGF0ZWRCeUoECAMQBEoECAUQBkoE'
    'CAYQB1IGc3RhdHVzUgZsYWJlbHNSC2VtYmVkZGVkX2F0');

@$core.Deprecated('Use trackDescriptor instead')
const Track$json = {
  '1': 'Track',
  '2': [
    {'1': 'track_id', '3': 1, '4': 1, '5': 3, '10': 'trackId'},
    {'1': 'job_id', '3': 2, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'order', '3': 4, '4': 1, '5': 5, '10': 'order'},
    {
      '1': 'visible',
      '3': 5,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'visible',
      '17': true
    },
    {
      '1': 'created_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'updated_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updatedAt'
    },
    {
      '1': 'created_by',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
  ],
  '8': [
    {'1': '_visible'},
  ],
};

/// Descriptor for `Track`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List trackDescriptor = $convert.base64Decode(
    'CgVUcmFjaxIZCgh0cmFja19pZBgBIAEoA1IHdHJhY2tJZBIVCgZqb2JfaWQYAiABKANSBWpvYk'
    'lkEhIKBG5hbWUYAyABKAlSBG5hbWUSFAoFb3JkZXIYBCABKAVSBW9yZGVyEh0KB3Zpc2libGUY'
    'BSABKAhIAFIHdmlzaWJsZYgBARI5CgpjcmVhdGVkX2F0GAYgASgLMhouZ29vZ2xlLnByb3RvYn'
    'VmLlRpbWVzdGFtcFIJY3JlYXRlZEF0EjkKCnVwZGF0ZWRfYXQYByABKAsyGi5nb29nbGUucHJv'
    'dG9idWYuVGltZXN0YW1wUgl1cGRhdGVkQXQSNwoKY3JlYXRlZF9ieRgIIAEoCzIYLm1lZGlhdG'
    'FnLmF1dGgudjEuQXV0aG9yUgljcmVhdGVkQnkSNwoKdXBkYXRlZF9ieRgJIAEoCzIYLm1lZGlh'
    'dGFnLmF1dGgudjEuQXV0aG9yUgl1cGRhdGVkQnlCCgoIX3Zpc2libGU=');

@$core.Deprecated('Use clipDescriptor instead')
const Clip$json = {
  '1': 'Clip',
  '2': [
    {'1': 'clip_id', '3': 1, '4': 1, '5': 3, '10': 'clipId'},
    {'1': 'track_id', '3': 2, '4': 1, '5': 3, '10': 'trackId'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.mediatag.compose.v1.ClipKind',
      '10': 'kind'
    },
    {
      '1': 'timeline_start_ns',
      '3': 4,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'timelineStartNs',
      '17': true
    },
    {
      '1': 'timeline_end_ns',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'timelineEndNs',
      '17': true
    },
    {
      '1': 'source',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.ClipSource',
      '10': 'source'
    },
    {'1': 'label_value_id', '3': 7, '4': 1, '5': 3, '10': 'labelValueId'},
    {'1': 'description', '3': 8, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'provenance',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.ClipProvenance',
      '10': 'provenance'
    },
    {
      '1': 'embedded_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'embeddedAt'
    },
    {
      '1': 'created_at',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'updated_at',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updatedAt'
    },
    {
      '1': 'relation',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.ClipRelation',
      '10': 'relation'
    },
    {'1': 'value', '3': 14, '4': 1, '5': 1, '9': 2, '10': 'value', '17': true},
    {
      '1': 'created_by',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
    {
      '1': 'origin',
      '3': 17,
      '4': 1,
      '5': 14,
      '6': '.mediatag.compose.v1.ClipOrigin',
      '10': 'origin'
    },
    {'1': 'source_clip_id', '3': 18, '4': 1, '5': 3, '10': 'sourceClipId'},
  ],
  '8': [
    {'1': '_timeline_start_ns'},
    {'1': '_timeline_end_ns'},
    {'1': '_value'},
  ],
};

/// Descriptor for `Clip`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clipDescriptor = $convert.base64Decode(
    'CgRDbGlwEhcKB2NsaXBfaWQYASABKANSBmNsaXBJZBIZCgh0cmFja19pZBgCIAEoA1IHdHJhY2'
    'tJZBIxCgRraW5kGAMgASgOMh0ubWVkaWF0YWcuY29tcG9zZS52MS5DbGlwS2luZFIEa2luZBIv'
    'ChF0aW1lbGluZV9zdGFydF9ucxgEIAEoA0gAUg90aW1lbGluZVN0YXJ0TnOIAQESKwoPdGltZW'
    'xpbmVfZW5kX25zGAUgASgDSAFSDXRpbWVsaW5lRW5kTnOIAQESNwoGc291cmNlGAYgASgLMh8u'
    'bWVkaWF0YWcuY29tcG9zZS52MS5DbGlwU291cmNlUgZzb3VyY2USJAoObGFiZWxfdmFsdWVfaW'
    'QYByABKANSDGxhYmVsVmFsdWVJZBIgCgtkZXNjcmlwdGlvbhgIIAEoCVILZGVzY3JpcHRpb24S'
    'QwoKcHJvdmVuYW5jZRgJIAEoCzIjLm1lZGlhdGFnLmNvbXBvc2UudjEuQ2xpcFByb3ZlbmFuY2'
    'VSCnByb3ZlbmFuY2USOwoLZW1iZWRkZWRfYXQYCiABKAsyGi5nb29nbGUucHJvdG9idWYuVGlt'
    'ZXN0YW1wUgplbWJlZGRlZEF0EjkKCmNyZWF0ZWRfYXQYCyABKAsyGi5nb29nbGUucHJvdG9idW'
    'YuVGltZXN0YW1wUgljcmVhdGVkQXQSOQoKdXBkYXRlZF9hdBgMIAEoCzIaLmdvb2dsZS5wcm90'
    'b2J1Zi5UaW1lc3RhbXBSCXVwZGF0ZWRBdBI9CghyZWxhdGlvbhgNIAEoCzIhLm1lZGlhdGFnLm'
    'NvbXBvc2UudjEuQ2xpcFJlbGF0aW9uUghyZWxhdGlvbhIZCgV2YWx1ZRgOIAEoAUgCUgV2YWx1'
    'ZYgBARI3CgpjcmVhdGVkX2J5GA8gASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCWNyZW'
    'F0ZWRCeRI3Cgp1cGRhdGVkX2J5GBAgASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCXVw'
    'ZGF0ZWRCeRI3CgZvcmlnaW4YESABKA4yHy5tZWRpYXRhZy5jb21wb3NlLnYxLkNsaXBPcmlnaW'
    '5SBm9yaWdpbhIkCg5zb3VyY2VfY2xpcF9pZBgSIAEoA1IMc291cmNlQ2xpcElkQhQKEl90aW1l'
    'bGluZV9zdGFydF9uc0ISChBfdGltZWxpbmVfZW5kX25zQggKBl92YWx1ZQ==');

@$core.Deprecated('Use clipRelationDescriptor instead')
const ClipRelation$json = {
  '1': 'ClipRelation',
  '2': [
    {'1': 'from_clip_id', '3': 1, '4': 1, '5': 3, '10': 'fromClipId'},
    {'1': 'to_clip_id', '3': 2, '4': 1, '5': 3, '10': 'toClipId'},
  ],
};

/// Descriptor for `ClipRelation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clipRelationDescriptor = $convert.base64Decode(
    'CgxDbGlwUmVsYXRpb24SIAoMZnJvbV9jbGlwX2lkGAEgASgDUgpmcm9tQ2xpcElkEhwKCnRvX2'
    'NsaXBfaWQYAiABKANSCHRvQ2xpcElk');

@$core.Deprecated('Use clipSourceDescriptor instead')
const ClipSource$json = {
  '1': 'ClipSource',
  '2': [
    {'1': 'asset_id', '3': 1, '4': 1, '5': 3, '10': 'assetId'},
    {
      '1': 'start_ns',
      '3': 2,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'startNs',
      '17': true
    },
    {'1': 'end_ns', '3': 3, '4': 1, '5': 3, '9': 1, '10': 'endNs', '17': true},
    {
      '1': 'locator',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'locator'
    },
    {
      '1': 'asset_duration_ns',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 2,
      '10': 'assetDurationNs',
      '17': true
    },
    {
      '1': 'asset_start_time_ns',
      '3': 6,
      '4': 1,
      '5': 3,
      '9': 3,
      '10': 'assetStartTimeNs',
      '17': true
    },
  ],
  '8': [
    {'1': '_start_ns'},
    {'1': '_end_ns'},
    {'1': '_asset_duration_ns'},
    {'1': '_asset_start_time_ns'},
  ],
};

/// Descriptor for `ClipSource`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clipSourceDescriptor = $convert.base64Decode(
    'CgpDbGlwU291cmNlEhkKCGFzc2V0X2lkGAEgASgDUgdhc3NldElkEh4KCHN0YXJ0X25zGAIgAS'
    'gDSABSB3N0YXJ0TnOIAQESGgoGZW5kX25zGAMgASgDSAFSBWVuZE5ziAEBEjEKB2xvY2F0b3IY'
    'BCABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0Ugdsb2NhdG9yEi8KEWFzc2V0X2R1cmF0aW'
    '9uX25zGAUgASgDSAJSD2Fzc2V0RHVyYXRpb25Oc4gBARIyChNhc3NldF9zdGFydF90aW1lX25z'
    'GAYgASgDSANSEGFzc2V0U3RhcnRUaW1lTnOIAQFCCwoJX3N0YXJ0X25zQgkKB19lbmRfbnNCFA'
    'oSX2Fzc2V0X2R1cmF0aW9uX25zQhYKFF9hc3NldF9zdGFydF90aW1lX25z');

@$core.Deprecated('Use clipProvenanceDescriptor instead')
const ClipProvenance$json = {
  '1': 'ClipProvenance',
  '2': [
    {
      '1': 'confidence',
      '3': 1,
      '4': 1,
      '5': 1,
      '9': 0,
      '10': 'confidence',
      '17': true
    },
    {'1': 'reviewed', '3': 2, '4': 1, '5': 8, '10': 'reviewed'},
    {'1': 'run_id', '3': 3, '4': 1, '5': 3, '10': 'runId'},
    {'1': 'tool_id', '3': 4, '4': 1, '5': 3, '10': 'toolId'},
    {'1': 'tool_version', '3': 5, '4': 1, '5': 9, '10': 'toolVersion'},
    {
      '1': 'target_kind',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.mediatag.compose.v1.ClipTargetKind',
      '10': 'targetKind'
    },
    {'1': 'target_id', '3': 8, '4': 1, '5': 3, '10': 'targetId'},
    {
      '1': 'reviewed_by',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'reviewedBy'
    },
    {
      '1': 'reviewed_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'reviewedAt'
    },
  ],
  '8': [
    {'1': '_confidence'},
  ],
  '9': [
    {'1': 6, '2': 7},
  ],
  '10': ['input_clip_ids'],
};

/// Descriptor for `ClipProvenance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clipProvenanceDescriptor = $convert.base64Decode(
    'Cg5DbGlwUHJvdmVuYW5jZRIjCgpjb25maWRlbmNlGAEgASgBSABSCmNvbmZpZGVuY2WIAQESGg'
    'oIcmV2aWV3ZWQYAiABKAhSCHJldmlld2VkEhUKBnJ1bl9pZBgDIAEoA1IFcnVuSWQSFwoHdG9v'
    'bF9pZBgEIAEoA1IGdG9vbElkEiEKDHRvb2xfdmVyc2lvbhgFIAEoCVILdG9vbFZlcnNpb24SRA'
    'oLdGFyZ2V0X2tpbmQYByABKA4yIy5tZWRpYXRhZy5jb21wb3NlLnYxLkNsaXBUYXJnZXRLaW5k'
    'Ugp0YXJnZXRLaW5kEhsKCXRhcmdldF9pZBgIIAEoA1IIdGFyZ2V0SWQSOQoLcmV2aWV3ZWRfYn'
    'kYCSABKAsyGC5tZWRpYXRhZy5hdXRoLnYxLkF1dGhvclIKcmV2aWV3ZWRCeRI7CgtyZXZpZXdl'
    'ZF9hdBgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCnJldmlld2VkQXRCDQoLX2'
    'NvbmZpZGVuY2VKBAgGEAdSDmlucHV0X2NsaXBfaWRz');

@$core.Deprecated('Use getTimelineRequestDescriptor instead')
const GetTimelineRequest$json = {
  '1': 'GetTimelineRequest',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'pass_id', '3': 2, '4': 1, '5': 3, '10': 'passId'},
    {'1': 'include_assets', '3': 3, '4': 1, '5': 8, '10': 'includeAssets'},
  ],
};

/// Descriptor for `GetTimelineRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTimelineRequestDescriptor = $convert.base64Decode(
    'ChJHZXRUaW1lbGluZVJlcXVlc3QSFQoGam9iX2lkGAEgASgDUgVqb2JJZBIXCgdwYXNzX2lkGA'
    'IgASgDUgZwYXNzSWQSJQoOaW5jbHVkZV9hc3NldHMYAyABKAhSDWluY2x1ZGVBc3NldHM=');

@$core.Deprecated('Use getTimelineResponseDescriptor instead')
const GetTimelineResponse$json = {
  '1': 'GetTimelineResponse',
  '2': [
    {
      '1': 'timeline',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Timeline',
      '10': 'timeline'
    },
    {
      '1': 'tracks',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.mediatag.compose.v1.Track',
      '10': 'tracks'
    },
    {
      '1': 'clips',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clips'
    },
    {
      '1': 'assets',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'assets'
    },
    {
      '1': 'window_start_ns',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'windowStartNs',
      '17': true
    },
    {
      '1': 'window_end_ns',
      '3': 6,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'windowEndNs',
      '17': true
    },
  ],
  '8': [
    {'1': '_window_start_ns'},
    {'1': '_window_end_ns'},
  ],
};

/// Descriptor for `GetTimelineResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTimelineResponseDescriptor = $convert.base64Decode(
    'ChNHZXRUaW1lbGluZVJlc3BvbnNlEjkKCHRpbWVsaW5lGAEgASgLMh0ubWVkaWF0YWcuY29tcG'
    '9zZS52MS5UaW1lbGluZVIIdGltZWxpbmUSMgoGdHJhY2tzGAIgAygLMhoubWVkaWF0YWcuY29t'
    'cG9zZS52MS5UcmFja1IGdHJhY2tzEi8KBWNsaXBzGAMgAygLMhkubWVkaWF0YWcuY29tcG9zZS'
    '52MS5DbGlwUgVjbGlwcxIwCgZhc3NldHMYBCADKAsyGC5tZWRpYXRhZy5hc3NldC52MS5Bc3Nl'
    'dFIGYXNzZXRzEisKD3dpbmRvd19zdGFydF9ucxgFIAEoA0gAUg13aW5kb3dTdGFydE5ziAEBEi'
    'cKDXdpbmRvd19lbmRfbnMYBiABKANIAVILd2luZG93RW5kTnOIAQFCEgoQX3dpbmRvd19zdGFy'
    'dF9uc0IQCg5fd2luZG93X2VuZF9ucw==');

@$core.Deprecated('Use listTimelinesRequestDescriptor instead')
const ListTimelinesRequest$json = {
  '1': 'ListTimelinesRequest',
  '2': [
    {'1': 'project_no', '3': 1, '4': 1, '5': 9, '10': 'projectNo'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
  ],
  '9': [
    {'1': 2, '2': 3},
  ],
  '10': ['status'],
};

/// Descriptor for `ListTimelinesRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTimelinesRequestDescriptor = $convert.base64Decode(
    'ChRMaXN0VGltZWxpbmVzUmVxdWVzdBIdCgpwcm9qZWN0X25vGAEgASgJUglwcm9qZWN0Tm8SGw'
    'oJcGFnZV9zaXplGAMgASgFUghwYWdlU2l6ZRIdCgpwYWdlX3Rva2VuGAQgASgJUglwYWdlVG9r'
    'ZW5KBAgCEANSBnN0YXR1cw==');

@$core.Deprecated('Use listTimelinesResponseDescriptor instead')
const ListTimelinesResponse$json = {
  '1': 'ListTimelinesResponse',
  '2': [
    {
      '1': 'timelines',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.compose.v1.Timeline',
      '10': 'timelines'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListTimelinesResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listTimelinesResponseDescriptor = $convert.base64Decode(
    'ChVMaXN0VGltZWxpbmVzUmVzcG9uc2USOwoJdGltZWxpbmVzGAEgAygLMh0ubWVkaWF0YWcuY2'
    '9tcG9zZS52MS5UaW1lbGluZVIJdGltZWxpbmVzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVIN'
    'bmV4dFBhZ2VUb2tlbg==');

@$core.Deprecated('Use updateTimelineRequestDescriptor instead')
const UpdateTimelineRequest$json = {
  '1': 'UpdateTimelineRequest',
  '2': [
    {
      '1': 'timeline',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Timeline',
      '10': 'timeline'
    },
    {
      '1': 'update_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '10': 'updateMask'
    },
  ],
};

/// Descriptor for `UpdateTimelineRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTimelineRequestDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVUaW1lbGluZVJlcXVlc3QSOQoIdGltZWxpbmUYASABKAsyHS5tZWRpYXRhZy5jb2'
    '1wb3NlLnYxLlRpbWVsaW5lUgh0aW1lbGluZRI7Cgt1cGRhdGVfbWFzaxgCIAEoCzIaLmdvb2ds'
    'ZS5wcm90b2J1Zi5GaWVsZE1hc2tSCnVwZGF0ZU1hc2s=');

@$core.Deprecated('Use updateTimelineResponseDescriptor instead')
const UpdateTimelineResponse$json = {
  '1': 'UpdateTimelineResponse',
  '2': [
    {
      '1': 'timeline',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Timeline',
      '10': 'timeline'
    },
  ],
};

/// Descriptor for `UpdateTimelineResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTimelineResponseDescriptor =
    $convert.base64Decode(
        'ChZVcGRhdGVUaW1lbGluZVJlc3BvbnNlEjkKCHRpbWVsaW5lGAEgASgLMh0ubWVkaWF0YWcuY2'
        '9tcG9zZS52MS5UaW1lbGluZVIIdGltZWxpbmU=');

@$core.Deprecated('Use deleteTimelineRequestDescriptor instead')
const DeleteTimelineRequest$json = {
  '1': 'DeleteTimelineRequest',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
  ],
};

/// Descriptor for `DeleteTimelineRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTimelineRequestDescriptor =
    $convert.base64Decode(
        'ChVEZWxldGVUaW1lbGluZVJlcXVlc3QSFQoGam9iX2lkGAEgASgDUgVqb2JJZA==');

@$core.Deprecated('Use deleteTimelineResponseDescriptor instead')
const DeleteTimelineResponse$json = {
  '1': 'DeleteTimelineResponse',
};

/// Descriptor for `DeleteTimelineResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTimelineResponseDescriptor =
    $convert.base64Decode('ChZEZWxldGVUaW1lbGluZVJlc3BvbnNl');

@$core.Deprecated('Use createTrackRequestDescriptor instead')
const CreateTrackRequest$json = {
  '1': 'CreateTrackRequest',
  '2': [
    {
      '1': 'track',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Track',
      '10': 'track'
    },
  ],
};

/// Descriptor for `CreateTrackRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTrackRequestDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVUcmFja1JlcXVlc3QSMAoFdHJhY2sYASABKAsyGi5tZWRpYXRhZy5jb21wb3NlLn'
    'YxLlRyYWNrUgV0cmFjaw==');

@$core.Deprecated('Use createTrackResponseDescriptor instead')
const CreateTrackResponse$json = {
  '1': 'CreateTrackResponse',
  '2': [
    {
      '1': 'track',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Track',
      '10': 'track'
    },
  ],
};

/// Descriptor for `CreateTrackResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTrackResponseDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVUcmFja1Jlc3BvbnNlEjAKBXRyYWNrGAEgASgLMhoubWVkaWF0YWcuY29tcG9zZS'
    '52MS5UcmFja1IFdHJhY2s=');

@$core.Deprecated('Use updateTrackRequestDescriptor instead')
const UpdateTrackRequest$json = {
  '1': 'UpdateTrackRequest',
  '2': [
    {
      '1': 'track',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Track',
      '10': 'track'
    },
    {
      '1': 'update_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '10': 'updateMask'
    },
  ],
};

/// Descriptor for `UpdateTrackRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTrackRequestDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVUcmFja1JlcXVlc3QSMAoFdHJhY2sYASABKAsyGi5tZWRpYXRhZy5jb21wb3NlLn'
    'YxLlRyYWNrUgV0cmFjaxI7Cgt1cGRhdGVfbWFzaxgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5G'
    'aWVsZE1hc2tSCnVwZGF0ZU1hc2s=');

@$core.Deprecated('Use updateTrackResponseDescriptor instead')
const UpdateTrackResponse$json = {
  '1': 'UpdateTrackResponse',
  '2': [
    {
      '1': 'track',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Track',
      '10': 'track'
    },
  ],
};

/// Descriptor for `UpdateTrackResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTrackResponseDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVUcmFja1Jlc3BvbnNlEjAKBXRyYWNrGAEgASgLMhoubWVkaWF0YWcuY29tcG9zZS'
    '52MS5UcmFja1IFdHJhY2s=');

@$core.Deprecated('Use deleteTrackRequestDescriptor instead')
const DeleteTrackRequest$json = {
  '1': 'DeleteTrackRequest',
  '2': [
    {'1': 'track_id', '3': 1, '4': 1, '5': 3, '10': 'trackId'},
  ],
};

/// Descriptor for `DeleteTrackRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTrackRequestDescriptor =
    $convert.base64Decode(
        'ChJEZWxldGVUcmFja1JlcXVlc3QSGQoIdHJhY2tfaWQYASABKANSB3RyYWNrSWQ=');

@$core.Deprecated('Use deleteTrackResponseDescriptor instead')
const DeleteTrackResponse$json = {
  '1': 'DeleteTrackResponse',
};

/// Descriptor for `DeleteTrackResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTrackResponseDescriptor =
    $convert.base64Decode('ChNEZWxldGVUcmFja1Jlc3BvbnNl');

@$core.Deprecated('Use createClipRequestDescriptor instead')
const CreateClipRequest$json = {
  '1': 'CreateClipRequest',
  '2': [
    {
      '1': 'clip',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clip'
    },
  ],
};

/// Descriptor for `CreateClipRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createClipRequestDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVDbGlwUmVxdWVzdBItCgRjbGlwGAEgASgLMhkubWVkaWF0YWcuY29tcG9zZS52MS'
    '5DbGlwUgRjbGlw');

@$core.Deprecated('Use createClipResponseDescriptor instead')
const CreateClipResponse$json = {
  '1': 'CreateClipResponse',
  '2': [
    {
      '1': 'clip',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clip'
    },
  ],
};

/// Descriptor for `CreateClipResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createClipResponseDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVDbGlwUmVzcG9uc2USLQoEY2xpcBgBIAEoCzIZLm1lZGlhdGFnLmNvbXBvc2Uudj'
    'EuQ2xpcFIEY2xpcA==');

@$core.Deprecated('Use getClipRequestDescriptor instead')
const GetClipRequest$json = {
  '1': 'GetClipRequest',
  '2': [
    {'1': 'clip_id', '3': 1, '4': 1, '5': 3, '10': 'clipId'},
    {'1': 'include_assets', '3': 2, '4': 1, '5': 8, '10': 'includeAssets'},
    {'1': 'include_target', '3': 3, '4': 1, '5': 8, '10': 'includeTarget'},
  ],
};

/// Descriptor for `GetClipRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getClipRequestDescriptor = $convert.base64Decode(
    'Cg5HZXRDbGlwUmVxdWVzdBIXCgdjbGlwX2lkGAEgASgDUgZjbGlwSWQSJQoOaW5jbHVkZV9hc3'
    'NldHMYAiABKAhSDWluY2x1ZGVBc3NldHMSJQoOaW5jbHVkZV90YXJnZXQYAyABKAhSDWluY2x1'
    'ZGVUYXJnZXQ=');

@$core.Deprecated('Use getClipResponseDescriptor instead')
const GetClipResponse$json = {
  '1': 'GetClipResponse',
  '2': [
    {
      '1': 'clip',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clip'
    },
    {
      '1': 'asset',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
    {
      '1': 'target_clip',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'targetClip'
    },
    {
      '1': 'target_asset',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'targetAsset'
    },
  ],
};

/// Descriptor for `GetClipResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getClipResponseDescriptor = $convert.base64Decode(
    'Cg9HZXRDbGlwUmVzcG9uc2USLQoEY2xpcBgBIAEoCzIZLm1lZGlhdGFnLmNvbXBvc2UudjEuQ2'
    'xpcFIEY2xpcBIuCgVhc3NldBgCIAEoCzIYLm1lZGlhdGFnLmFzc2V0LnYxLkFzc2V0UgVhc3Nl'
    'dBI6Cgt0YXJnZXRfY2xpcBgDIAEoCzIZLm1lZGlhdGFnLmNvbXBvc2UudjEuQ2xpcFIKdGFyZ2'
    'V0Q2xpcBI7Cgx0YXJnZXRfYXNzZXQYBCABKAsyGC5tZWRpYXRhZy5hc3NldC52MS5Bc3NldFIL'
    'dGFyZ2V0QXNzZXQ=');

@$core.Deprecated('Use updateClipRequestDescriptor instead')
const UpdateClipRequest$json = {
  '1': 'UpdateClipRequest',
  '2': [
    {
      '1': 'clip',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clip'
    },
    {
      '1': 'update_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '10': 'updateMask'
    },
  ],
};

/// Descriptor for `UpdateClipRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateClipRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVDbGlwUmVxdWVzdBItCgRjbGlwGAEgASgLMhkubWVkaWF0YWcuY29tcG9zZS52MS'
    '5DbGlwUgRjbGlwEjsKC3VwZGF0ZV9tYXNrGAIgASgLMhouZ29vZ2xlLnByb3RvYnVmLkZpZWxk'
    'TWFza1IKdXBkYXRlTWFzaw==');

@$core.Deprecated('Use updateClipResponseDescriptor instead')
const UpdateClipResponse$json = {
  '1': 'UpdateClipResponse',
  '2': [
    {
      '1': 'clip',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clip'
    },
  ],
};

/// Descriptor for `UpdateClipResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateClipResponseDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVDbGlwUmVzcG9uc2USLQoEY2xpcBgBIAEoCzIZLm1lZGlhdGFnLmNvbXBvc2Uudj'
    'EuQ2xpcFIEY2xpcA==');

@$core.Deprecated('Use deleteClipRequestDescriptor instead')
const DeleteClipRequest$json = {
  '1': 'DeleteClipRequest',
  '2': [
    {'1': 'clip_id', '3': 1, '4': 1, '5': 3, '10': 'clipId'},
  ],
};

/// Descriptor for `DeleteClipRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteClipRequestDescriptor = $convert.base64Decode(
    'ChFEZWxldGVDbGlwUmVxdWVzdBIXCgdjbGlwX2lkGAEgASgDUgZjbGlwSWQ=');

@$core.Deprecated('Use deleteClipResponseDescriptor instead')
const DeleteClipResponse$json = {
  '1': 'DeleteClipResponse',
};

/// Descriptor for `DeleteClipResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteClipResponseDescriptor =
    $convert.base64Decode('ChJEZWxldGVDbGlwUmVzcG9uc2U=');

@$core.Deprecated('Use reviewClipsRequestDescriptor instead')
const ReviewClipsRequest$json = {
  '1': 'ReviewClipsRequest',
  '2': [
    {'1': 'clip_ids', '3': 1, '4': 3, '5': 3, '10': 'clipIds'},
    {'1': 'reviewed', '3': 2, '4': 1, '5': 8, '10': 'reviewed'},
  ],
};

/// Descriptor for `ReviewClipsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reviewClipsRequestDescriptor = $convert.base64Decode(
    'ChJSZXZpZXdDbGlwc1JlcXVlc3QSGQoIY2xpcF9pZHMYASADKANSB2NsaXBJZHMSGgoIcmV2aW'
    'V3ZWQYAiABKAhSCHJldmlld2Vk');

@$core.Deprecated('Use reviewClipsResponseDescriptor instead')
const ReviewClipsResponse$json = {
  '1': 'ReviewClipsResponse',
  '2': [
    {
      '1': 'clips',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.compose.v1.Clip',
      '10': 'clips'
    },
  ],
};

/// Descriptor for `ReviewClipsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reviewClipsResponseDescriptor = $convert.base64Decode(
    'ChNSZXZpZXdDbGlwc1Jlc3BvbnNlEi8KBWNsaXBzGAEgAygLMhkubWVkaWF0YWcuY29tcG9zZS'
    '52MS5DbGlwUgVjbGlwcw==');

@$core.Deprecated('Use labelValueDescriptor instead')
const LabelValue$json = {
  '1': 'LabelValue',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 3, '10': 'valueId'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'deprecated', '3': 4, '4': 1, '5': 8, '10': 'deprecated'},
    {'1': 'description', '3': 5, '4': 1, '5': 9, '10': 'description'},
    {'1': 'parent_value_id', '3': 6, '4': 1, '5': 3, '10': 'parentValueId'},
    {
      '1': 'code',
      '3': 7,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'code',
    },
    {'1': 'unit', '3': 8, '4': 1, '5': 9, '10': 'unit'},
    {
      '1': 'created_by',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
    {'1': 'path', '3': 11, '4': 3, '5': 9, '10': 'path'},
    {'1': 'child_count', '3': 12, '4': 1, '5': 5, '10': 'childCount'},
  ],
  '9': [
    {'1': 2, '2': 3},
  ],
  '10': ['vocab_key'],
};

/// Descriptor for `LabelValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List labelValueDescriptor = $convert.base64Decode(
    'CgpMYWJlbFZhbHVlEhkKCHZhbHVlX2lkGAEgASgDUgd2YWx1ZUlkEhIKBG5hbWUYAyABKAlSBG'
    '5hbWUSHgoKZGVwcmVjYXRlZBgEIAEoCFIKZGVwcmVjYXRlZBIgCgtkZXNjcmlwdGlvbhgFIAEo'
    'CVILZGVzY3JpcHRpb24SJgoPcGFyZW50X3ZhbHVlX2lkGAYgASgDUg1wYXJlbnRWYWx1ZUlkEh'
    'YKBGNvZGUYByABKAlCAhgBUgRjb2RlEhIKBHVuaXQYCCABKAlSBHVuaXQSNwoKY3JlYXRlZF9i'
    'eRgJIAEoCzIYLm1lZGlhdGFnLmF1dGgudjEuQXV0aG9yUgljcmVhdGVkQnkSNwoKdXBkYXRlZF'
    '9ieRgKIAEoCzIYLm1lZGlhdGFnLmF1dGgudjEuQXV0aG9yUgl1cGRhdGVkQnkSEgoEcGF0aBgL'
    'IAMoCVIEcGF0aBIfCgtjaGlsZF9jb3VudBgMIAEoBVIKY2hpbGRDb3VudEoECAIQA1IJdm9jYW'
    'Jfa2V5');

@$core.Deprecated('Use listLabelsRequestDescriptor instead')
const ListLabelsRequest$json = {
  '1': 'ListLabelsRequest',
  '2': [
    {
      '1': 'include_deprecated',
      '3': 1,
      '4': 1,
      '5': 8,
      '10': 'includeDeprecated'
    },
    {'1': 'query', '3': 2, '4': 1, '5': 9, '10': 'query'},
    {'1': 'page_size', '3': 3, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 4, '4': 1, '5': 9, '10': 'pageToken'},
    {
      '1': 'parent_value_id',
      '3': 5,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'parentValueId',
      '17': true
    },
    {
      '1': 'order',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.mediatag.compose.v1.LabelOrder',
      '10': 'order'
    },
    {'1': 'value_ids', '3': 7, '4': 3, '5': 3, '10': 'valueIds'},
  ],
  '8': [
    {'1': '_parent_value_id'},
  ],
};

/// Descriptor for `ListLabelsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listLabelsRequestDescriptor = $convert.base64Decode(
    'ChFMaXN0TGFiZWxzUmVxdWVzdBItChJpbmNsdWRlX2RlcHJlY2F0ZWQYASABKAhSEWluY2x1ZG'
    'VEZXByZWNhdGVkEhQKBXF1ZXJ5GAIgASgJUgVxdWVyeRIbCglwYWdlX3NpemUYAyABKAVSCHBh'
    'Z2VTaXplEh0KCnBhZ2VfdG9rZW4YBCABKAlSCXBhZ2VUb2tlbhIrCg9wYXJlbnRfdmFsdWVfaW'
    'QYBSABKANIAFINcGFyZW50VmFsdWVJZIgBARI1CgVvcmRlchgGIAEoDjIfLm1lZGlhdGFnLmNv'
    'bXBvc2UudjEuTGFiZWxPcmRlclIFb3JkZXISGwoJdmFsdWVfaWRzGAcgAygDUgh2YWx1ZUlkc0'
    'ISChBfcGFyZW50X3ZhbHVlX2lk');

@$core.Deprecated('Use listLabelsResponseDescriptor instead')
const ListLabelsResponse$json = {
  '1': 'ListLabelsResponse',
  '2': [
    {
      '1': 'labels',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.compose.v1.LabelValue',
      '10': 'labels'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
    {'1': 'total_count', '3': 3, '4': 1, '5': 5, '10': 'totalCount'},
  ],
};

/// Descriptor for `ListLabelsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listLabelsResponseDescriptor = $convert.base64Decode(
    'ChJMaXN0TGFiZWxzUmVzcG9uc2USNwoGbGFiZWxzGAEgAygLMh8ubWVkaWF0YWcuY29tcG9zZS'
    '52MS5MYWJlbFZhbHVlUgZsYWJlbHMSJgoPbmV4dF9wYWdlX3Rva2VuGAIgASgJUg1uZXh0UGFn'
    'ZVRva2VuEh8KC3RvdGFsX2NvdW50GAMgASgFUgp0b3RhbENvdW50');

@$core.Deprecated('Use createLabelValueRequestDescriptor instead')
const CreateLabelValueRequest$json = {
  '1': 'CreateLabelValueRequest',
  '2': [
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'parent_value_id', '3': 4, '4': 1, '5': 3, '10': 'parentValueId'},
    {
      '1': 'code',
      '3': 5,
      '4': 1,
      '5': 9,
      '8': {'3': true},
      '10': 'code',
    },
    {'1': 'unit', '3': 6, '4': 1, '5': 9, '10': 'unit'},
  ],
  '9': [
    {'1': 1, '2': 2},
  ],
  '10': ['vocab_key'],
};

/// Descriptor for `CreateLabelValueRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createLabelValueRequestDescriptor = $convert.base64Decode(
    'ChdDcmVhdGVMYWJlbFZhbHVlUmVxdWVzdBISCgRuYW1lGAIgASgJUgRuYW1lEiAKC2Rlc2NyaX'
    'B0aW9uGAMgASgJUgtkZXNjcmlwdGlvbhImCg9wYXJlbnRfdmFsdWVfaWQYBCABKANSDXBhcmVu'
    'dFZhbHVlSWQSFgoEY29kZRgFIAEoCUICGAFSBGNvZGUSEgoEdW5pdBgGIAEoCVIEdW5pdEoECA'
    'EQAlIJdm9jYWJfa2V5');

@$core.Deprecated('Use createLabelValueResponseDescriptor instead')
const CreateLabelValueResponse$json = {
  '1': 'CreateLabelValueResponse',
  '2': [
    {
      '1': 'value',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.LabelValue',
      '10': 'value'
    },
  ],
};

/// Descriptor for `CreateLabelValueResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createLabelValueResponseDescriptor =
    $convert.base64Decode(
        'ChhDcmVhdGVMYWJlbFZhbHVlUmVzcG9uc2USNQoFdmFsdWUYASABKAsyHy5tZWRpYXRhZy5jb2'
        '1wb3NlLnYxLkxhYmVsVmFsdWVSBXZhbHVl');

@$core.Deprecated('Use updateLabelValueRequestDescriptor instead')
const UpdateLabelValueRequest$json = {
  '1': 'UpdateLabelValueRequest',
  '2': [
    {
      '1': 'value',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.LabelValue',
      '10': 'value'
    },
    {
      '1': 'update_mask',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '10': 'updateMask'
    },
  ],
};

/// Descriptor for `UpdateLabelValueRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateLabelValueRequestDescriptor = $convert.base64Decode(
    'ChdVcGRhdGVMYWJlbFZhbHVlUmVxdWVzdBI1CgV2YWx1ZRgBIAEoCzIfLm1lZGlhdGFnLmNvbX'
    'Bvc2UudjEuTGFiZWxWYWx1ZVIFdmFsdWUSOwoLdXBkYXRlX21hc2sYAiABKAsyGi5nb29nbGUu'
    'cHJvdG9idWYuRmllbGRNYXNrUgp1cGRhdGVNYXNr');

@$core.Deprecated('Use updateLabelValueResponseDescriptor instead')
const UpdateLabelValueResponse$json = {
  '1': 'UpdateLabelValueResponse',
  '2': [
    {
      '1': 'value',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.compose.v1.LabelValue',
      '10': 'value'
    },
  ],
};

/// Descriptor for `UpdateLabelValueResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateLabelValueResponseDescriptor =
    $convert.base64Decode(
        'ChhVcGRhdGVMYWJlbFZhbHVlUmVzcG9uc2USNQoFdmFsdWUYASABKAsyHy5tZWRpYXRhZy5jb2'
        '1wb3NlLnYxLkxhYmVsVmFsdWVSBXZhbHVl');

@$core.Deprecated('Use deleteLabelValueRequestDescriptor instead')
const DeleteLabelValueRequest$json = {
  '1': 'DeleteLabelValueRequest',
  '2': [
    {'1': 'value_id', '3': 1, '4': 1, '5': 3, '10': 'valueId'},
  ],
};

/// Descriptor for `DeleteLabelValueRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteLabelValueRequestDescriptor =
    $convert.base64Decode(
        'ChdEZWxldGVMYWJlbFZhbHVlUmVxdWVzdBIZCgh2YWx1ZV9pZBgBIAEoA1IHdmFsdWVJZA==');

@$core.Deprecated('Use deleteLabelValueResponseDescriptor instead')
const DeleteLabelValueResponse$json = {
  '1': 'DeleteLabelValueResponse',
};

/// Descriptor for `DeleteLabelValueResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteLabelValueResponseDescriptor =
    $convert.base64Decode('ChhEZWxldGVMYWJlbFZhbHVlUmVzcG9uc2U=');

const $core.Map<$core.String, $core.dynamic> MediaComposeServiceBase$json = {
  '1': 'MediaComposeService',
  '2': [
    {
      '1': 'GetTimeline',
      '2': '.mediatag.compose.v1.GetTimelineRequest',
      '3': '.mediatag.compose.v1.GetTimelineResponse'
    },
    {
      '1': 'ListTimelines',
      '2': '.mediatag.compose.v1.ListTimelinesRequest',
      '3': '.mediatag.compose.v1.ListTimelinesResponse'
    },
    {
      '1': 'UpdateTimeline',
      '2': '.mediatag.compose.v1.UpdateTimelineRequest',
      '3': '.mediatag.compose.v1.UpdateTimelineResponse'
    },
    {
      '1': 'DeleteTimeline',
      '2': '.mediatag.compose.v1.DeleteTimelineRequest',
      '3': '.mediatag.compose.v1.DeleteTimelineResponse'
    },
    {
      '1': 'CreateTrack',
      '2': '.mediatag.compose.v1.CreateTrackRequest',
      '3': '.mediatag.compose.v1.CreateTrackResponse'
    },
    {
      '1': 'UpdateTrack',
      '2': '.mediatag.compose.v1.UpdateTrackRequest',
      '3': '.mediatag.compose.v1.UpdateTrackResponse'
    },
    {
      '1': 'DeleteTrack',
      '2': '.mediatag.compose.v1.DeleteTrackRequest',
      '3': '.mediatag.compose.v1.DeleteTrackResponse'
    },
    {
      '1': 'CreateClip',
      '2': '.mediatag.compose.v1.CreateClipRequest',
      '3': '.mediatag.compose.v1.CreateClipResponse'
    },
    {
      '1': 'GetClip',
      '2': '.mediatag.compose.v1.GetClipRequest',
      '3': '.mediatag.compose.v1.GetClipResponse'
    },
    {
      '1': 'UpdateClip',
      '2': '.mediatag.compose.v1.UpdateClipRequest',
      '3': '.mediatag.compose.v1.UpdateClipResponse'
    },
    {
      '1': 'DeleteClip',
      '2': '.mediatag.compose.v1.DeleteClipRequest',
      '3': '.mediatag.compose.v1.DeleteClipResponse'
    },
    {
      '1': 'ReviewClips',
      '2': '.mediatag.compose.v1.ReviewClipsRequest',
      '3': '.mediatag.compose.v1.ReviewClipsResponse'
    },
  ],
};

@$core.Deprecated('Use mediaComposeServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    MediaComposeServiceBase$messageJson = {
  '.mediatag.compose.v1.GetTimelineRequest': GetTimelineRequest$json,
  '.mediatag.compose.v1.GetTimelineResponse': GetTimelineResponse$json,
  '.mediatag.compose.v1.Timeline': Timeline$json,
  '.google.protobuf.Timestamp': $0.Timestamp$json,
  '.mediatag.auth.v1.Author': $1.Author$json,
  '.mediatag.compose.v1.Track': Track$json,
  '.mediatag.compose.v1.Clip': Clip$json,
  '.mediatag.compose.v1.ClipSource': ClipSource$json,
  '.google.protobuf.Struct': $2.Struct$json,
  '.google.protobuf.Struct.FieldsEntry': $2.Struct_FieldsEntry$json,
  '.google.protobuf.Value': $2.Value$json,
  '.google.protobuf.ListValue': $2.ListValue$json,
  '.mediatag.compose.v1.ClipProvenance': ClipProvenance$json,
  '.mediatag.compose.v1.ClipRelation': ClipRelation$json,
  '.mediatag.asset.v1.Asset': $3.Asset$json,
  '.mediatag.asset.v1.Provenance': $3.Provenance$json,
  '.mediatag.asset.v1.DisplayField': $3.DisplayField$json,
  '.mediatag.run.v1.Run': $5.Run$json,
  '.mediatag.run.v1.RunTarget': $5.RunTarget$json,
  '.mediatag.run.v1.RunWait': $5.RunWait$json,
  '.mediatag.compose.v1.ListTimelinesRequest': ListTimelinesRequest$json,
  '.mediatag.compose.v1.ListTimelinesResponse': ListTimelinesResponse$json,
  '.mediatag.compose.v1.UpdateTimelineRequest': UpdateTimelineRequest$json,
  '.google.protobuf.FieldMask': $4.FieldMask$json,
  '.mediatag.compose.v1.UpdateTimelineResponse': UpdateTimelineResponse$json,
  '.mediatag.compose.v1.DeleteTimelineRequest': DeleteTimelineRequest$json,
  '.mediatag.compose.v1.DeleteTimelineResponse': DeleteTimelineResponse$json,
  '.mediatag.compose.v1.CreateTrackRequest': CreateTrackRequest$json,
  '.mediatag.compose.v1.CreateTrackResponse': CreateTrackResponse$json,
  '.mediatag.compose.v1.UpdateTrackRequest': UpdateTrackRequest$json,
  '.mediatag.compose.v1.UpdateTrackResponse': UpdateTrackResponse$json,
  '.mediatag.compose.v1.DeleteTrackRequest': DeleteTrackRequest$json,
  '.mediatag.compose.v1.DeleteTrackResponse': DeleteTrackResponse$json,
  '.mediatag.compose.v1.CreateClipRequest': CreateClipRequest$json,
  '.mediatag.compose.v1.CreateClipResponse': CreateClipResponse$json,
  '.mediatag.compose.v1.GetClipRequest': GetClipRequest$json,
  '.mediatag.compose.v1.GetClipResponse': GetClipResponse$json,
  '.mediatag.compose.v1.UpdateClipRequest': UpdateClipRequest$json,
  '.mediatag.compose.v1.UpdateClipResponse': UpdateClipResponse$json,
  '.mediatag.compose.v1.DeleteClipRequest': DeleteClipRequest$json,
  '.mediatag.compose.v1.DeleteClipResponse': DeleteClipResponse$json,
  '.mediatag.compose.v1.ReviewClipsRequest': ReviewClipsRequest$json,
  '.mediatag.compose.v1.ReviewClipsResponse': ReviewClipsResponse$json,
};

/// Descriptor for `MediaComposeService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List mediaComposeServiceDescriptor = $convert.base64Decode(
    'ChNNZWRpYUNvbXBvc2VTZXJ2aWNlEmAKC0dldFRpbWVsaW5lEicubWVkaWF0YWcuY29tcG9zZS'
    '52MS5HZXRUaW1lbGluZVJlcXVlc3QaKC5tZWRpYXRhZy5jb21wb3NlLnYxLkdldFRpbWVsaW5l'
    'UmVzcG9uc2USZgoNTGlzdFRpbWVsaW5lcxIpLm1lZGlhdGFnLmNvbXBvc2UudjEuTGlzdFRpbW'
    'VsaW5lc1JlcXVlc3QaKi5tZWRpYXRhZy5jb21wb3NlLnYxLkxpc3RUaW1lbGluZXNSZXNwb25z'
    'ZRJpCg5VcGRhdGVUaW1lbGluZRIqLm1lZGlhdGFnLmNvbXBvc2UudjEuVXBkYXRlVGltZWxpbm'
    'VSZXF1ZXN0GisubWVkaWF0YWcuY29tcG9zZS52MS5VcGRhdGVUaW1lbGluZVJlc3BvbnNlEmkK'
    'DkRlbGV0ZVRpbWVsaW5lEioubWVkaWF0YWcuY29tcG9zZS52MS5EZWxldGVUaW1lbGluZVJlcX'
    'Vlc3QaKy5tZWRpYXRhZy5jb21wb3NlLnYxLkRlbGV0ZVRpbWVsaW5lUmVzcG9uc2USYAoLQ3Jl'
    'YXRlVHJhY2sSJy5tZWRpYXRhZy5jb21wb3NlLnYxLkNyZWF0ZVRyYWNrUmVxdWVzdBooLm1lZG'
    'lhdGFnLmNvbXBvc2UudjEuQ3JlYXRlVHJhY2tSZXNwb25zZRJgCgtVcGRhdGVUcmFjaxInLm1l'
    'ZGlhdGFnLmNvbXBvc2UudjEuVXBkYXRlVHJhY2tSZXF1ZXN0GigubWVkaWF0YWcuY29tcG9zZS'
    '52MS5VcGRhdGVUcmFja1Jlc3BvbnNlEmAKC0RlbGV0ZVRyYWNrEicubWVkaWF0YWcuY29tcG9z'
    'ZS52MS5EZWxldGVUcmFja1JlcXVlc3QaKC5tZWRpYXRhZy5jb21wb3NlLnYxLkRlbGV0ZVRyYW'
    'NrUmVzcG9uc2USXQoKQ3JlYXRlQ2xpcBImLm1lZGlhdGFnLmNvbXBvc2UudjEuQ3JlYXRlQ2xp'
    'cFJlcXVlc3QaJy5tZWRpYXRhZy5jb21wb3NlLnYxLkNyZWF0ZUNsaXBSZXNwb25zZRJUCgdHZX'
    'RDbGlwEiMubWVkaWF0YWcuY29tcG9zZS52MS5HZXRDbGlwUmVxdWVzdBokLm1lZGlhdGFnLmNv'
    'bXBvc2UudjEuR2V0Q2xpcFJlc3BvbnNlEl0KClVwZGF0ZUNsaXASJi5tZWRpYXRhZy5jb21wb3'
    'NlLnYxLlVwZGF0ZUNsaXBSZXF1ZXN0GicubWVkaWF0YWcuY29tcG9zZS52MS5VcGRhdGVDbGlw'
    'UmVzcG9uc2USXQoKRGVsZXRlQ2xpcBImLm1lZGlhdGFnLmNvbXBvc2UudjEuRGVsZXRlQ2xpcF'
    'JlcXVlc3QaJy5tZWRpYXRhZy5jb21wb3NlLnYxLkRlbGV0ZUNsaXBSZXNwb25zZRJgCgtSZXZp'
    'ZXdDbGlwcxInLm1lZGlhdGFnLmNvbXBvc2UudjEuUmV2aWV3Q2xpcHNSZXF1ZXN0GigubWVkaW'
    'F0YWcuY29tcG9zZS52MS5SZXZpZXdDbGlwc1Jlc3BvbnNl');

const $core.Map<$core.String, $core.dynamic> LabelServiceBase$json = {
  '1': 'LabelService',
  '2': [
    {
      '1': 'ListLabels',
      '2': '.mediatag.compose.v1.ListLabelsRequest',
      '3': '.mediatag.compose.v1.ListLabelsResponse'
    },
    {
      '1': 'CreateLabelValue',
      '2': '.mediatag.compose.v1.CreateLabelValueRequest',
      '3': '.mediatag.compose.v1.CreateLabelValueResponse'
    },
    {
      '1': 'UpdateLabelValue',
      '2': '.mediatag.compose.v1.UpdateLabelValueRequest',
      '3': '.mediatag.compose.v1.UpdateLabelValueResponse'
    },
    {
      '1': 'DeleteLabelValue',
      '2': '.mediatag.compose.v1.DeleteLabelValueRequest',
      '3': '.mediatag.compose.v1.DeleteLabelValueResponse'
    },
  ],
};

@$core.Deprecated('Use labelServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    LabelServiceBase$messageJson = {
  '.mediatag.compose.v1.ListLabelsRequest': ListLabelsRequest$json,
  '.mediatag.compose.v1.ListLabelsResponse': ListLabelsResponse$json,
  '.mediatag.compose.v1.LabelValue': LabelValue$json,
  '.mediatag.auth.v1.Author': $1.Author$json,
  '.mediatag.compose.v1.CreateLabelValueRequest': CreateLabelValueRequest$json,
  '.mediatag.compose.v1.CreateLabelValueResponse':
      CreateLabelValueResponse$json,
  '.mediatag.compose.v1.UpdateLabelValueRequest': UpdateLabelValueRequest$json,
  '.google.protobuf.FieldMask': $4.FieldMask$json,
  '.mediatag.compose.v1.UpdateLabelValueResponse':
      UpdateLabelValueResponse$json,
  '.mediatag.compose.v1.DeleteLabelValueRequest': DeleteLabelValueRequest$json,
  '.mediatag.compose.v1.DeleteLabelValueResponse':
      DeleteLabelValueResponse$json,
};

/// Descriptor for `LabelService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List labelServiceDescriptor = $convert.base64Decode(
    'CgxMYWJlbFNlcnZpY2USXQoKTGlzdExhYmVscxImLm1lZGlhdGFnLmNvbXBvc2UudjEuTGlzdE'
    'xhYmVsc1JlcXVlc3QaJy5tZWRpYXRhZy5jb21wb3NlLnYxLkxpc3RMYWJlbHNSZXNwb25zZRJv'
    'ChBDcmVhdGVMYWJlbFZhbHVlEiwubWVkaWF0YWcuY29tcG9zZS52MS5DcmVhdGVMYWJlbFZhbH'
    'VlUmVxdWVzdBotLm1lZGlhdGFnLmNvbXBvc2UudjEuQ3JlYXRlTGFiZWxWYWx1ZVJlc3BvbnNl'
    'Em8KEFVwZGF0ZUxhYmVsVmFsdWUSLC5tZWRpYXRhZy5jb21wb3NlLnYxLlVwZGF0ZUxhYmVsVm'
    'FsdWVSZXF1ZXN0Gi0ubWVkaWF0YWcuY29tcG9zZS52MS5VcGRhdGVMYWJlbFZhbHVlUmVzcG9u'
    'c2USbwoQRGVsZXRlTGFiZWxWYWx1ZRIsLm1lZGlhdGFnLmNvbXBvc2UudjEuRGVsZXRlTGFiZW'
    'xWYWx1ZVJlcXVlc3QaLS5tZWRpYXRhZy5jb21wb3NlLnYxLkRlbGV0ZUxhYmVsVmFsdWVSZXNw'
    'b25zZQ==');
