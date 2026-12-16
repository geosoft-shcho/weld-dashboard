// This is a generated file - do not edit.
//
// Generated from mediatag/asset/v1/asset.proto.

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

@$core.Deprecated('Use assetKindDescriptor instead')
const AssetKind$json = {
  '1': 'AssetKind',
  '2': [
    {'1': 'ASSET_KIND_UNSPECIFIED', '2': 0},
    {'1': 'ASSET_KIND_VIDEO', '2': 1},
    {'1': 'ASSET_KIND_AUDIO', '2': 2},
    {'1': 'ASSET_KIND_IMAGE', '2': 3},
    {'1': 'ASSET_KIND_DOCUMENT', '2': 4},
    {'1': 'ASSET_KIND_POSE', '2': 5},
    {'1': 'ASSET_KIND_SUBTITLE', '2': 6},
    {'1': 'ASSET_KIND_TIMESERIES', '2': 7},
    {'1': 'ASSET_KIND_POINTCLOUD', '2': 8},
    {'1': 'ASSET_KIND_OCR_JSON', '2': 9},
    {'1': 'ASSET_KIND_REGION', '2': 10},
  ],
};

/// Descriptor for `AssetKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List assetKindDescriptor = $convert.base64Decode(
    'CglBc3NldEtpbmQSGgoWQVNTRVRfS0lORF9VTlNQRUNJRklFRBAAEhQKEEFTU0VUX0tJTkRfVk'
    'lERU8QARIUChBBU1NFVF9LSU5EX0FVRElPEAISFAoQQVNTRVRfS0lORF9JTUFHRRADEhcKE0FT'
    'U0VUX0tJTkRfRE9DVU1FTlQQBBITCg9BU1NFVF9LSU5EX1BPU0UQBRIXChNBU1NFVF9LSU5EX1'
    'NVQlRJVExFEAYSGQoVQVNTRVRfS0lORF9USU1FU0VSSUVTEAcSGQoVQVNTRVRfS0lORF9QT0lO'
    'VENMT1VEEAgSFwoTQVNTRVRfS0lORF9PQ1JfSlNPThAJEhUKEUFTU0VUX0tJTkRfUkVHSU9OEA'
    'o=');

@$core.Deprecated('Use duplicateDecisionDescriptor instead')
const DuplicateDecision$json = {
  '1': 'DuplicateDecision',
  '2': [
    {'1': 'DUPLICATE_DECISION_UNSPECIFIED', '2': 0},
    {'1': 'DUPLICATE_DECISION_MERGED', '2': 1},
    {'1': 'DUPLICATE_DECISION_KEEP_SEPARATE', '2': 2},
  ],
};

/// Descriptor for `DuplicateDecision`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List duplicateDecisionDescriptor = $convert.base64Decode(
    'ChFEdXBsaWNhdGVEZWNpc2lvbhIiCh5EVVBMSUNBVEVfREVDSVNJT05fVU5TUEVDSUZJRUQQAB'
    'IdChlEVVBMSUNBVEVfREVDSVNJT05fTUVSR0VEEAESJAogRFVQTElDQVRFX0RFQ0lTSU9OX0tF'
    'RVBfU0VQQVJBVEUQAg==');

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

@$core.Deprecated('Use assetDescriptor instead')
const Asset$json = {
  '1': 'Asset',
  '2': [
    {'1': 'asset_id', '3': 1, '4': 1, '5': 3, '10': 'assetId'},
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.AssetKind',
      '10': 'kind'
    },
    {'1': 'file_name', '3': 3, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'sha256', '3': 4, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'mime_type', '3': 5, '4': 1, '5': 9, '10': 'mimeType'},
    {'1': 'size_bytes', '3': 6, '4': 1, '5': 3, '10': 'sizeBytes'},
    {
      '1': 'properties',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'properties'
    },
    {'1': 'equipment_id', '3': 8, '4': 1, '5': 3, '10': 'equipmentId'},
    {
      '1': 'collected_at',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'collectedAt'
    },
    {
      '1': 'recorded_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'recordedAt'
    },
    {
      '1': 'duration_ns',
      '3': 14,
      '4': 1,
      '5': 3,
      '9': 0,
      '10': 'durationNs',
      '17': true
    },
    {
      '1': 'provenance',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Provenance',
      '10': 'provenance'
    },
    {'1': 'content_url', '3': 12, '4': 1, '5': 9, '10': 'contentUrl'},
    {'1': 'source_path', '3': 13, '4': 1, '5': 9, '10': 'sourcePath'},
    {'1': 'child_count', '3': 15, '4': 1, '5': 5, '10': 'childCount'},
    {
      '1': 'display',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.DisplayField',
      '10': 'display'
    },
    {'1': 'subject', '3': 17, '4': 1, '5': 9, '10': 'subject'},
    {'1': 'situation', '3': 18, '4': 1, '5': 9, '10': 'situation'},
    {
      '1': 'postprocess',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.mediatag.run.v1.Run',
      '10': 'postprocess'
    },
    {
      '1': 'created_by',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'createdBy'
    },
    {
      '1': 'updated_by',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.mediatag.auth.v1.Author',
      '10': 'updatedBy'
    },
    {'1': 'data_type_id', '3': 22, '4': 1, '5': 3, '10': 'dataTypeId'},
    {'1': 'parent_asset_id', '3': 23, '4': 1, '5': 3, '10': 'parentAssetId'},
    {'1': 'matched', '3': 24, '4': 1, '5': 9, '10': 'matched'},
  ],
  '8': [
    {'1': '_duration_ns'},
  ],
};

/// Descriptor for `Asset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assetDescriptor = $convert.base64Decode(
    'CgVBc3NldBIZCghhc3NldF9pZBgBIAEoA1IHYXNzZXRJZBIwCgRraW5kGAIgASgOMhwubWVkaW'
    'F0YWcuYXNzZXQudjEuQXNzZXRLaW5kUgRraW5kEhsKCWZpbGVfbmFtZRgDIAEoCVIIZmlsZU5h'
    'bWUSFgoGc2hhMjU2GAQgASgJUgZzaGEyNTYSGwoJbWltZV90eXBlGAUgASgJUghtaW1lVHlwZR'
    'IdCgpzaXplX2J5dGVzGAYgASgDUglzaXplQnl0ZXMSNwoKcHJvcGVydGllcxgHIAEoCzIXLmdv'
    'b2dsZS5wcm90b2J1Zi5TdHJ1Y3RSCnByb3BlcnRpZXMSIQoMZXF1aXBtZW50X2lkGAggASgDUg'
    'tlcXVpcG1lbnRJZBI9Cgxjb2xsZWN0ZWRfYXQYCSABKAsyGi5nb29nbGUucHJvdG9idWYuVGlt'
    'ZXN0YW1wUgtjb2xsZWN0ZWRBdBI7CgtyZWNvcmRlZF9hdBgKIAEoCzIaLmdvb2dsZS5wcm90b2'
    'J1Zi5UaW1lc3RhbXBSCnJlY29yZGVkQXQSJAoLZHVyYXRpb25fbnMYDiABKANIAFIKZHVyYXRp'
    'b25Oc4gBARI9Cgpwcm92ZW5hbmNlGAsgASgLMh0ubWVkaWF0YWcuYXNzZXQudjEuUHJvdmVuYW'
    '5jZVIKcHJvdmVuYW5jZRIfCgtjb250ZW50X3VybBgMIAEoCVIKY29udGVudFVybBIfCgtzb3Vy'
    'Y2VfcGF0aBgNIAEoCVIKc291cmNlUGF0aBIfCgtjaGlsZF9jb3VudBgPIAEoBVIKY2hpbGRDb3'
    'VudBI5CgdkaXNwbGF5GBAgAygLMh8ubWVkaWF0YWcuYXNzZXQudjEuRGlzcGxheUZpZWxkUgdk'
    'aXNwbGF5EhgKB3N1YmplY3QYESABKAlSB3N1YmplY3QSHAoJc2l0dWF0aW9uGBIgASgJUglzaX'
    'R1YXRpb24SNgoLcG9zdHByb2Nlc3MYEyABKAsyFC5tZWRpYXRhZy5ydW4udjEuUnVuUgtwb3N0'
    'cHJvY2VzcxI3CgpjcmVhdGVkX2J5GBQgASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCW'
    'NyZWF0ZWRCeRI3Cgp1cGRhdGVkX2J5GBUgASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JS'
    'CXVwZGF0ZWRCeRIgCgxkYXRhX3R5cGVfaWQYFiABKANSCmRhdGFUeXBlSWQSJgoPcGFyZW50X2'
    'Fzc2V0X2lkGBcgASgDUg1wYXJlbnRBc3NldElkEhgKB21hdGNoZWQYGCABKAlSB21hdGNoZWRC'
    'DgoMX2R1cmF0aW9uX25z');

@$core.Deprecated('Use displayFieldDescriptor instead')
const DisplayField$json = {
  '1': 'DisplayField',
  '2': [
    {'1': 'label', '3': 1, '4': 1, '5': 9, '10': 'label'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
};

/// Descriptor for `DisplayField`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List displayFieldDescriptor = $convert.base64Decode(
    'CgxEaXNwbGF5RmllbGQSFAoFbGFiZWwYASABKAlSBWxhYmVsEhQKBXZhbHVlGAIgASgJUgV2YW'
    'x1ZQ==');

@$core.Deprecated('Use provenanceDescriptor instead')
const Provenance$json = {
  '1': 'Provenance',
  '2': [
    {'1': 'operation', '3': 1, '4': 1, '5': 9, '10': 'operation'},
    {'1': 'run_id', '3': 2, '4': 1, '5': 3, '10': 'runId'},
    {'1': 'tool_id', '3': 3, '4': 1, '5': 3, '10': 'toolId'},
    {'1': 'tool_version', '3': 4, '4': 1, '5': 9, '10': 'toolVersion'},
    {
      '1': 'parameters',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Struct',
      '10': 'parameters'
    },
    {'1': 'parent_asset_id', '3': 7, '4': 1, '5': 3, '10': 'parentAssetId'},
  ],
  '9': [
    {'1': 5, '2': 6},
  ],
  '10': ['input_asset_ids'],
};

/// Descriptor for `Provenance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List provenanceDescriptor = $convert.base64Decode(
    'CgpQcm92ZW5hbmNlEhwKCW9wZXJhdGlvbhgBIAEoCVIJb3BlcmF0aW9uEhUKBnJ1bl9pZBgCIA'
    'EoA1IFcnVuSWQSFwoHdG9vbF9pZBgDIAEoA1IGdG9vbElkEiEKDHRvb2xfdmVyc2lvbhgEIAEo'
    'CVILdG9vbFZlcnNpb24SNwoKcGFyYW1ldGVycxgGIAEoCzIXLmdvb2dsZS5wcm90b2J1Zi5TdH'
    'J1Y3RSCnBhcmFtZXRlcnMSJgoPcGFyZW50X2Fzc2V0X2lkGAcgASgDUg1wYXJlbnRBc3NldElk'
    'SgQIBRAGUg9pbnB1dF9hc3NldF9pZHM=');

@$core.Deprecated('Use importAssetFromSourceRequestDescriptor instead')
const ImportAssetFromSourceRequest$json = {
  '1': 'ImportAssetFromSourceRequest',
  '2': [
    {'1': 'source_url', '3': 1, '4': 1, '5': 9, '10': 'sourceUrl'},
  ],
};

/// Descriptor for `ImportAssetFromSourceRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importAssetFromSourceRequestDescriptor =
    $convert.base64Decode(
        'ChxJbXBvcnRBc3NldEZyb21Tb3VyY2VSZXF1ZXN0Eh0KCnNvdXJjZV91cmwYASABKAlSCXNvdX'
        'JjZVVybA==');

@$core.Deprecated('Use importAssetFromSourceResponseDescriptor instead')
const ImportAssetFromSourceResponse$json = {
  '1': 'ImportAssetFromSourceResponse',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
  ],
};

/// Descriptor for `ImportAssetFromSourceResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List importAssetFromSourceResponseDescriptor =
    $convert.base64Decode(
        'Ch1JbXBvcnRBc3NldEZyb21Tb3VyY2VSZXNwb25zZRIuCgVhc3NldBgBIAEoCzIYLm1lZGlhdG'
        'FnLmFzc2V0LnYxLkFzc2V0UgVhc3NldA==');

@$core.Deprecated('Use listAssetsRequestDescriptor instead')
const ListAssetsRequest$json = {
  '1': 'ListAssetsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
    {
      '1': 'kind',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.AssetKind',
      '10': 'kind'
    },
    {'1': 'parent_asset_id', '3': 4, '4': 1, '5': 3, '10': 'parentAssetId'},
    {'1': 'file_name', '3': 5, '4': 1, '5': 9, '10': 'fileName'},
    {'1': 'equipment_id', '3': 6, '4': 1, '5': 3, '10': 'equipmentId'},
    {'1': 'unattached_only', '3': 7, '4': 1, '5': 8, '10': 'unattachedOnly'},
    {'1': 'query', '3': 8, '4': 1, '5': 9, '10': 'query'},
    {
      '1': 'job',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.AssetJobFilter',
      '10': 'job'
    },
    {
      '1': 'postprocess_status',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.mediatag.run.v1.RunStatus',
      '10': 'postprocessStatus'
    },
  ],
};

/// Descriptor for `ListAssetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAssetsRequestDescriptor = $convert.base64Decode(
    'ChFMaXN0QXNzZXRzUmVxdWVzdBIbCglwYWdlX3NpemUYASABKAVSCHBhZ2VTaXplEh0KCnBhZ2'
    'VfdG9rZW4YAiABKAlSCXBhZ2VUb2tlbhIwCgRraW5kGAMgASgOMhwubWVkaWF0YWcuYXNzZXQu'
    'djEuQXNzZXRLaW5kUgRraW5kEiYKD3BhcmVudF9hc3NldF9pZBgEIAEoA1INcGFyZW50QXNzZX'
    'RJZBIbCglmaWxlX25hbWUYBSABKAlSCGZpbGVOYW1lEiEKDGVxdWlwbWVudF9pZBgGIAEoA1IL'
    'ZXF1aXBtZW50SWQSJwoPdW5hdHRhY2hlZF9vbmx5GAcgASgIUg51bmF0dGFjaGVkT25seRIUCg'
    'VxdWVyeRgIIAEoCVIFcXVlcnkSMwoDam9iGAkgASgLMiEubWVkaWF0YWcuYXNzZXQudjEuQXNz'
    'ZXRKb2JGaWx0ZXJSA2pvYhJJChJwb3N0cHJvY2Vzc19zdGF0dXMYCiABKA4yGi5tZWRpYXRhZy'
    '5ydW4udjEuUnVuU3RhdHVzUhFwb3N0cHJvY2Vzc1N0YXR1cw==');

@$core.Deprecated('Use assetJobFilterDescriptor instead')
const AssetJobFilter$json = {
  '1': 'AssetJobFilter',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 3, '10': 'projectId'},
    {'1': 'unit_no', '3': 3, '4': 1, '5': 9, '10': 'unitNo'},
    {'1': 'item_code', '3': 4, '4': 1, '5': 9, '10': 'itemCode'},
    {'1': 'project_item_id', '3': 5, '4': 1, '5': 3, '10': 'projectItemId'},
    {'1': 'joint_no', '3': 6, '4': 1, '5': 9, '10': 'jointNo'},
    {'1': 'pass_no', '3': 7, '4': 1, '5': 5, '10': 'passNo'},
    {'1': 'shared_only', '3': 8, '4': 1, '5': 8, '10': 'sharedOnly'},
    {'1': 'worker_id', '3': 9, '4': 1, '5': 3, '10': 'workerId'},
    {
      '1': 'started_from',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedFrom'
    },
    {
      '1': 'started_to',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedTo'
    },
  ],
};

/// Descriptor for `AssetJobFilter`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assetJobFilterDescriptor = $convert.base64Decode(
    'Cg5Bc3NldEpvYkZpbHRlchIVCgZqb2JfaWQYASABKANSBWpvYklkEh0KCnByb2plY3RfaWQYAi'
    'ABKANSCXByb2plY3RJZBIXCgd1bml0X25vGAMgASgJUgZ1bml0Tm8SGwoJaXRlbV9jb2RlGAQg'
    'ASgJUghpdGVtQ29kZRImCg9wcm9qZWN0X2l0ZW1faWQYBSABKANSDXByb2plY3RJdGVtSWQSGQ'
    'oIam9pbnRfbm8YBiABKAlSB2pvaW50Tm8SFwoHcGFzc19ubxgHIAEoBVIGcGFzc05vEh8KC3No'
    'YXJlZF9vbmx5GAggASgIUgpzaGFyZWRPbmx5EhsKCXdvcmtlcl9pZBgJIAEoA1IId29ya2VySW'
    'QSPQoMc3RhcnRlZF9mcm9tGAogASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFILc3Rh'
    'cnRlZEZyb20SOQoKc3RhcnRlZF90bxgLIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbX'
    'BSCXN0YXJ0ZWRUbw==');

@$core.Deprecated('Use listAssetsResponseDescriptor instead')
const ListAssetsResponse$json = {
  '1': 'ListAssetsResponse',
  '2': [
    {
      '1': 'assets',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'assets'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
    {'1': 'total_count', '3': 3, '4': 1, '5': 5, '10': 'totalCount'},
    {
      '1': 'pass_ids',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.ListAssetsResponse.PassIdsEntry',
      '10': 'passIds'
    },
  ],
  '3': [ListAssetsResponse_PassIdsEntry$json],
};

@$core.Deprecated('Use listAssetsResponseDescriptor instead')
const ListAssetsResponse_PassIdsEntry$json = {
  '1': 'PassIdsEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 3, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 3, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ListAssetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAssetsResponseDescriptor = $convert.base64Decode(
    'ChJMaXN0QXNzZXRzUmVzcG9uc2USMAoGYXNzZXRzGAEgAygLMhgubWVkaWF0YWcuYXNzZXQudj'
    'EuQXNzZXRSBmFzc2V0cxImCg9uZXh0X3BhZ2VfdG9rZW4YAiABKAlSDW5leHRQYWdlVG9rZW4S'
    'HwoLdG90YWxfY291bnQYAyABKAVSCnRvdGFsQ291bnQSTQoIcGFzc19pZHMYBCADKAsyMi5tZW'
    'RpYXRhZy5hc3NldC52MS5MaXN0QXNzZXRzUmVzcG9uc2UuUGFzc0lkc0VudHJ5UgdwYXNzSWRz'
    'GjoKDFBhc3NJZHNFbnRyeRIQCgNrZXkYASABKANSA2tleRIUCgV2YWx1ZRgCIAEoA1IFdmFsdW'
    'U6AjgB');

@$core.Deprecated('Use getAssetRequestDescriptor instead')
const GetAssetRequest$json = {
  '1': 'GetAssetRequest',
  '2': [
    {'1': 'asset_id', '3': 1, '4': 1, '5': 3, '10': 'assetId'},
  ],
};

/// Descriptor for `GetAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAssetRequestDescriptor = $convert.base64Decode(
    'Cg9HZXRBc3NldFJlcXVlc3QSGQoIYXNzZXRfaWQYASABKANSB2Fzc2V0SWQ=');

@$core.Deprecated('Use getAssetResponseDescriptor instead')
const GetAssetResponse$json = {
  '1': 'GetAssetResponse',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
  ],
};

/// Descriptor for `GetAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getAssetResponseDescriptor = $convert.base64Decode(
    'ChBHZXRBc3NldFJlc3BvbnNlEi4KBWFzc2V0GAEgASgLMhgubWVkaWF0YWcuYXNzZXQudjEuQX'
    'NzZXRSBWFzc2V0');

@$core.Deprecated('Use updateAssetRequestDescriptor instead')
const UpdateAssetRequest$json = {
  '1': 'UpdateAssetRequest',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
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

/// Descriptor for `UpdateAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAssetRequestDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVBc3NldFJlcXVlc3QSLgoFYXNzZXQYASABKAsyGC5tZWRpYXRhZy5hc3NldC52MS'
    '5Bc3NldFIFYXNzZXQSOwoLdXBkYXRlX21hc2sYAiABKAsyGi5nb29nbGUucHJvdG9idWYuRmll'
    'bGRNYXNrUgp1cGRhdGVNYXNr');

@$core.Deprecated('Use updateAssetResponseDescriptor instead')
const UpdateAssetResponse$json = {
  '1': 'UpdateAssetResponse',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
    {'1': 'replace_run_id', '3': 2, '4': 1, '5': 3, '10': 'replaceRunId'},
  ],
};

/// Descriptor for `UpdateAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateAssetResponseDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVBc3NldFJlc3BvbnNlEi4KBWFzc2V0GAEgASgLMhgubWVkaWF0YWcuYXNzZXQudj'
    'EuQXNzZXRSBWFzc2V0EiQKDnJlcGxhY2VfcnVuX2lkGAIgASgDUgxyZXBsYWNlUnVuSWQ=');

@$core.Deprecated('Use retryPostprocessRequestDescriptor instead')
const RetryPostprocessRequest$json = {
  '1': 'RetryPostprocessRequest',
  '2': [
    {'1': 'asset_id', '3': 1, '4': 1, '5': 3, '10': 'assetId'},
  ],
};

/// Descriptor for `RetryPostprocessRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List retryPostprocessRequestDescriptor =
    $convert.base64Decode(
        'ChdSZXRyeVBvc3Rwcm9jZXNzUmVxdWVzdBIZCghhc3NldF9pZBgBIAEoA1IHYXNzZXRJZA==');

@$core.Deprecated('Use retryPostprocessResponseDescriptor instead')
const RetryPostprocessResponse$json = {
  '1': 'RetryPostprocessResponse',
  '2': [
    {'1': 'run_id', '3': 1, '4': 1, '5': 3, '10': 'runId'},
  ],
};

/// Descriptor for `RetryPostprocessResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List retryPostprocessResponseDescriptor =
    $convert.base64Decode(
        'ChhSZXRyeVBvc3Rwcm9jZXNzUmVzcG9uc2USFQoGcnVuX2lkGAEgASgDUgVydW5JZA==');

@$core.Deprecated('Use deleteAssetRequestDescriptor instead')
const DeleteAssetRequest$json = {
  '1': 'DeleteAssetRequest',
  '2': [
    {'1': 'asset_id', '3': 1, '4': 1, '5': 3, '10': 'assetId'},
  ],
};

/// Descriptor for `DeleteAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAssetRequestDescriptor =
    $convert.base64Decode(
        'ChJEZWxldGVBc3NldFJlcXVlc3QSGQoIYXNzZXRfaWQYASABKANSB2Fzc2V0SWQ=');

@$core.Deprecated('Use deleteAssetResponseDescriptor instead')
const DeleteAssetResponse$json = {
  '1': 'DeleteAssetResponse',
};

/// Descriptor for `DeleteAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteAssetResponseDescriptor =
    $convert.base64Decode('ChNEZWxldGVBc3NldFJlc3BvbnNl');

@$core.Deprecated('Use listDuplicateAssetsRequestDescriptor instead')
const ListDuplicateAssetsRequest$json = {
  '1': 'ListDuplicateAssetsRequest',
  '2': [
    {'1': 'page_size', '3': 1, '4': 1, '5': 5, '10': 'pageSize'},
    {'1': 'page_token', '3': 2, '4': 1, '5': 9, '10': 'pageToken'},
    {
      '1': 'include_time_shifted',
      '3': 3,
      '4': 1,
      '5': 8,
      '10': 'includeTimeShifted'
    },
    {'1': 'include_resolved', '3': 4, '4': 1, '5': 8, '10': 'includeResolved'},
  ],
};

/// Descriptor for `ListDuplicateAssetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDuplicateAssetsRequestDescriptor = $convert.base64Decode(
    'ChpMaXN0RHVwbGljYXRlQXNzZXRzUmVxdWVzdBIbCglwYWdlX3NpemUYASABKAVSCHBhZ2VTaX'
    'plEh0KCnBhZ2VfdG9rZW4YAiABKAlSCXBhZ2VUb2tlbhIwChRpbmNsdWRlX3RpbWVfc2hpZnRl'
    'ZBgDIAEoCFISaW5jbHVkZVRpbWVTaGlmdGVkEikKEGluY2x1ZGVfcmVzb2x2ZWQYBCABKAhSD2'
    'luY2x1ZGVSZXNvbHZlZA==');

@$core.Deprecated('Use listDuplicateAssetsResponseDescriptor instead')
const ListDuplicateAssetsResponse$json = {
  '1': 'ListDuplicateAssetsResponse',
  '2': [
    {
      '1': 'groups',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.DuplicateGroup',
      '10': 'groups'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
  ],
};

/// Descriptor for `ListDuplicateAssetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDuplicateAssetsResponseDescriptor =
    $convert.base64Decode(
        'ChtMaXN0RHVwbGljYXRlQXNzZXRzUmVzcG9uc2USOQoGZ3JvdXBzGAEgAygLMiEubWVkaWF0YW'
        'cuYXNzZXQudjEuRHVwbGljYXRlR3JvdXBSBmdyb3VwcxImCg9uZXh0X3BhZ2VfdG9rZW4YAiAB'
        'KAlSDW5leHRQYWdlVG9rZW4=');

@$core.Deprecated('Use duplicateGroupDescriptor instead')
const DuplicateGroup$json = {
  '1': 'DuplicateGroup',
  '2': [
    {'1': 'sha256', '3': 1, '4': 1, '5': 9, '10': 'sha256'},
    {
      '1': 'assets',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'assets'
    },
    {'1': 'mergeable', '3': 3, '4': 1, '5': 8, '10': 'mergeable'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'resolution',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.DuplicateResolution',
      '10': 'resolution'
    },
    {'1': 'new_asset_ids', '3': 6, '4': 3, '5': 3, '10': 'newAssetIds'},
    {
      '1': 'members',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.DuplicateMember',
      '10': 'members'
    },
  ],
};

/// Descriptor for `DuplicateGroup`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List duplicateGroupDescriptor = $convert.base64Decode(
    'Cg5EdXBsaWNhdGVHcm91cBIWCgZzaGEyNTYYASABKAlSBnNoYTI1NhIwCgZhc3NldHMYAiADKA'
    'syGC5tZWRpYXRhZy5hc3NldC52MS5Bc3NldFIGYXNzZXRzEhwKCW1lcmdlYWJsZRgDIAEoCFIJ'
    'bWVyZ2VhYmxlEhYKBnJlYXNvbhgEIAEoCVIGcmVhc29uEkYKCnJlc29sdXRpb24YBSABKAsyJi'
    '5tZWRpYXRhZy5hc3NldC52MS5EdXBsaWNhdGVSZXNvbHV0aW9uUgpyZXNvbHV0aW9uEiIKDW5l'
    'd19hc3NldF9pZHMYBiADKANSC25ld0Fzc2V0SWRzEjwKB21lbWJlcnMYByADKAsyIi5tZWRpYX'
    'RhZy5hc3NldC52MS5EdXBsaWNhdGVNZW1iZXJSB21lbWJlcnM=');

@$core.Deprecated('Use duplicateMemberDescriptor instead')
const DuplicateMember$json = {
  '1': 'DuplicateMember',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
    {
      '1': 'refs',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.MergeCounts',
      '10': 'refs'
    },
    {'1': 'job_ids', '3': 3, '4': 3, '5': 3, '10': 'jobIds'},
  ],
};

/// Descriptor for `DuplicateMember`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List duplicateMemberDescriptor = $convert.base64Decode(
    'Cg9EdXBsaWNhdGVNZW1iZXISLgoFYXNzZXQYASABKAsyGC5tZWRpYXRhZy5hc3NldC52MS5Bc3'
    'NldFIFYXNzZXQSMgoEcmVmcxgCIAEoCzIeLm1lZGlhdGFnLmFzc2V0LnYxLk1lcmdlQ291bnRz'
    'UgRyZWZzEhcKB2pvYl9pZHMYAyADKANSBmpvYklkcw==');

@$core.Deprecated('Use mergeCountsDescriptor instead')
const MergeCounts$json = {
  '1': 'MergeCounts',
  '2': [
    {'1': 'attachments', '3': 1, '4': 1, '5': 5, '10': 'attachments'},
    {'1': 'clips', '3': 2, '4': 1, '5': 5, '10': 'clips'},
    {'1': 'children', '3': 3, '4': 1, '5': 5, '10': 'children'},
    {'1': 'report_refs', '3': 4, '4': 1, '5': 5, '10': 'reportRefs'},
    {'1': 'tool_runs', '3': 5, '4': 1, '5': 5, '10': 'toolRuns'},
    {'1': 'comments', '3': 6, '4': 1, '5': 5, '10': 'comments'},
  ],
};

/// Descriptor for `MergeCounts`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mergeCountsDescriptor = $convert.base64Decode(
    'CgtNZXJnZUNvdW50cxIgCgthdHRhY2htZW50cxgBIAEoBVILYXR0YWNobWVudHMSFAoFY2xpcH'
    'MYAiABKAVSBWNsaXBzEhoKCGNoaWxkcmVuGAMgASgFUghjaGlsZHJlbhIfCgtyZXBvcnRfcmVm'
    'cxgEIAEoBVIKcmVwb3J0UmVmcxIbCgl0b29sX3J1bnMYBSABKAVSCHRvb2xSdW5zEhoKCGNvbW'
    '1lbnRzGAYgASgFUghjb21tZW50cw==');

@$core.Deprecated('Use duplicateResolutionDescriptor instead')
const DuplicateResolution$json = {
  '1': 'DuplicateResolution',
  '2': [
    {
      '1': 'decision',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.DuplicateDecision',
      '10': 'decision'
    },
    {'1': 'keep_asset_id', '3': 2, '4': 1, '5': 3, '10': 'keepAssetId'},
    {
      '1': 'decided_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'decidedAt'
    },
  ],
};

/// Descriptor for `DuplicateResolution`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List duplicateResolutionDescriptor = $convert.base64Decode(
    'ChNEdXBsaWNhdGVSZXNvbHV0aW9uEkAKCGRlY2lzaW9uGAEgASgOMiQubWVkaWF0YWcuYXNzZX'
    'QudjEuRHVwbGljYXRlRGVjaXNpb25SCGRlY2lzaW9uEiIKDWtlZXBfYXNzZXRfaWQYAiABKANS'
    'C2tlZXBBc3NldElkEjkKCmRlY2lkZWRfYXQYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZX'
    'N0YW1wUglkZWNpZGVkQXQ=');

@$core.Deprecated('Use resolveDuplicateGroupRequestDescriptor instead')
const ResolveDuplicateGroupRequest$json = {
  '1': 'ResolveDuplicateGroupRequest',
  '2': [
    {'1': 'sha256', '3': 1, '4': 1, '5': 9, '10': 'sha256'},
    {'1': 'member_asset_ids', '3': 2, '4': 3, '5': 3, '10': 'memberAssetIds'},
    {'1': 'keep_asset_id', '3': 3, '4': 1, '5': 3, '10': 'keepAssetId'},
  ],
};

/// Descriptor for `ResolveDuplicateGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveDuplicateGroupRequestDescriptor =
    $convert.base64Decode(
        'ChxSZXNvbHZlRHVwbGljYXRlR3JvdXBSZXF1ZXN0EhYKBnNoYTI1NhgBIAEoCVIGc2hhMjU2Ei'
        'gKEG1lbWJlcl9hc3NldF9pZHMYAiADKANSDm1lbWJlckFzc2V0SWRzEiIKDWtlZXBfYXNzZXRf'
        'aWQYAyABKANSC2tlZXBBc3NldElk');

@$core.Deprecated('Use resolveDuplicateGroupResponseDescriptor instead')
const ResolveDuplicateGroupResponse$json = {
  '1': 'ResolveDuplicateGroupResponse',
};

/// Descriptor for `ResolveDuplicateGroupResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resolveDuplicateGroupResponseDescriptor =
    $convert.base64Decode('Ch1SZXNvbHZlRHVwbGljYXRlR3JvdXBSZXNwb25zZQ==');

@$core.Deprecated('Use mergeAssetsRequestDescriptor instead')
const MergeAssetsRequest$json = {
  '1': 'MergeAssetsRequest',
  '2': [
    {'1': 'keep_asset_id', '3': 1, '4': 1, '5': 3, '10': 'keepAssetId'},
    {'1': 'merge_asset_ids', '3': 2, '4': 3, '5': 3, '10': 'mergeAssetIds'},
    {'1': 'dry_run', '3': 3, '4': 1, '5': 8, '10': 'dryRun'},
  ],
};

/// Descriptor for `MergeAssetsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mergeAssetsRequestDescriptor = $convert.base64Decode(
    'ChJNZXJnZUFzc2V0c1JlcXVlc3QSIgoNa2VlcF9hc3NldF9pZBgBIAEoA1ILa2VlcEFzc2V0SW'
    'QSJgoPbWVyZ2VfYXNzZXRfaWRzGAIgAygDUg1tZXJnZUFzc2V0SWRzEhcKB2RyeV9ydW4YAyAB'
    'KAhSBmRyeVJ1bg==');

@$core.Deprecated('Use mergeAssetsResponseDescriptor instead')
const MergeAssetsResponse$json = {
  '1': 'MergeAssetsResponse',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
    {
      '1': 'moved',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.MergeCounts',
      '10': 'moved'
    },
    {'1': 'deleted_asset_ids', '3': 3, '4': 3, '5': 3, '10': 'deletedAssetIds'},
    {'1': 'warnings', '3': 4, '4': 3, '5': 9, '10': 'warnings'},
  ],
};

/// Descriptor for `MergeAssetsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List mergeAssetsResponseDescriptor = $convert.base64Decode(
    'ChNNZXJnZUFzc2V0c1Jlc3BvbnNlEi4KBWFzc2V0GAEgASgLMhgubWVkaWF0YWcuYXNzZXQudj'
    'EuQXNzZXRSBWFzc2V0EjQKBW1vdmVkGAIgASgLMh4ubWVkaWF0YWcuYXNzZXQudjEuTWVyZ2VD'
    'b3VudHNSBW1vdmVkEioKEWRlbGV0ZWRfYXNzZXRfaWRzGAMgAygDUg9kZWxldGVkQXNzZXRJZH'
    'MSGgoId2FybmluZ3MYBCADKAlSCHdhcm5pbmdz');

@$core.Deprecated('Use jobAssetDescriptor instead')
const JobAsset$json = {
  '1': 'JobAsset',
  '2': [
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Asset',
      '10': 'asset'
    },
    {'1': 'pass_id', '3': 2, '4': 1, '5': 3, '10': 'passId'},
  ],
};

/// Descriptor for `JobAsset`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List jobAssetDescriptor = $convert.base64Decode(
    'CghKb2JBc3NldBIuCgVhc3NldBgBIAEoCzIYLm1lZGlhdGFnLmFzc2V0LnYxLkFzc2V0UgVhc3'
    'NldBIXCgdwYXNzX2lkGAIgASgDUgZwYXNzSWQ=');

@$core.Deprecated('Use attachAssetRequestDescriptor instead')
const AttachAssetRequest$json = {
  '1': 'AttachAssetRequest',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'asset_id', '3': 2, '4': 1, '5': 3, '10': 'assetId'},
    {'1': 'pass_id', '3': 3, '4': 1, '5': 3, '10': 'passId'},
  ],
};

/// Descriptor for `AttachAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachAssetRequestDescriptor = $convert.base64Decode(
    'ChJBdHRhY2hBc3NldFJlcXVlc3QSFQoGam9iX2lkGAEgASgDUgVqb2JJZBIZCghhc3NldF9pZB'
    'gCIAEoA1IHYXNzZXRJZBIXCgdwYXNzX2lkGAMgASgDUgZwYXNzSWQ=');

@$core.Deprecated('Use attachAssetResponseDescriptor instead')
const AttachAssetResponse$json = {
  '1': 'AttachAssetResponse',
  '2': [
    {
      '1': 'attachment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.JobAsset',
      '10': 'attachment'
    },
  ],
};

/// Descriptor for `AttachAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List attachAssetResponseDescriptor = $convert.base64Decode(
    'ChNBdHRhY2hBc3NldFJlc3BvbnNlEjsKCmF0dGFjaG1lbnQYASABKAsyGy5tZWRpYXRhZy5hc3'
    'NldC52MS5Kb2JBc3NldFIKYXR0YWNobWVudA==');

@$core.Deprecated('Use detachAssetRequestDescriptor instead')
const DetachAssetRequest$json = {
  '1': 'DetachAssetRequest',
  '2': [
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'asset_id', '3': 2, '4': 1, '5': 3, '10': 'assetId'},
  ],
};

/// Descriptor for `DetachAssetRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detachAssetRequestDescriptor = $convert.base64Decode(
    'ChJEZXRhY2hBc3NldFJlcXVlc3QSFQoGam9iX2lkGAEgASgDUgVqb2JJZBIZCghhc3NldF9pZB'
    'gCIAEoA1IHYXNzZXRJZA==');

@$core.Deprecated('Use detachAssetResponseDescriptor instead')
const DetachAssetResponse$json = {
  '1': 'DetachAssetResponse',
};

/// Descriptor for `DetachAssetResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List detachAssetResponseDescriptor =
    $convert.base64Decode('ChNEZXRhY2hBc3NldFJlc3BvbnNl');

@$core.Deprecated('Use listUploadFormatsRequestDescriptor instead')
const ListUploadFormatsRequest$json = {
  '1': 'ListUploadFormatsRequest',
};

/// Descriptor for `ListUploadFormatsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUploadFormatsRequestDescriptor =
    $convert.base64Decode('ChhMaXN0VXBsb2FkRm9ybWF0c1JlcXVlc3Q=');

@$core.Deprecated('Use listUploadFormatsResponseDescriptor instead')
const ListUploadFormatsResponse$json = {
  '1': 'ListUploadFormatsResponse',
  '2': [
    {
      '1': 'formats',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.UploadFormat',
      '10': 'formats'
    },
    {'1': 'max_bytes', '3': 2, '4': 1, '5': 3, '10': 'maxBytes'},
  ],
};

/// Descriptor for `ListUploadFormatsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listUploadFormatsResponseDescriptor = $convert.base64Decode(
    'ChlMaXN0VXBsb2FkRm9ybWF0c1Jlc3BvbnNlEjkKB2Zvcm1hdHMYASADKAsyHy5tZWRpYXRhZy'
    '5hc3NldC52MS5VcGxvYWRGb3JtYXRSB2Zvcm1hdHMSGwoJbWF4X2J5dGVzGAIgASgDUghtYXhC'
    'eXRlcw==');

@$core.Deprecated('Use uploadFormatDescriptor instead')
const UploadFormat$json = {
  '1': 'UploadFormat',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'label', '3': 2, '4': 1, '5': 9, '10': 'label'},
    {'1': 'extensions', '3': 3, '4': 3, '5': 9, '10': 'extensions'},
    {'1': 'rule', '3': 4, '4': 1, '5': 9, '10': 'rule'},
    {
      '1': 'kind',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.AssetKind',
      '10': 'kind'
    },
    {
      '1': 'time_origin_required',
      '3': 6,
      '4': 1,
      '5': 8,
      '10': 'timeOriginRequired'
    },
    {'1': 'steps', '3': 7, '4': 3, '5': 9, '10': 'steps'},
  ],
  '9': [
    {'1': 8, '2': 9},
  ],
};

/// Descriptor for `UploadFormat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List uploadFormatDescriptor = $convert.base64Decode(
    'CgxVcGxvYWRGb3JtYXQSEgoEbmFtZRgBIAEoCVIEbmFtZRIUCgVsYWJlbBgCIAEoCVIFbGFiZW'
    'wSHgoKZXh0ZW5zaW9ucxgDIAMoCVIKZXh0ZW5zaW9ucxISCgRydWxlGAQgASgJUgRydWxlEjAK'
    'BGtpbmQYBSABKA4yHC5tZWRpYXRhZy5hc3NldC52MS5Bc3NldEtpbmRSBGtpbmQSMAoUdGltZV'
    '9vcmlnaW5fcmVxdWlyZWQYBiABKAhSEnRpbWVPcmlnaW5SZXF1aXJlZBIUCgVzdGVwcxgHIAMo'
    'CVIFc3RlcHNKBAgIEAk=');

@$core.Deprecated('Use commentDescriptor instead')
const Comment$json = {
  '1': 'Comment',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {'1': 'job_id', '3': 2, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'pass_id', '3': 3, '4': 1, '5': 3, '10': 'passId'},
    {'1': 'body', '3': 4, '4': 1, '5': 9, '10': 'body'},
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
      '6': '.mediatag.asset.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.CommentTarget',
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
      '6': '.mediatag.asset.v1.CommentPlacement',
      '10': 'placements'
    },
    {
      '1': 'origin',
      '3': 22,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.CommentOrigin',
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
};

/// Descriptor for `Comment`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentDescriptor = $convert.base64Decode(
    'CgdDb21tZW50Eh0KCmNvbW1lbnRfaWQYASABKANSCWNvbW1lbnRJZBIVCgZqb2JfaWQYAiABKA'
    'NSBWpvYklkEhcKB3Bhc3NfaWQYAyABKANSBnBhc3NJZBISCgRib2R5GAQgASgJUgRib2R5EiQK'
    'DmF1ZGlvX2Fzc2V0X2lkGAUgASgDUgxhdWRpb0Fzc2V0SWQSJAoOdmlkZW9fYXNzZXRfaWQYBi'
    'ABKANSDHZpZGVvQXNzZXRJZBI0Cgdjb250ZXh0GAcgASgLMhouZ29vZ2xlLnByb3RvYnVmLkxp'
    'c3RWYWx1ZVIHY29udGV4dBI5CgpzdGFydGVkX2F0GAggASgLMhouZ29vZ2xlLnByb3RvYnVmLl'
    'RpbWVzdGFtcFIJc3RhcnRlZEF0EjkKCmNyZWF0ZWRfYXQYCSABKAsyGi5nb29nbGUucHJvdG9i'
    'dWYuVGltZXN0YW1wUgljcmVhdGVkQXQSOQoKdXBkYXRlZF9hdBgKIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5UaW1lc3RhbXBSCXVwZGF0ZWRBdBImCgNzdHQYCyABKAsyFC5tZWRpYXRhZy5ydW4u'
    'djEuUnVuUgNzdHQSKgoRc3VidGl0bGVfYXNzZXRfaWQYDCABKANSD3N1YnRpdGxlQXNzZXRJZB'
    'I3CgpjcmVhdGVkX2J5GA0gASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCWNyZWF0ZWRC'
    'eRI3Cgp1cGRhdGVkX2J5GA4gASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSCXVwZGF0ZW'
    'RCeRI0CgVub3RlcxgPIAMoCzIeLm1lZGlhdGFnLmFzc2V0LnYxLkNvbW1lbnROb3RlUgVub3Rl'
    'cxI6Cgd0YXJnZXRzGBAgAygLMiAubWVkaWF0YWcuYXNzZXQudjEuQ29tbWVudFRhcmdldFIHdG'
    'FyZ2V0cxIqChFwYXJlbnRfY29tbWVudF9pZBgRIAEoA1IPcGFyZW50Q29tbWVudElkEh8KC3Jl'
    'cGx5X2NvdW50GBIgASgFUgpyZXBseUNvdW50EjkKCmRlbGV0ZWRfYXQYEyABKAsyGi5nb29nbG'
    'UucHJvdG9idWYuVGltZXN0YW1wUglkZWxldGVkQXQSQwoKcGxhY2VtZW50cxgUIAMoCzIjLm1l'
    'ZGlhdGFnLmFzc2V0LnYxLkNvbW1lbnRQbGFjZW1lbnRSCnBsYWNlbWVudHMSOAoGb3JpZ2luGB'
    'YgASgOMiAubWVkaWF0YWcuYXNzZXQudjEuQ29tbWVudE9yaWdpblIGb3JpZ2luEhUKBnJ1bl9p'
    'ZBgXIAEoA1IFcnVuSWQSHwoLZXh0ZXJuYWxfaWQYGCABKAlSCmV4dGVybmFsSWQSMAoGYXV0aG'
    '9yGBkgASgLMhgubWVkaWF0YWcuYXV0aC52MS5BdXRob3JSBmF1dGhvchIjCgpjb25maWRlbmNl'
    'GBogASgBSABSCmNvbmZpZGVuY2WIAQESJAoObGFiZWxfdmFsdWVfaWQYFSABKANSDGxhYmVsVm'
    'FsdWVJZBIdCgpsYWJlbF9wYXRoGBsgAygJUglsYWJlbFBhdGhCDQoLX2NvbmZpZGVuY2U=');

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
    {'1': 'job_id', '3': 10, '4': 1, '5': 3, '10': 'jobId'},
    {
      '1': 'asset',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.AssetRange',
      '9': 0,
      '10': 'asset'
    },
    {
      '1': 'timeline',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.TimelineRange',
      '9': 0,
      '10': 'timeline'
    },
    {'1': 'clip_id', '3': 3, '4': 1, '5': 3, '9': 0, '10': 'clipId'},
    {
      '1': 'inspection',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.InspectionRef',
      '9': 0,
      '10': 'inspection'
    },
    {
      '1': 'clip_range',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.ClipRange',
      '9': 0,
      '10': 'clipRange'
    },
    {'1': 'job', '3': 6, '4': 1, '5': 8, '9': 0, '10': 'job'},
    {'1': 'pass_id', '3': 7, '4': 1, '5': 3, '9': 0, '10': 'passId'},
  ],
  '8': [
    {'1': 'target'},
  ],
};

/// Descriptor for `CommentTarget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commentTargetDescriptor = $convert.base64Decode(
    'Cg1Db21tZW50VGFyZ2V0EhUKBmpvYl9pZBgKIAEoA1IFam9iSWQSNQoFYXNzZXQYASABKAsyHS'
    '5tZWRpYXRhZy5hc3NldC52MS5Bc3NldFJhbmdlSABSBWFzc2V0Ej4KCHRpbWVsaW5lGAIgASgL'
    'MiAubWVkaWF0YWcuYXNzZXQudjEuVGltZWxpbmVSYW5nZUgAUgh0aW1lbGluZRIZCgdjbGlwX2'
    'lkGAMgASgDSABSBmNsaXBJZBJCCgppbnNwZWN0aW9uGAQgASgLMiAubWVkaWF0YWcuYXNzZXQu'
    'djEuSW5zcGVjdGlvblJlZkgAUgppbnNwZWN0aW9uEj0KCmNsaXBfcmFuZ2UYBSABKAsyHC5tZW'
    'RpYXRhZy5hc3NldC52MS5DbGlwUmFuZ2VIAFIJY2xpcFJhbmdlEhIKA2pvYhgGIAEoCEgAUgNq'
    'b2ISGQoHcGFzc19pZBgHIAEoA0gAUgZwYXNzSWRCCAoGdGFyZ2V0');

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
    {'1': 'job_id', '3': 1, '4': 1, '5': 3, '10': 'jobId'},
    {'1': 'pass_id', '3': 2, '4': 1, '5': 3, '10': 'passId'},
    {'1': 'body', '3': 3, '4': 1, '5': 9, '10': 'body'},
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
      '6': '.mediatag.asset.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.CommentTarget',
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
};

/// Descriptor for `CreateCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentRequestDescriptor = $convert.base64Decode(
    'ChRDcmVhdGVDb21tZW50UmVxdWVzdBIVCgZqb2JfaWQYASABKANSBWpvYklkEhcKB3Bhc3NfaW'
    'QYAiABKANSBnBhc3NJZBISCgRib2R5GAMgASgJUgRib2R5EiQKDmF1ZGlvX2Fzc2V0X2lkGAQg'
    'ASgDUgxhdWRpb0Fzc2V0SWQSJAoOdmlkZW9fYXNzZXRfaWQYBSABKANSDHZpZGVvQXNzZXRJZB'
    'I0Cgdjb250ZXh0GAYgASgLMhouZ29vZ2xlLnByb3RvYnVmLkxpc3RWYWx1ZVIHY29udGV4dBI5'
    'CgpzdGFydGVkX2F0GAcgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJc3RhcnRlZE'
    'F0EjQKBW5vdGVzGAggAygLMh4ubWVkaWF0YWcuYXNzZXQudjEuQ29tbWVudE5vdGVSBW5vdGVz'
    'EjoKB3RhcmdldHMYCSADKAsyIC5tZWRpYXRhZy5hc3NldC52MS5Db21tZW50VGFyZ2V0Ugd0YX'
    'JnZXRzEioKEXBhcmVudF9jb21tZW50X2lkGAogASgDUg9wYXJlbnRDb21tZW50SWQSJAoObGFi'
    'ZWxfdmFsdWVfaWQYCyABKANSDGxhYmVsVmFsdWVJZBIqChFhdXRob3JfYWNjb3VudF9pZBgMIA'
    'EoA1IPYXV0aG9yQWNjb3VudElk');

@$core.Deprecated('Use createCommentResponseDescriptor instead')
const CreateCommentResponse$json = {
  '1': 'CreateCommentResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `CreateCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createCommentResponseDescriptor = $convert.base64Decode(
    'ChVDcmVhdGVDb21tZW50UmVzcG9uc2USNAoHY29tbWVudBgBIAEoCzIaLm1lZGlhdGFnLmFzc2'
    'V0LnYxLkNvbW1lbnRSB2NvbW1lbnQ=');

@$core.Deprecated('Use updateCommentRequestDescriptor instead')
const UpdateCommentRequest$json = {
  '1': 'UpdateCommentRequest',
  '2': [
    {'1': 'comment_id', '3': 1, '4': 1, '5': 3, '10': 'commentId'},
    {'1': 'body', '3': 2, '4': 1, '5': 9, '10': 'body'},
    {
      '1': 'notes',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.CommentNote',
      '10': 'notes'
    },
    {
      '1': 'targets',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.CommentTarget',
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
};

/// Descriptor for `UpdateCommentRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCommentRequestDescriptor = $convert.base64Decode(
    'ChRVcGRhdGVDb21tZW50UmVxdWVzdBIdCgpjb21tZW50X2lkGAEgASgDUgljb21tZW50SWQSEg'
    'oEYm9keRgCIAEoCVIEYm9keRI0CgVub3RlcxgDIAMoCzIeLm1lZGlhdGFnLmFzc2V0LnYxLkNv'
    'bW1lbnROb3RlUgVub3RlcxI6Cgd0YXJnZXRzGAQgAygLMiAubWVkaWF0YWcuYXNzZXQudjEuQ2'
    '9tbWVudFRhcmdldFIHdGFyZ2V0cxIkCg5sYWJlbF92YWx1ZV9pZBgFIAEoA1IMbGFiZWxWYWx1'
    'ZUlkEjQKB2NvbnRleHQYBiABKAsyGi5nb29nbGUucHJvdG9idWYuTGlzdFZhbHVlUgdjb250ZX'
    'h0EjsKC3VwZGF0ZV9tYXNrGAcgASgLMhouZ29vZ2xlLnByb3RvYnVmLkZpZWxkTWFza1IKdXBk'
    'YXRlTWFzaxIqChFhdXRob3JfYWNjb3VudF9pZBgIIAEoA1IPYXV0aG9yQWNjb3VudElk');

@$core.Deprecated('Use updateCommentResponseDescriptor instead')
const UpdateCommentResponse$json = {
  '1': 'UpdateCommentResponse',
  '2': [
    {
      '1': 'comment',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.mediatag.asset.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `UpdateCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateCommentResponseDescriptor = $convert.base64Decode(
    'ChVVcGRhdGVDb21tZW50UmVzcG9uc2USNAoHY29tbWVudBgBIAEoCzIaLm1lZGlhdGFnLmFzc2'
    'V0LnYxLkNvbW1lbnRSB2NvbW1lbnQ=');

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
      '6': '.mediatag.asset.v1.Comment',
      '10': 'comment'
    },
  ],
};

/// Descriptor for `GetCommentResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getCommentResponseDescriptor = $convert.base64Decode(
    'ChJHZXRDb21tZW50UmVzcG9uc2USNAoHY29tbWVudBgBIAEoCzIaLm1lZGlhdGFnLmFzc2V0Ln'
    'YxLkNvbW1lbnRSB2NvbW1lbnQ=');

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
      '6': '.mediatag.asset.v1.InspectionRef',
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
    {'1': 'relations_only', '3': 14, '4': 1, '5': 8, '10': 'relationsOnly'},
    {'1': 'label_value_ids', '3': 15, '4': 3, '5': 3, '10': 'labelValueIds'},
    {
      '1': 'origin',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.mediatag.asset.v1.CommentOrigin',
      '10': 'origin'
    },
    {'1': 'body_query', '3': 17, '4': 1, '5': 9, '10': 'bodyQuery'},
    {'1': 'author_query', '3': 18, '4': 1, '5': 9, '10': 'authorQuery'},
  ],
  '8': [
    {'1': '_asset_start_ns'},
    {'1': '_asset_end_ns'},
  ],
};

/// Descriptor for `ListCommentsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsRequestDescriptor = $convert.base64Decode(
    'ChNMaXN0Q29tbWVudHNSZXF1ZXN0EhUKBmpvYl9pZBgBIAEoA1IFam9iSWQSFwoHcGFzc19pZB'
    'gCIAEoA1IGcGFzc0lkEhkKCGFzc2V0X2lkGAMgASgDUgdhc3NldElkEhsKCXBhZ2Vfc2l6ZRgE'
    'IAEoBVIIcGFnZVNpemUSHQoKcGFnZV90b2tlbhgFIAEoCVIJcGFnZVRva2VuEh0KCmNvbW1lbn'
    'RfaWQYBiABKANSCWNvbW1lbnRJZBIXCgdjbGlwX2lkGAcgASgDUgZjbGlwSWQSQAoKaW5zcGVj'
    'dGlvbhgIIAEoCzIgLm1lZGlhdGFnLmFzc2V0LnYxLkluc3BlY3Rpb25SZWZSCmluc3BlY3Rpb2'
    '4SKQoOYXNzZXRfc3RhcnRfbnMYCSABKANIAFIMYXNzZXRTdGFydE5ziAEBEiUKDGFzc2V0X2Vu'
    'ZF9ucxgKIAEoA0gBUgphc3NldEVuZE5ziAEBEh8KC29uX3RpbWVsaW5lGAsgASgIUgpvblRpbW'
    'VsaW5lEi0KEmluY2x1ZGVfcGxhY2VtZW50cxgMIAEoCFIRaW5jbHVkZVBsYWNlbWVudHMSJwoP'
    'aW5jbHVkZV9wZW5kaW5nGA0gASgIUg5pbmNsdWRlUGVuZGluZxIlCg5yZWxhdGlvbnNfb25seR'
    'gOIAEoCFINcmVsYXRpb25zT25seRImCg9sYWJlbF92YWx1ZV9pZHMYDyADKANSDWxhYmVsVmFs'
    'dWVJZHMSOAoGb3JpZ2luGBAgASgOMiAubWVkaWF0YWcuYXNzZXQudjEuQ29tbWVudE9yaWdpbl'
    'IGb3JpZ2luEh0KCmJvZHlfcXVlcnkYESABKAlSCWJvZHlRdWVyeRIhCgxhdXRob3JfcXVlcnkY'
    'EiABKAlSC2F1dGhvclF1ZXJ5QhEKD19hc3NldF9zdGFydF9uc0IPCg1fYXNzZXRfZW5kX25z');

@$core.Deprecated('Use listCommentsResponseDescriptor instead')
const ListCommentsResponse$json = {
  '1': 'ListCommentsResponse',
  '2': [
    {
      '1': 'comments',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.mediatag.asset.v1.Comment',
      '10': 'comments'
    },
    {'1': 'next_page_token', '3': 2, '4': 1, '5': 9, '10': 'nextPageToken'},
    {'1': 'total_count', '3': 3, '4': 1, '5': 5, '10': 'totalCount'},
  ],
};

/// Descriptor for `ListCommentsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommentsResponseDescriptor = $convert.base64Decode(
    'ChRMaXN0Q29tbWVudHNSZXNwb25zZRI2Cghjb21tZW50cxgBIAMoCzIaLm1lZGlhdGFnLmFzc2'
    'V0LnYxLkNvbW1lbnRSCGNvbW1lbnRzEiYKD25leHRfcGFnZV90b2tlbhgCIAEoCVINbmV4dFBh'
    'Z2VUb2tlbhIfCgt0b3RhbF9jb3VudBgDIAEoBVIKdG90YWxDb3VudA==');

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

const $core.Map<$core.String, $core.dynamic> AssetServiceBase$json = {
  '1': 'AssetService',
  '2': [
    {
      '1': 'ImportAssetFromSource',
      '2': '.mediatag.asset.v1.ImportAssetFromSourceRequest',
      '3': '.mediatag.asset.v1.ImportAssetFromSourceResponse'
    },
    {
      '1': 'ListAssets',
      '2': '.mediatag.asset.v1.ListAssetsRequest',
      '3': '.mediatag.asset.v1.ListAssetsResponse'
    },
    {
      '1': 'GetAsset',
      '2': '.mediatag.asset.v1.GetAssetRequest',
      '3': '.mediatag.asset.v1.GetAssetResponse'
    },
    {
      '1': 'UpdateAsset',
      '2': '.mediatag.asset.v1.UpdateAssetRequest',
      '3': '.mediatag.asset.v1.UpdateAssetResponse'
    },
    {
      '1': 'RetryPostprocess',
      '2': '.mediatag.asset.v1.RetryPostprocessRequest',
      '3': '.mediatag.asset.v1.RetryPostprocessResponse'
    },
    {
      '1': 'DeleteAsset',
      '2': '.mediatag.asset.v1.DeleteAssetRequest',
      '3': '.mediatag.asset.v1.DeleteAssetResponse'
    },
    {
      '1': 'ListDuplicateAssets',
      '2': '.mediatag.asset.v1.ListDuplicateAssetsRequest',
      '3': '.mediatag.asset.v1.ListDuplicateAssetsResponse'
    },
    {
      '1': 'ResolveDuplicateGroup',
      '2': '.mediatag.asset.v1.ResolveDuplicateGroupRequest',
      '3': '.mediatag.asset.v1.ResolveDuplicateGroupResponse'
    },
    {
      '1': 'MergeAssets',
      '2': '.mediatag.asset.v1.MergeAssetsRequest',
      '3': '.mediatag.asset.v1.MergeAssetsResponse'
    },
    {
      '1': 'ListUploadFormats',
      '2': '.mediatag.asset.v1.ListUploadFormatsRequest',
      '3': '.mediatag.asset.v1.ListUploadFormatsResponse'
    },
    {
      '1': 'AttachAsset',
      '2': '.mediatag.asset.v1.AttachAssetRequest',
      '3': '.mediatag.asset.v1.AttachAssetResponse'
    },
    {
      '1': 'DetachAsset',
      '2': '.mediatag.asset.v1.DetachAssetRequest',
      '3': '.mediatag.asset.v1.DetachAssetResponse'
    },
    {
      '1': 'CreateComment',
      '2': '.mediatag.asset.v1.CreateCommentRequest',
      '3': '.mediatag.asset.v1.CreateCommentResponse'
    },
    {
      '1': 'UpdateComment',
      '2': '.mediatag.asset.v1.UpdateCommentRequest',
      '3': '.mediatag.asset.v1.UpdateCommentResponse'
    },
    {
      '1': 'GetComment',
      '2': '.mediatag.asset.v1.GetCommentRequest',
      '3': '.mediatag.asset.v1.GetCommentResponse'
    },
    {
      '1': 'ListComments',
      '2': '.mediatag.asset.v1.ListCommentsRequest',
      '3': '.mediatag.asset.v1.ListCommentsResponse'
    },
    {
      '1': 'DeleteComment',
      '2': '.mediatag.asset.v1.DeleteCommentRequest',
      '3': '.mediatag.asset.v1.DeleteCommentResponse'
    },
  ],
};

@$core.Deprecated('Use assetServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    AssetServiceBase$messageJson = {
  '.mediatag.asset.v1.ImportAssetFromSourceRequest':
      ImportAssetFromSourceRequest$json,
  '.mediatag.asset.v1.ImportAssetFromSourceResponse':
      ImportAssetFromSourceResponse$json,
  '.mediatag.asset.v1.Asset': Asset$json,
  '.google.protobuf.Struct': $0.Struct$json,
  '.google.protobuf.Struct.FieldsEntry': $0.Struct_FieldsEntry$json,
  '.google.protobuf.Value': $0.Value$json,
  '.google.protobuf.ListValue': $0.ListValue$json,
  '.google.protobuf.Timestamp': $1.Timestamp$json,
  '.mediatag.asset.v1.Provenance': Provenance$json,
  '.mediatag.asset.v1.DisplayField': DisplayField$json,
  '.mediatag.run.v1.Run': $2.Run$json,
  '.mediatag.run.v1.RunTarget': $2.RunTarget$json,
  '.mediatag.run.v1.RunWait': $2.RunWait$json,
  '.mediatag.auth.v1.Author': $3.Author$json,
  '.mediatag.asset.v1.ListAssetsRequest': ListAssetsRequest$json,
  '.mediatag.asset.v1.AssetJobFilter': AssetJobFilter$json,
  '.mediatag.asset.v1.ListAssetsResponse': ListAssetsResponse$json,
  '.mediatag.asset.v1.ListAssetsResponse.PassIdsEntry':
      ListAssetsResponse_PassIdsEntry$json,
  '.mediatag.asset.v1.GetAssetRequest': GetAssetRequest$json,
  '.mediatag.asset.v1.GetAssetResponse': GetAssetResponse$json,
  '.mediatag.asset.v1.UpdateAssetRequest': UpdateAssetRequest$json,
  '.google.protobuf.FieldMask': $4.FieldMask$json,
  '.mediatag.asset.v1.UpdateAssetResponse': UpdateAssetResponse$json,
  '.mediatag.asset.v1.RetryPostprocessRequest': RetryPostprocessRequest$json,
  '.mediatag.asset.v1.RetryPostprocessResponse': RetryPostprocessResponse$json,
  '.mediatag.asset.v1.DeleteAssetRequest': DeleteAssetRequest$json,
  '.mediatag.asset.v1.DeleteAssetResponse': DeleteAssetResponse$json,
  '.mediatag.asset.v1.ListDuplicateAssetsRequest':
      ListDuplicateAssetsRequest$json,
  '.mediatag.asset.v1.ListDuplicateAssetsResponse':
      ListDuplicateAssetsResponse$json,
  '.mediatag.asset.v1.DuplicateGroup': DuplicateGroup$json,
  '.mediatag.asset.v1.DuplicateResolution': DuplicateResolution$json,
  '.mediatag.asset.v1.DuplicateMember': DuplicateMember$json,
  '.mediatag.asset.v1.MergeCounts': MergeCounts$json,
  '.mediatag.asset.v1.ResolveDuplicateGroupRequest':
      ResolveDuplicateGroupRequest$json,
  '.mediatag.asset.v1.ResolveDuplicateGroupResponse':
      ResolveDuplicateGroupResponse$json,
  '.mediatag.asset.v1.MergeAssetsRequest': MergeAssetsRequest$json,
  '.mediatag.asset.v1.MergeAssetsResponse': MergeAssetsResponse$json,
  '.mediatag.asset.v1.ListUploadFormatsRequest': ListUploadFormatsRequest$json,
  '.mediatag.asset.v1.ListUploadFormatsResponse':
      ListUploadFormatsResponse$json,
  '.mediatag.asset.v1.UploadFormat': UploadFormat$json,
  '.mediatag.asset.v1.AttachAssetRequest': AttachAssetRequest$json,
  '.mediatag.asset.v1.AttachAssetResponse': AttachAssetResponse$json,
  '.mediatag.asset.v1.JobAsset': JobAsset$json,
  '.mediatag.asset.v1.DetachAssetRequest': DetachAssetRequest$json,
  '.mediatag.asset.v1.DetachAssetResponse': DetachAssetResponse$json,
  '.mediatag.asset.v1.CreateCommentRequest': CreateCommentRequest$json,
  '.mediatag.asset.v1.CommentNote': CommentNote$json,
  '.mediatag.asset.v1.CommentTarget': CommentTarget$json,
  '.mediatag.asset.v1.AssetRange': AssetRange$json,
  '.mediatag.asset.v1.TimelineRange': TimelineRange$json,
  '.mediatag.asset.v1.InspectionRef': InspectionRef$json,
  '.mediatag.asset.v1.ClipRange': ClipRange$json,
  '.mediatag.asset.v1.CreateCommentResponse': CreateCommentResponse$json,
  '.mediatag.asset.v1.Comment': Comment$json,
  '.mediatag.asset.v1.CommentPlacement': CommentPlacement$json,
  '.mediatag.asset.v1.UpdateCommentRequest': UpdateCommentRequest$json,
  '.mediatag.asset.v1.UpdateCommentResponse': UpdateCommentResponse$json,
  '.mediatag.asset.v1.GetCommentRequest': GetCommentRequest$json,
  '.mediatag.asset.v1.GetCommentResponse': GetCommentResponse$json,
  '.mediatag.asset.v1.ListCommentsRequest': ListCommentsRequest$json,
  '.mediatag.asset.v1.ListCommentsResponse': ListCommentsResponse$json,
  '.mediatag.asset.v1.DeleteCommentRequest': DeleteCommentRequest$json,
  '.mediatag.asset.v1.DeleteCommentResponse': DeleteCommentResponse$json,
};

/// Descriptor for `AssetService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List assetServiceDescriptor = $convert.base64Decode(
    'CgxBc3NldFNlcnZpY2USegoVSW1wb3J0QXNzZXRGcm9tU291cmNlEi8ubWVkaWF0YWcuYXNzZX'
    'QudjEuSW1wb3J0QXNzZXRGcm9tU291cmNlUmVxdWVzdBowLm1lZGlhdGFnLmFzc2V0LnYxLklt'
    'cG9ydEFzc2V0RnJvbVNvdXJjZVJlc3BvbnNlElkKCkxpc3RBc3NldHMSJC5tZWRpYXRhZy5hc3'
    'NldC52MS5MaXN0QXNzZXRzUmVxdWVzdBolLm1lZGlhdGFnLmFzc2V0LnYxLkxpc3RBc3NldHNS'
    'ZXNwb25zZRJTCghHZXRBc3NldBIiLm1lZGlhdGFnLmFzc2V0LnYxLkdldEFzc2V0UmVxdWVzdB'
    'ojLm1lZGlhdGFnLmFzc2V0LnYxLkdldEFzc2V0UmVzcG9uc2USXAoLVXBkYXRlQXNzZXQSJS5t'
    'ZWRpYXRhZy5hc3NldC52MS5VcGRhdGVBc3NldFJlcXVlc3QaJi5tZWRpYXRhZy5hc3NldC52MS'
    '5VcGRhdGVBc3NldFJlc3BvbnNlEmsKEFJldHJ5UG9zdHByb2Nlc3MSKi5tZWRpYXRhZy5hc3Nl'
    'dC52MS5SZXRyeVBvc3Rwcm9jZXNzUmVxdWVzdBorLm1lZGlhdGFnLmFzc2V0LnYxLlJldHJ5UG'
    '9zdHByb2Nlc3NSZXNwb25zZRJcCgtEZWxldGVBc3NldBIlLm1lZGlhdGFnLmFzc2V0LnYxLkRl'
    'bGV0ZUFzc2V0UmVxdWVzdBomLm1lZGlhdGFnLmFzc2V0LnYxLkRlbGV0ZUFzc2V0UmVzcG9uc2'
    'USdAoTTGlzdER1cGxpY2F0ZUFzc2V0cxItLm1lZGlhdGFnLmFzc2V0LnYxLkxpc3REdXBsaWNh'
    'dGVBc3NldHNSZXF1ZXN0Gi4ubWVkaWF0YWcuYXNzZXQudjEuTGlzdER1cGxpY2F0ZUFzc2V0c1'
    'Jlc3BvbnNlEnoKFVJlc29sdmVEdXBsaWNhdGVHcm91cBIvLm1lZGlhdGFnLmFzc2V0LnYxLlJl'
    'c29sdmVEdXBsaWNhdGVHcm91cFJlcXVlc3QaMC5tZWRpYXRhZy5hc3NldC52MS5SZXNvbHZlRH'
    'VwbGljYXRlR3JvdXBSZXNwb25zZRJcCgtNZXJnZUFzc2V0cxIlLm1lZGlhdGFnLmFzc2V0LnYx'
    'Lk1lcmdlQXNzZXRzUmVxdWVzdBomLm1lZGlhdGFnLmFzc2V0LnYxLk1lcmdlQXNzZXRzUmVzcG'
    '9uc2USbgoRTGlzdFVwbG9hZEZvcm1hdHMSKy5tZWRpYXRhZy5hc3NldC52MS5MaXN0VXBsb2Fk'
    'Rm9ybWF0c1JlcXVlc3QaLC5tZWRpYXRhZy5hc3NldC52MS5MaXN0VXBsb2FkRm9ybWF0c1Jlc3'
    'BvbnNlElwKC0F0dGFjaEFzc2V0EiUubWVkaWF0YWcuYXNzZXQudjEuQXR0YWNoQXNzZXRSZXF1'
    'ZXN0GiYubWVkaWF0YWcuYXNzZXQudjEuQXR0YWNoQXNzZXRSZXNwb25zZRJcCgtEZXRhY2hBc3'
    'NldBIlLm1lZGlhdGFnLmFzc2V0LnYxLkRldGFjaEFzc2V0UmVxdWVzdBomLm1lZGlhdGFnLmFz'
    'c2V0LnYxLkRldGFjaEFzc2V0UmVzcG9uc2USYgoNQ3JlYXRlQ29tbWVudBInLm1lZGlhdGFnLm'
    'Fzc2V0LnYxLkNyZWF0ZUNvbW1lbnRSZXF1ZXN0GigubWVkaWF0YWcuYXNzZXQudjEuQ3JlYXRl'
    'Q29tbWVudFJlc3BvbnNlEmIKDVVwZGF0ZUNvbW1lbnQSJy5tZWRpYXRhZy5hc3NldC52MS5VcG'
    'RhdGVDb21tZW50UmVxdWVzdBooLm1lZGlhdGFnLmFzc2V0LnYxLlVwZGF0ZUNvbW1lbnRSZXNw'
    'b25zZRJZCgpHZXRDb21tZW50EiQubWVkaWF0YWcuYXNzZXQudjEuR2V0Q29tbWVudFJlcXVlc3'
    'QaJS5tZWRpYXRhZy5hc3NldC52MS5HZXRDb21tZW50UmVzcG9uc2USXwoMTGlzdENvbW1lbnRz'
    'EiYubWVkaWF0YWcuYXNzZXQudjEuTGlzdENvbW1lbnRzUmVxdWVzdBonLm1lZGlhdGFnLmFzc2'
    'V0LnYxLkxpc3RDb21tZW50c1Jlc3BvbnNlEmIKDURlbGV0ZUNvbW1lbnQSJy5tZWRpYXRhZy5h'
    'c3NldC52MS5EZWxldGVDb21tZW50UmVxdWVzdBooLm1lZGlhdGFnLmFzc2V0LnYxLkRlbGV0ZU'
    'NvbW1lbnRSZXNwb25zZQ==');
