// This is a generated file - do not edit.
//
// Generated from mediatag/comment/v1/comment.proto.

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
import '../../../google/protobuf/struct.pbjson.dart' as $0;
import '../../../google/protobuf/timestamp.pbjson.dart' as $1;
import '../../auth/v1/auth.pbjson.dart' as $3;
import '../../run/v1/run.pbjson.dart' as $2;

@$core.Deprecated('Use commentOriginDescriptor instead')
const CommentOrigin$json = {
  '1': 'CommentOrigin',
  '2': [
    {'1': 'COMMENT_ORIGIN_UNSPECIFIED', '2': 0},
    {'1': 'COMMENT_ORIGIN_MANUAL', '2': 1},
    {'1': 'COMMENT_ORIGIN_AUTO', '2': 2},
  ],
};

/// Descriptor for `CommentOrigin`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commentOriginDescriptor = $convert.base64Decode(
    'Cg1Db21tZW50T3JpZ2luEh4KGkNPTU1FTlRfT1JJR0lOX1VOU1BFQ0lGSUVEEAASGQoVQ09NTU'
    'VOVF9PUklHSU5fTUFOVUFMEAESFwoTQ09NTUVOVF9PUklHSU5fQVVUTxAC');

@$core.Deprecated('Use commentDescriptor instead')
const Comment$json = {
  '1': 'Comment',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {'1': 'audio_asset_id', '3': 5, '4': 1, '5': 3, '10': 'audioAssetId'},
    {'1': 'video_asset_id', '3': 6, '4': 1, '5': 3, '10': 'videoAssetId'},
    {
      '1': 'context',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.ListValue',
      '10': 'context'
    },
    {
      '1': 'started_at',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedAt'
    },
    {
      '1': 'created_at',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'createdAt'
    },
    {
      '1': 'updated_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'updatedAt'
    },
    {
      '1': 'stt',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.mediatag.run.v1.Run',
      '10': 'stt'
    },
    {
      '1': 'subtitle_asset_id',
      '3': 12,
      '4': 1,
      '5': 3,
      '10': 'subtitleAssetId'
    },
    {
      '1': 'created_by',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
    {
      '1': 'notes',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentTarget',
      '10': 'targets'
    },
    {
      '1': 'parent_comment_id',
      '3': 17,
      '4': 1,
      '5': 3,
      '10': 'parentCommentId'
    },
    {'1': 'reply_count', '3': 18, '4': 1, '5': 5, '10': 'replyCount'},
    {
      '1': 'deleted_at',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'deletedAt'
    },
    {
      '1': 'placements',
      '3': 20,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentPlacement',
      '10': 'placements'
    },
    {
      '1': 'origin',
      '3': 22,
      '4': 1,
      '5': 14,
      '6': '.mediatag.comment.v1.CommentOrigin',
      '10': 'origin'
    },
    {'1': 'run_id', '3': 23, '4': 1, '5': 3, '10': 'runId'},
    {'1': 'external_id', '3': 24, '4': 1, '5': 9, '10': 'externalId'},
    {
      '1': 'author',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'author'
    },
    {
      '1': 'confidence',
      '3': 26,
      '4': 1,
      '5': 1,
      '9': 0,
      '10': 'confidence',
      '17': true
    },
    {'1': 'label_value_id', '3': 21, '4': 1, '5': 3, '10': 'labelValueId'},
    {'1': 'label_path', '3': 27, '4': 3, '5': 9, '10': 'labelPath'},
  ],
  '8': [
    {'1': '_confidence'},
  ],
  '9': [
    {'1': 2, '2': 3},
    {'1': 3, '2': 4},
    {'1': 4, '2': 5},
  ],
  '10': ['job_id', 'pass_id', 'body'],
};

/// Descriptor for `Comment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentDescriptor = $convert.base64Decode(
    'CgdDb21tZW50Eh0KCmNvbW1lbnRfaWQYASABKANSCWNvbW1lbnRJZBIkCg5hdWRpb19hc3NldF'
    '9pZBgFIAEoA1IMYXVkaW9Bc3NldElkEiQKDnZpZGVvX2Fzc2V0X2lkGAYgASgDUgx2aWRlb0Fz'
    'c2V0SWQSNAoHY29udGV4dBgHIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5MaXN0VmFsdWVSB2Nvbn'
    'RleHQSOQoKc3RhcnRlZF9hdBgIIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXN0'
    'YXJ0ZWRBdBI5CgpjcmVhdGVkX2F0GAkgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcF'
    'IJY3JlYXRlZEF0EjkKCnVwZGF0ZWRfYXQYCiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0'
    'YW1wUgl1cGRhdGVkQXQSJgoDc3R0GAsgASgLMhQubWVkaWF0YWcucnVuLnYxLlJ1blIDc3R0Ei'
    'oKEXN1YnRpdGxlX2Fzc2V0X2lkGAwgASgDUg9zdWJ0aXRsZUFzc2V0SWQSNwoKY3JlYXRlZF9i'
    'eRgNIAEoCzIYLm1lZGlhdGFnLmF1dGgudjEuQXV0aG9yUgljcmVhdGVkQnkSNwoKdXBkYXRlZF'
    '9ieRgOIAEoCzIYLm1lZGlhdGFnLmF1dGgudjEuQXV0aG9yUgl1cGRhdGVkQnkSNgoFbm90ZXMY'
    'DyADKAsyIC5tZWRpYXRhZy5jb21tZW50LnYxLkNvbW1lbnROb3RlUgVub3RlcxI8Cgd0YXJnZX'
    'RzGBAgAygLMiIubWVkaWF0YWcuY29tbWVudC52MS5Db21tZW50VGFyZ2V0Ugd0YXJnZXRzEioK'
    'EXBhcmVudF9jb21tZW50X2lkGBEgASgDUg9wYXJlbnRDb21tZW50SWQSHwoLcmVwbHlfY291bn'
    'QYEiABKAVSCnJlcGx5Q291bnQSOQoKZGVsZXRlZF9hdBgTIAEoCzIaLmdvb2dsZS5wcm90b2J1'
    'Zi5UaW1lc3RhbXBSCWRlbGV0ZWRBdBJFCgpwbGFjZW1lbnRzGBQgAygLMiUubWVkaWF0YWcuY2'
    '9tbWVudC52MS5Db21tZW50UGxhY2VtZW50UgpwbGFjZW1lbnRzEjoKBm9yaWdpbhgWIAEoDjIi'
    'Lm1lZGlhdGFnLmNvbW1lbnQudjEuQ29tbWVudE9yaWdpblIGb3JpZ2luEhUKBnJ1bl9pZBgXIA'
    'EoA1IFcnVuSWQSHwoLZXh0ZXJuYWxfaWQYGCABKAlSCmV4dGVybmFsSWQSMAoGYXV0aG9yGBkg'
    'ASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSBmF1dGhvchIjCgpjb25maWRlbmNlGBogAS'
    'gBSABSCmNvbmZpZGVuY2WIAQESJAoObGFiZWxfdmFsdWVfaWQYFSABKANSDGxhYmVsVmFsdWVJ'
    'ZBIdCgpsYWJlbF9wYXRoGBsgAygJUglsYWJlbFBhdGhCDQoLX2NvbmZpZGVuY2VKBAgCEANKBA'
    'gDEARKBAgEEAVSBmpvYl9pZFIHcGFzc19pZFIEYm9keQ==');

@$core.Deprecated('Use commentNoteDescriptor instead')
const CommentNote$json = {
  '1': 'CommentNote',
  '2': [
    {'1': 't_ms', '3': 1, '4': 1, '5': 3, '9': 0, '10': 'tMs', '17': true},
    {'1': 'end_ms', '3': 2, '4': 1, '5': 3, '9': 1, '10': 'endMs', '17': true},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'source', '3': 4, '4': 1, '5': 9, '10': 'source'},
  ],
  '8': [
    {'1': '_t_ms'},
    {'1': '_end_ms'},
  ],
};

/// Descriptor for `CommentNote`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentNoteDescriptor = $convert.base64Decode(
    'CgtDb21tZW50Tm90ZRIWCgR0X21zGAEgASgDSABSA3RNc4gBARIaCgZlbmRfbXMYAiABKANIAV'
    'IFZW5kTXOIAQESEgoEdGV4dBgDIAEoCVIEdGV4dBIWCgZzb3VyY2UYBCABKAlSBnNvdXJjZUIH'
    'CgVfdF9tc0IJCgdfZW5kX21z');

@$core.Deprecated('Use commentTargetDescriptor instead')
const CommentTarget$json = {
  '1': 'CommentTarget',
  '2': [
    {'1': 'target_id', '3': 11, '4': 1, '5': 3, '10': 'targetId'},
    {'1': 'job_id', '3': 10, '4': 1, '5': 3, '10': 'jobId'},
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.AssetRange',
      '9': 0,
      '10': 'asset'
    },
    {
      '1': 'timeline',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.TimelineRange',
      '9': 0,
      '10': 'timeline'
    },
    {'1': 'clip_id', '3': 3, '4': 1, '5': 3, '9': 0, '10': 'clipId'},
    {
      '1': 'inspection',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.InspectionRef',
      '9': 0,
      '10': 'inspection'
    },
    {
      '1': 'clip_range',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.ClipRange',
      '9': 0,
      '10': 'clipRange'
    },
    {'1': 'job', '3': 6, '4': 1, '5': 8, '9': 0, '10': 'job'},
    {'1': 'pass_id', '3': 7, '4': 1, '5': 3, '9': 0, '10': 'passId'},
    {'1': 'comment_id', '3': 8, '4': 1, '5': 3, '9': 0, '10': 'commentId'},
  ],
  '8': [
    {'1': 'target'},
  ],
};

/// Descriptor for `CommentTarget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentTargetDescriptor = $convert.base64Decode(
    'Cg1Db21tZW50VGFyZ2V0EhsKCXRhcmdldF9pZBgLIAEoA1IIdGFyZ2V0SWQSFQoGam9iX2lkGA'
    'ogASgDUgVqb2JJZBI3CgVhc3NldBgBIAEoCzIfLm1lZGlhdGFnLmNvbW1lbnQudjEuQXNzZXRS'
    'YW5nZUgAUgVhc3NldBJACgh0aW1lbGluZRgCIAEoCzIiLm1lZGlhdGFnLmNvbW1lbnQudjEuVG'
    'ltZWxpbmVSYW5nZUgAUgh0aW1lbGluZRIZCgdjbGlwX2lkGAMgASgDSABSBmNsaXBJZBJECgpp'
    'bnNwZWN0aW9uGAQgASgLMiIubWVkaWF0YWcuY29tbWVudC52MS5JbnNwZWN0aW9uUmVmSABSCm'
    'luc3BlY3Rpb24SPwoKY2xpcF9yYW5nZRgFIAEoCzIeLm1lZGlhdGFnLmNvbW1lbnQudjEuQ2xp'
    'cFJhbmdlSABSCWNsaXBSYW5nZRISCgNqb2IYBiABKAhIAFIDam9iEhkKB3Bhc3NfaWQYByABKA'
    'NIAFIGcGFzc0lkEh8KCmNvbW1lbnRfaWQYCCABKANIAFIJY29tbWVudElkQggKBnRhcmdldA==');

@$core.Deprecated('Use assetRangeDescriptor instead')
const AssetRange$json = {
  '1': 'AssetRange',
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
  ],
  '8': [
    {'1': '_start_ns'},
    {'1': '_end_ns'},
  ],
};

/// Descriptor for `AssetRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assetRangeDescriptor = $convert.base64Decode(
    'CgpBc3NldFJhbmdlEhkKCGFzc2V0X2lkGAEgASgDUgdhc3NldElkEh4KCHN0YXJ0X25zGAIgAS'
    'gDSABSB3N0YXJ0TnOIAQESGgoGZW5kX25zGAMgASgDSAFSBWVuZE5ziAEBEjEKB2xvY2F0b3IY'
    'BCABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0Ugdsb2NhdG9yQgsKCV9zdGFydF9uc0IJCg'
    'dfZW5kX25z');

@$core.Deprecated('Use timelineRangeDescriptor instead')
const TimelineRange$json = {
  '1': 'TimelineRange',
  '2': [
    {'1': 'start_ns', '3': 1, '4': 1, '5': 3, '10': 'startNs'},
    {'1': 'end_ns', '3': 2, '4': 1, '5': 3, '10': 'endNs'},
  ],
};

/// Descriptor for `TimelineRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List timelineRangeDescriptor = $convert.base64Decode(
    'Cg1UaW1lbGluZVJhbmdlEhkKCHN0YXJ0X25zGAEgASgDUgdzdGFydE5zEhUKBmVuZF9ucxgCIA'
    'EoA1IFZW5kTnM=');

@$core.Deprecated('Use inspectionRefDescriptor instead')
const InspectionRef$json = {
  '1': 'InspectionRef',
  '2': [
    {'1': 'table', '3': 1, '4': 1, '5': 9, '10': 'table'},
    {'1': 'row_id', '3': 2, '4': 1, '5': 3, '10': 'rowId'},
  ],
};

/// Descriptor for `InspectionRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inspectionRefDescriptor = $convert.base64Decode(
    'Cg1JbnNwZWN0aW9uUmVmEhQKBXRhYmxlGAEgASgJUgV0YWJsZRIVCgZyb3dfaWQYAiABKANSBX'
    'Jvd0lk');

@$core.Deprecated('Use commentPlacementDescriptor instead')
const CommentPlacement$json = {
  '1': 'CommentPlacement',
  '2': [
    {'1': 'clip_id', '3': 1, '4': 1, '5': 3, '10': 'clipId'},
    {'1': 'track_id', '3': 2, '4': 1, '5': 3, '10': 'trackId'},
    {'1': 'timeline_start_ns', '3': 3, '4': 1, '5': 3, '10': 'timelineStartNs'},
    {'1': 'timeline_end_ns', '3': 4, '4': 1, '5': 3, '10': 'timelineEndNs'},
  ],
};

/// Descriptor for `CommentPlacement`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentPlacementDescriptor = $convert.base64Decode(
    'ChBDb21tZW50UGxhY2VtZW50EhcKB2NsaXBfaWQYASABKANSBmNsaXBJZBIZCgh0cmFja19pZB'
    'gCIAEoA1IHdHJhY2tJZBIqChF0aW1lbGluZV9zdGFydF9ucxgDIAEoA1IPdGltZWxpbmVTdGFy'
    'dE5zEiYKD3RpbWVsaW5lX2VuZF9ucxgEIAEoA1INdGltZWxpbmVFbmROcw==');

@$core.Deprecated('Use clipRangeDescriptor instead')
const ClipRange$json = {
  '1': 'ClipRange',
  '2': [
    {'1': 'clip_id', '3': 1, '4': 1, '5': 3, '10': 'clipId'},
    {'1': 'timeline_start_ns', '3': 2, '4': 1, '5': 3, '10': 'timelineStartNs'},
    {'1': 'timeline_end_ns', '3': 3, '4': 1, '5': 3, '10': 'timelineEndNs'},
    {
      '1': 'locator',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'locator'
    },
  ],
};

/// Descriptor for `ClipRange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clipRangeDescriptor = $convert.base64Decode(
    'CglDbGlwUmFuZ2USFwoHY2xpcF9pZBgBIAEoA1IGY2xpcElkEioKEXRpbWVsaW5lX3N0YXJ0X2'
    '5zGAIgASgDUg90aW1lbGluZVN0YXJ0TnMSJgoPdGltZWxpbmVfZW5kX25zGAMgASgDUg10aW1l'
    'bGluZUVuZE5zEjEKB2xvY2F0b3IYBCABKAsyFy5nb29nbGUucHJvdG9idWYuU3RydWN0Ugdsb2'
    'NhdG9y');

@$core.Deprecated('Use createCommentRequestDescriptor instead')
const CreateCommentRequest$json = {
  '1': 'CreateCommentRequest',
  '2': [
    {'1': 'audio_asset_id', '3': 4, '4': 1, '5': 3, '10': 'audioAssetId'},
    {'1': 'video_asset_id', '3': 5, '4': 1, '5': 3, '10': 'videoAssetId'},
    {
      '1': 'context',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.ListValue',
      '10': 'context'
    },
    {
      '1': 'started_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedAt'
    },
    {
      '1': 'notes',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentTarget',
      '10': 'targets'
    },
    {
      '1': 'parent_comment_id',
      '3': 10,
      '4': 1,
      '5': 3,
      '10': 'parentCommentId'
    },
    {'1': 'label_value_id', '3': 11, '4': 1, '5': 3, '10': 'labelValueId'},
    {
      '1': 'author_account_id',
      '3': 12,
      '4': 1,
      '5': 3,
      '10': 'authorAccountId'
    },
  ],
  '9': [
    {'1': 1, '2': 2},
    {'1': 2, '2': 3},
    {'1': 3, '2': 4},
  ],
  '10': ['job_id', 'pass_id', 'body'],
};

/// Descriptor for `CreateCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentRequestDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVDb21tZW50UmVxdWVzdBIkCg5hdWRpb19hc3NldF9pZBgEIAEoA1IMYXVkaW9Bc3'
    'NldElkEiQKDnZpZGVvX2Fzc2V0X2lkGAUgASgDUgx2aWRlb0Fzc2V0SWQSNAoHY29udGV4dBgG'
    'IAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5MaXN0VmFsdWVSB2NvbnRleHQSOQoKc3RhcnRlZF9hdB'
    'gHIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXN0YXJ0ZWRBdBI2CgVub3RlcxgI'
    'IAMoCzIgLm1lZGlhdGFnLmNvbW1lbnQudjEuQ29tbWVudE5vdGVSBW5vdGVzEjwKB3RhcmdldH'
    'MYCSADKAsyIi5tZWRpYXRhZy5jb21tZW50LnYxLkNvbW1lbnRUYXJnZXRSB3RhcmdldHMSKgoR'
    'cGFyZW50X2NvbW1lbnRfaWQYCiABKANSD3BhcmVudENvbW1lbnRJZBIkCg5sYWJlbF92YWx1ZV'
    '9pZBgLIAEoA1IMbGFiZWxWYWx1ZUlkEioKEWF1dGhvcl9hY2NvdW50X2lkGAwgASgDUg9hdXRo'
    'b3JBY2NvdW50SWRKBAgBEAJKBAgCEANKBAgDEARSBmpvYl9pZFIHcGFzc19pZFIEYm9keQ==');

@$core.Deprecated('Use createCommentResponseDescriptor instead')
const CreateCommentResponse$json = {
  '1': 'CreateCommentResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `CreateCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentResponseDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVDb21tZW50UmVzcG9uc2USNgoHY29tbWVudBgBIAEoCzIcLm1lZGlhdGFnLmNvbW'
    '1lbnQudjEuQ29tbWVudFIHY29tbWVudA==');

@$core.Deprecated('Use updateCommentRequestDescriptor instead')
const UpdateCommentRequest$json = {
  '1': 'UpdateCommentRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {
      '1': 'notes',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentTarget',
      '10': 'targets'
    },
    {'1': 'label_value_id', '3': 5, '4': 1, '5': 3, '10': 'labelValueId'},
    {
      '1': 'context',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.ListValue',
      '10': 'context'
    },
    {
      '1': 'update_mask',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.FieldMask',
      '10': 'updateMask'
    },
    {'1': 'author_account_id', '3': 8, '4': 1, '5': 3, '10': 'authorAccountId'},
  ],
  '9': [
    {'1': 2, '2': 3},
  ],
  '10': ['body'],
};

/// Descriptor for `UpdateCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCommentRequestDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVDb21tZW50UmVxdWVzdBIdCgpjb21tZW50X2lkGAEgASgDUgljb21tZW50SWQSNg'
    'oFbm90ZXMYAyADKAsyIC5tZWRpYXRhZy5jb21tZW50LnYxLkNvbW1lbnROb3RlUgVub3RlcxI8'
    'Cgd0YXJnZXRzGAQgAygLMiIubWVkaWF0YWcuY29tbWVudC52MS5Db21tZW50VGFyZ2V0Ugd0YX'
    'JnZXRzEiQKDmxhYmVsX3ZhbHVlX2lkGAUgASgDUgxsYWJlbFZhbHVlSWQSNAoHY29udGV4dBgG'
    'IAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5MaXN0VmFsdWVSB2NvbnRleHQSOwoLdXBkYXRlX21hc2'
    'sYByABKAsyGi5nb29nbGUucHJvdG9idWYuRmllbGRNYXNrUgp1cGRhdGVNYXNrEioKEWF1dGhv'
    'cl9hY2NvdW50X2lkGAggASgDUg9hdXRob3JBY2NvdW50SWRKBAgCEANSBGJvZHk=');

@$core.Deprecated('Use updateCommentResponseDescriptor instead')
const UpdateCommentResponse$json = {
  '1': 'UpdateCommentResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `UpdateCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCommentResponseDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVDb21tZW50UmVzcG9uc2USNgoHY29tbWVudBgBIAEoCzIcLm1lZGlhdGFnLmNvbW'
    '1lbnQudjEuQ29tbWVudFIHY29tbWVudA==');

@$core.Deprecated('Use getCommentRequestDescriptor instead')
const GetCommentRequest$json = {
  '1': 'GetCommentRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
  ],
};

/// Descriptor for `GetCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCommentRequestDescriptor = $convert.base64Decode(
    'ChFHZXRDb21tZW50UmVxdWVzdBIdCgpjb21tZW50X2lkGAEgASgDUgljb21tZW50SWQ=');

@$core.Deprecated('Use getCommentResponseDescriptor instead')
const GetCommentResponse$json = {
  '1': 'GetCommentResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `GetCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCommentResponseDescriptor = $convert.base64Decode(
    'ChJHZXRDb21tZW50UmVzcG9uc2USNgoHY29tbWVudBgBIAEoCzIcLm1lZGlhdGFnLmNvbW1lbn'
    'QudjEuQ29tbWVudFIHY29tbWVudA==');

@$core.Deprecated('Use listCommentsRequestDescriptor instead')
const ListCommentsRequest$json = {
  '1': 'ListCommentsRequest',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'pass_id', '3': 2, '4': 1, '5': 3, '10': 'passId'},
    {'1': 'asset_id', '3': 3, '4': 1, '5': 3, '10': 'assetId'},
    {'1': 'page_size', '3': 4, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 5, '4': 1, '5': 9, '10': 'pageToken'},
    {'1': 'comment_id', '3': 6, '4': 1, '5': 3, '10': 'commentId'},
    {'1': 'clip_id', '3': 7, '4': 1, '5': 3, '10': 'clipId'},
    {
      '1': 'inspection',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.InspectionRef',
      '10': 'inspection'
    },
    {
      '1': 'asset_start_ns',
      '3': 9,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'assetStartNs',
      '17': true
    },
    {
      '1': 'asset_end_ns',
      '3': 10,
      '4': 1,
      '5': 3,
      '9': 1,
      '10': 'assetEndNs',
      '17': true
    },
    {'1': 'on_timeline', '3': 11, '4': 1, '5': 8, '10': 'onTimeline'},
    {
      '1': 'include_placements',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'includePlacements'
    },
    {'1': 'include_pending', '3': 13, '4': 1, '5': 8, '10': 'includePending'},
    {'1': 'label_value_ids', '3': 15, '4': 3, '5': 3, '10': 'labelValueIds'},
    {
      '1': 'origin',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.mediatag.comment.v1.CommentOrigin',
      '10': 'origin'
    },
    {'1': 'body_query', '3': 17, '4': 1, '5': 9, '10': 'bodyQuery'},
    {'1': 'author_query', '3': 18, '4': 1, '5': 9, '10': 'authorQuery'},
    {
      '1': 'target_comment_id',
      '3': 19,
      '4': 1,
      '5': 3,
      '10': 'targetCommentId'
    },
  ],
  '8': [
    {'1': '_asset_start_ns'},
    {'1': '_asset_end_ns'},
  ],
  '9': [
    {'1': 14, '2': 15},
  ],
  '10': ['relations_only'],
};

/// Descriptor for `ListCommentsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0Q29tbWVudHNSZXF1ZXN0EhUKBmpvYl9pZBgBIAEoA1IFam9iSWQSFwoHcGFzc19pZB'
    'gCIAEoA1IGcGFzc0lkEhkKCGFzc2V0X2lkGAMgASgDUgdhc3NldElkEhsKCXBhZ2Vfc2l6ZRgE'
    'IAEoBVIIcGFnZVNpemUSHQoKcGFnZV90b2tlbhgFIAEoCVIJcGFnZVRva2VuEh0KCmNvbW1lbn'
    'RfaWQYBiABKANSCWNvbW1lbnRJZBIXCgdjbGlwX2lkGAcgASgDUgZjbGlwSWQSQgoKaW5zcGVj'
    'dGlvbhgIIAEoCzIiLm1lZGlhdGFnLmNvbW1lbnQudjEuSW5zcGVjdGlvblJlZlIKaW5zcGVjdG'
    'lvbhIpCg5hc3NldF9zdGFydF9ucxgJIAEoA0gAUgxhc3NldFN0YXJ0TnOIAQESJQoMYXNzZXRf'
    'ZW5kX25zGAogASgDSAFSCmFzc2V0RW5kTnOIAQESHwoLb25fdGltZWxpbmUYCyABKAhSCm9uVG'
    'ltZWxpbmUSLQoSaW5jbHVkZV9wbGFjZW1lbnRzGAwgASgIUhFpbmNsdWRlUGxhY2VtZW50cxIn'
    'Cg9pbmNsdWRlX3BlbmRpbmcYDSABKAhSDmluY2x1ZGVQZW5kaW5nEiYKD2xhYmVsX3ZhbHVlX2'
    'lkcxgPIAMoA1INbGFiZWxWYWx1ZUlkcxI6CgZvcmlnaW4YECABKA4yIi5tZWRpYXRhZy5jb21t'
    'ZW50LnYxLkNvbW1lbnRPcmlnaW5SBm9yaWdpbhIdCgpib2R5X3F1ZXJ5GBEgASgJUglib2R5UX'
    'VlcnkSIQoMYXV0aG9yX3F1ZXJ5GBIgASgJUgthdXRob3JRdWVyeRIqChF0YXJnZXRfY29tbWVu'
    'dF9pZBgTIAEoA1IPdGFyZ2V0Q29tbWVudElkQhEKD19hc3NldF9zdGFydF9uc0IPCg1fYXNzZX'
    'RfZW5kX25zSgQIDhAPUg5yZWxhdGlvbnNfb25seQ==');

@$core.Deprecated('Use listCommentsResponseDescriptor instead')
const ListCommentsResponse$json = {
  '1': 'ListCommentsResponse',
  '2': [
    {
      '1': 'comments',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comments'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
    {'1': 'total_count', '3': 3, '4': 1, '5': 5, '10': 'totalCount'},
  ],
};

/// Descriptor for `ListCommentsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0Q29tbWVudHNSZXNwb25zZRI4Cghjb21tZW50cxgBIAMoCzIcLm1lZGlhdGFnLmNvbW'
    '1lbnQudjEuQ29tbWVudFIIY29tbWVudHMSJgoPbmV4dF9wYWdlX3Rva2VuGAIgASgJUg1uZXh0'
    'UGFnZVRva2VuEh8KC3RvdGFsX2NvdW50GAMgASgFUgp0b3RhbENvdW50');

@$core.Deprecated('Use deleteCommentRequestDescriptor instead')
const DeleteCommentRequest$json = {
  '1': 'DeleteCommentRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
  ],
};

/// Descriptor for `DeleteCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentRequestDescriptor = $convert.base64Decode(
    'ChREZWxldGVDb21tZW50UmVxdWVzdBIdCgpjb21tZW50X2lkGAEgASgDUgljb21tZW50SWQ=');

@$core.Deprecated('Use deleteCommentResponseDescriptor instead')
const DeleteCommentResponse$json = {
  '1': 'DeleteCommentResponse',
};

/// Descriptor for `DeleteCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteCommentResponseDescriptor =
    $convert.base64Decode('ChVEZWxldGVDb21tZW50UmVzcG9uc2U=');

@$core.Deprecated('Use addCommentTargetsRequestDescriptor instead')
const AddCommentTargetsRequest$json = {
  '1': 'AddCommentTargetsRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {
      '1': 'targets',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.mediatag.comment.v1.CommentTarget',
      '10': 'targets'
    },
  ],
};

/// Descriptor for `AddCommentTargetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addCommentTargetsRequestDescriptor = $convert.base64Decode(
    'ChhBZGRDb21tZW50VGFyZ2V0c1JlcXVlc3QSHQoKY29tbWVudF9pZBgBIAEoA1IJY29tbWVudE'
    'lkEjwKB3RhcmdldHMYAiADKAsyIi5tZWRpYXRhZy5jb21tZW50LnYxLkNvbW1lbnRUYXJnZXRS'
    'B3RhcmdldHM=');

@$core.Deprecated('Use addCommentTargetsResponseDescriptor instead')
const AddCommentTargetsResponse$json = {
  '1': 'AddCommentTargetsResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `AddCommentTargetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addCommentTargetsResponseDescriptor =
    $convert.base64Decode(
        'ChlBZGRDb21tZW50VGFyZ2V0c1Jlc3BvbnNlEjYKB2NvbW1lbnQYASABKAsyHC5tZWRpYXRhZy'
        '5jb21tZW50LnYxLkNvbW1lbnRSB2NvbW1lbnQ=');

@$core.Deprecated('Use removeCommentTargetsRequestDescriptor instead')
const RemoveCommentTargetsRequest$json = {
  '1': 'RemoveCommentTargetsRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {'1': 'target_ids', '3': 2, '4': 3, '5': 3, '10': 'targetIds'},
  ],
};

/// Descriptor for `RemoveCommentTargetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeCommentTargetsRequestDescriptor =
    $convert.base64Decode(
        'ChtSZW1vdmVDb21tZW50VGFyZ2V0c1JlcXVlc3QSHQoKY29tbWVudF9pZBgBIAEoA1IJY29tbW'
        'VudElkEh0KCnRhcmdldF9pZHMYAiADKANSCXRhcmdldElkcw==');

@$core.Deprecated('Use removeCommentTargetsResponseDescriptor instead')
const RemoveCommentTargetsResponse$json = {
  '1': 'RemoveCommentTargetsResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.comment.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `RemoveCommentTargetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeCommentTargetsResponseDescriptor =
    $convert.base64Decode(
        'ChxSZW1vdmVDb21tZW50VGFyZ2V0c1Jlc3BvbnNlEjYKB2NvbW1lbnQYASABKAsyHC5tZWRpYX'
        'RhZy5jb21tZW50LnYxLkNvbW1lbnRSB2NvbW1lbnQ=');

const $core.Map<$core.String, $core.dynamic> CommentServiceBase$json = {
  '1': 'CommentService',
  '2': [
    {
      '1': 'CreateComment',
      '2': '.mediatag.comment.v1.CreateCommentRequest',
      '3': '.mediatag.comment.v1.CreateCommentResponse'
    },
    {
      '1': 'UpdateComment',
      '2': '.mediatag.comment.v1.UpdateCommentRequest',
      '3': '.mediatag.comment.v1.UpdateCommentResponse'
    },
    {
      '1': 'AddCommentTargets',
      '2': '.mediatag.comment.v1.AddCommentTargetsRequest',
      '3': '.mediatag.comment.v1.AddCommentTargetsResponse'
    },
    {
      '1': 'RemoveCommentTargets',
      '2': '.mediatag.comment.v1.RemoveCommentTargetsRequest',
      '3': '.mediatag.comment.v1.RemoveCommentTargetsResponse'
    },
    {
      '1': 'GetComment',
      '2': '.mediatag.comment.v1.GetCommentRequest',
      '3': '.mediatag.comment.v1.GetCommentResponse'
    },
    {
      '1': 'ListComments',
      '2': '.mediatag.comment.v1.ListCommentsRequest',
      '3': '.mediatag.comment.v1.ListCommentsResponse'
    },
    {
      '1': 'DeleteComment',
      '2': '.mediatag.comment.v1.DeleteCommentRequest',
      '3': '.mediatag.comment.v1.DeleteCommentResponse'
    },
  ],
};

@$core.Deprecated('Use commentServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    CommentServiceBase$messageJson = {
  '.mediatag.comment.v1.CreateCommentRequest': CreateCommentRequest$json,
  '.google.protobuf.ListValue': $0.ListValue$json,
  '.google.protobuf.Value': $0.Value$json,
  '.google.protobuf.Struct': $0.Struct$json,
  '.google.protobuf.Struct.FieldsEntry': $0.Struct_FieldsEntry$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.mediatag.comment.v1.CommentNote': CommentNote$json,
  '.mediatag.comment.v1.CommentTarget': CommentTarget$json,
  '.mediatag.comment.v1.AssetRange': AssetRange$json,
  '.mediatag.comment.v1.TimelineRange': TimelineRange$json,
  '.mediatag.comment.v1.InspectionRef': InspectionRef$json,
  '.mediatag.comment.v1.ClipRange': ClipRange$json,
  '.mediatag.comment.v1.CreateCommentResponse': CreateCommentResponse$json,
  '.mediatag.comment.v1.Comment': Comment$json,
  '.mediatag.run.v1.Run': $2.Run$json,
  '.mediatag.run.v1.RunTarget': $2.RunTarget$json,
  '.mediatag.run.v1.RunWait': $2.RunWait$json,
  '.mediatag.auth.v1.Author': $3.Author$json,
  '.mediatag.comment.v1.CommentPlacement': CommentPlacement$json,
  '.mediatag.comment.v1.UpdateCommentRequest': UpdateCommentRequest$json,
  '.google.protobuf.FieldMask': $4.FieldMask$json,
  '.mediatag.comment.v1.UpdateCommentResponse': UpdateCommentResponse$json,
  '.mediatag.comment.v1.AddCommentTargetsRequest':
      AddCommentTargetsRequest$json,
  '.mediatag.comment.v1.AddCommentTargetsResponse':
      AddCommentTargetsResponse$json,
  '.mediatag.comment.v1.RemoveCommentTargetsRequest':
      RemoveCommentTargetsRequest$json,
  '.mediatag.comment.v1.RemoveCommentTargetsResponse':
      RemoveCommentTargetsResponse$json,
  '.mediatag.comment.v1.GetCommentRequest': GetCommentRequest$json,
  '.mediatag.comment.v1.GetCommentResponse': GetCommentResponse$json,
  '.mediatag.comment.v1.ListCommentsRequest': ListCommentsRequest$json,
  '.mediatag.comment.v1.ListCommentsResponse': ListCommentsResponse$json,
  '.mediatag.comment.v1.DeleteCommentRequest': DeleteCommentRequest$json,
  '.mediatag.comment.v1.DeleteCommentResponse': DeleteCommentResponse$json,
};

/// Descriptor for `CommentService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List commentServiceDescriptor = $convert.base64Decode(
    'Cg5Db21tZW50U2VydmljZRJmCg1DcmVhdGVDb21tZW50EikubWVkaWF0YWcuY29tbWVudC52MS'
    '5DcmVhdGVDb21tZW50UmVxdWVzdBoqLm1lZGlhdGFnLmNvbW1lbnQudjEuQ3JlYXRlQ29tbWVu'
    'dFJlc3BvbnNlEmYKDVVwZGF0ZUNvbW1lbnQSKS5tZWRpYXRhZy5jb21tZW50LnYxLlVwZGF0ZU'
    'NvbW1lbnRSZXF1ZXN0GioubWVkaWF0YWcuY29tbWVudC52MS5VcGRhdGVDb21tZW50UmVzcG9u'
    'c2UScgoRQWRkQ29tbWVudFRhcmdldHMSLS5tZWRpYXRhZy5jb21tZW50LnYxLkFkZENvbW1lbn'
    'RUYXJnZXRzUmVxdWVzdBouLm1lZGlhdGFnLmNvbW1lbnQudjEuQWRkQ29tbWVudFRhcmdldHNS'
    'ZXNwb25zZRJ7ChRSZW1vdmVDb21tZW50VGFyZ2V0cxIwLm1lZGlhdGFnLmNvbW1lbnQudjEuUm'
    'Vtb3ZlQ29tbWVudFRhcmdldHNSZXF1ZXN0GjEubWVkaWF0YWcuY29tbWVudC52MS5SZW1vdmVD'
    'b21tZW50VGFyZ2V0c1Jlc3BvbnNlEl0KCkdldENvbW1lbnQSJi5tZWRpYXRhZy5jb21tZW50Ln'
    'YxLkdldENvbW1lbnRSZXF1ZXN0GicubWVkaWF0YWcuY29tbWVudC52MS5HZXRDb21tZW50UmVz'
    'cG9uc2USYwoMTGlzdENvbW1lbnRzEigubWVkaWF0YWcuY29tbWVudC52MS5MaXN0Q29tbWVudH'
    'NSZXF1ZXN0GikubWVkaWF0YWcuY29tbWVudC52MS5MaXN0Q29tbWVudHNSZXNwb25zZRJmCg1E'
    'ZWxldGVDb21tZW50EikubWVkaWF0YWcuY29tbWVudC52MS5EZWxldGVDb21tZW50UmVxdWVzdB'
    'oqLm1lZGlhdGFnLmNvbW1lbnQudjEuRGVsZXRlQ29tbWVudFJlc3BvbnNl');
