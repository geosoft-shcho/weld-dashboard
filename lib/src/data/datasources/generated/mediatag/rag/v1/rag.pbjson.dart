// This is a generated file - do not edit.
//
// Generated from mediatag/rag/v1/rag.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use askQuestionRequestDescriptor instead')
const AskQuestionRequest$json = {
  '1': 'AskQuestionRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'question', '3': 2, '4': 1, '5': 9, '10': 'question'},
    {'1': 'top_k', '3': 3, '4': 1, '5': 5, '10': 'topK'},
    {'1': 'media_id', '3': 4, '4': 1, '5': 9, '10': 'mediaId'},
    {'1': 'session_id', '3': 5, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `AskQuestionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List askQuestionRequestDescriptor = $convert.base64Decode(
    'ChJBc2tRdWVzdGlvblJlcXVlc3QSHQoKcHJvamVjdF9pZBgBIAEoCVIJcHJvamVjdElkEhoKCH'
    'F1ZXN0aW9uGAIgASgJUghxdWVzdGlvbhITCgV0b3BfaxgDIAEoBVIEdG9wSxIZCghtZWRpYV9p'
    'ZBgEIAEoCVIHbWVkaWFJZBIdCgpzZXNzaW9uX2lkGAUgASgJUglzZXNzaW9uSWQ=');

@$core.Deprecated('Use askQuestionResponseDescriptor instead')
const AskQuestionResponse$json = {
  '1': 'AskQuestionResponse',
  '2': [
    {'1': 'answer', '3': 1, '4': 1, '5': 9, '10': 'answer'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'media_id', '3': 3, '4': 1, '5': 9, '10': 'mediaId'},
    {
      '1': 'citations',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.rag.v1.Citation',
      '10': 'citations'
    },
    {'1': 'session_id', '3': 5, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `AskQuestionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List askQuestionResponseDescriptor = $convert.base64Decode(
    'ChNBc2tRdWVzdGlvblJlc3BvbnNlEhYKBmFuc3dlchgBIAEoCVIGYW5zd2VyEh0KCnByb2plY3'
    'RfaWQYAiABKAlSCXByb2plY3RJZBIZCghtZWRpYV9pZBgDIAEoCVIHbWVkaWFJZBI3CgljaXRh'
    'dGlvbnMYBCADKAsyGS5tZWRpYXRhZy5yYWcudjEuQ2l0YXRpb25SCWNpdGF0aW9ucxIdCgpzZX'
    'NzaW9uX2lkGAUgASgJUglzZXNzaW9uSWQ=');

@$core.Deprecated('Use citationDescriptor instead')
const Citation$json = {
  '1': 'Citation',
  '2': [
    {'1': 'start_sec', '3': 1, '4': 1, '5': 1, '10': 'startSec'},
    {'1': 'end_sec', '3': 2, '4': 1, '5': 1, '10': 'endSec'},
    {'1': 'text', '3': 3, '4': 1, '5': 9, '10': 'text'},
    {'1': 'score', '3': 4, '4': 1, '5': 1, '10': 'score'},
    {'1': 'layer_id', '3': 5, '4': 1, '5': 9, '10': 'layerId'},
    {'1': 'segment_id', '3': 6, '4': 1, '5': 9, '10': 'segmentId'},
    {'1': 'media_id', '3': 7, '4': 1, '5': 9, '10': 'mediaId'},
    {'1': 'asset_id', '3': 8, '4': 1, '5': 9, '10': 'assetId'},
    {'1': 'frame_path', '3': 9, '4': 1, '5': 9, '10': 'framePath'},
  ],
};

/// Descriptor for `Citation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List citationDescriptor = $convert.base64Decode(
    'CghDaXRhdGlvbhIbCglzdGFydF9zZWMYASABKAFSCHN0YXJ0U2VjEhcKB2VuZF9zZWMYAiABKA'
    'FSBmVuZFNlYxISCgR0ZXh0GAMgASgJUgR0ZXh0EhQKBXNjb3JlGAQgASgBUgVzY29yZRIZCghs'
    'YXllcl9pZBgFIAEoCVIHbGF5ZXJJZBIdCgpzZWdtZW50X2lkGAYgASgJUglzZWdtZW50SWQSGQ'
    'oIbWVkaWFfaWQYByABKAlSB21lZGlhSWQSGQoIYXNzZXRfaWQYCCABKAlSB2Fzc2V0SWQSHQoK'
    'ZnJhbWVfcGF0aBgJIAEoCVIJZnJhbWVQYXRo');

@$core.Deprecated('Use getSessionHistoryRequestDescriptor instead')
const GetSessionHistoryRequest$json = {
  '1': 'GetSessionHistoryRequest',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
  ],
};

/// Descriptor for `GetSessionHistoryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionHistoryRequestDescriptor =
    $convert.base64Decode(
        'ChhHZXRTZXNzaW9uSGlzdG9yeVJlcXVlc3QSHQoKc2Vzc2lvbl9pZBgBIAEoCVIJc2Vzc2lvbk'
        'lk');

@$core.Deprecated('Use getSessionHistoryResponseDescriptor instead')
const GetSessionHistoryResponse$json = {
  '1': 'GetSessionHistoryResponse',
  '2': [
    {'1': 'session_id', '3': 1, '4': 1, '5': 9, '10': 'sessionId'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {
      '1': 'messages',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.mediatag.rag.v1.ChatMessage',
      '10': 'messages'
    },
  ],
};

/// Descriptor for `GetSessionHistoryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSessionHistoryResponseDescriptor = $convert.base64Decode(
    'ChlHZXRTZXNzaW9uSGlzdG9yeVJlc3BvbnNlEh0KCnNlc3Npb25faWQYASABKAlSCXNlc3Npb2'
    '5JZBIdCgpwcm9qZWN0X2lkGAIgASgJUglwcm9qZWN0SWQSOAoIbWVzc2FnZXMYAyADKAsyHC5t'
    'ZWRpYXRhZy5yYWcudjEuQ2hhdE1lc3NhZ2VSCG1lc3NhZ2Vz');

@$core.Deprecated('Use chatMessageDescriptor instead')
const ChatMessage$json = {
  '1': 'ChatMessage',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'role', '3': 2, '4': 1, '5': 9, '10': 'role'},
    {'1': 'content', '3': 3, '4': 1, '5': 9, '10': 'content'},
    {
      '1': 'citations',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.mediatag.rag.v1.Citation',
      '10': 'citations'
    },
    {'1': 'created_at', '3': 5, '4': 1, '5': 9, '10': 'createdAt'},
  ],
};

/// Descriptor for `ChatMessage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List chatMessageDescriptor = $convert.base64Decode(
    'CgtDaGF0TWVzc2FnZRIOCgJpZBgBIAEoCVICaWQSEgoEcm9sZRgCIAEoCVIEcm9sZRIYCgdjb2'
    '50ZW50GAMgASgJUgdjb250ZW50EjcKCWNpdGF0aW9ucxgEIAMoCzIZLm1lZGlhdGFnLnJhZy52'
    'MS5DaXRhdGlvblIJY2l0YXRpb25zEh0KCmNyZWF0ZWRfYXQYBSABKAlSCWNyZWF0ZWRBdA==');

@$core.Deprecated('Use indexProjectRequestDescriptor instead')
const IndexProjectRequest$json = {
  '1': 'IndexProjectRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'media_id', '3': 2, '4': 1, '5': 9, '10': 'mediaId'},
    {'1': 'rebuild', '3': 3, '4': 1, '5': 8, '10': 'rebuild'},
    {'1': 'text_layer', '3': 4, '4': 1, '5': 9, '10': 'textLayer'},
    {'1': 'project_dir', '3': 5, '4': 1, '5': 9, '10': 'projectDir'},
    {'1': 'data_dir', '3': 6, '4': 1, '5': 9, '10': 'dataDir'},
  ],
};

/// Descriptor for `IndexProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexProjectRequestDescriptor = $convert.base64Decode(
    'ChNJbmRleFByb2plY3RSZXF1ZXN0Eh0KCnByb2plY3RfaWQYASABKAlSCXByb2plY3RJZBIZCg'
    'htZWRpYV9pZBgCIAEoCVIHbWVkaWFJZBIYCgdyZWJ1aWxkGAMgASgIUgdyZWJ1aWxkEh0KCnRl'
    'eHRfbGF5ZXIYBCABKAlSCXRleHRMYXllchIfCgtwcm9qZWN0X2RpchgFIAEoCVIKcHJvamVjdE'
    'RpchIZCghkYXRhX2RpchgGIAEoCVIHZGF0YURpcg==');

@$core.Deprecated('Use indexProjectResponseDescriptor instead')
const IndexProjectResponse$json = {
  '1': 'IndexProjectResponse',
  '2': [
    {'1': 'indexed_chunks', '3': 1, '4': 1, '5': 5, '10': 'indexedChunks'},
    {'1': 'project_id', '3': 2, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'media_id', '3': 3, '4': 1, '5': 9, '10': 'mediaId'},
  ],
};

/// Descriptor for `IndexProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List indexProjectResponseDescriptor = $convert.base64Decode(
    'ChRJbmRleFByb2plY3RSZXNwb25zZRIlCg5pbmRleGVkX2NodW5rcxgBIAEoBVINaW5kZXhlZE'
    'NodW5rcxIdCgpwcm9qZWN0X2lkGAIgASgJUglwcm9qZWN0SWQSGQoIbWVkaWFfaWQYAyABKAlS'
    'B21lZGlhSWQ=');

@$core.Deprecated('Use deleteProjectRequestDescriptor instead')
const DeleteProjectRequest$json = {
  '1': 'DeleteProjectRequest',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
  ],
};

/// Descriptor for `DeleteProjectRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProjectRequestDescriptor = $convert.base64Decode(
    'ChREZWxldGVQcm9qZWN0UmVxdWVzdBIdCgpwcm9qZWN0X2lkGAEgASgJUglwcm9qZWN0SWQ=');

@$core.Deprecated('Use deleteProjectResponseDescriptor instead')
const DeleteProjectResponse$json = {
  '1': 'DeleteProjectResponse',
  '2': [
    {'1': 'project_id', '3': 1, '4': 1, '5': 9, '10': 'projectId'},
    {'1': 'rag_chunks', '3': 2, '4': 1, '5': 5, '10': 'ragChunks'},
    {'1': 'weld_records', '3': 3, '4': 1, '5': 5, '10': 'weldRecords'},
  ],
};

/// Descriptor for `DeleteProjectResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteProjectResponseDescriptor = $convert.base64Decode(
    'ChVEZWxldGVQcm9qZWN0UmVzcG9uc2USHQoKcHJvamVjdF9pZBgBIAEoCVIJcHJvamVjdElkEh'
    '0KCnJhZ19jaHVua3MYAiABKAVSCXJhZ0NodW5rcxIhCgx3ZWxkX3JlY29yZHMYAyABKAVSC3dl'
    'bGRSZWNvcmRz');

@$core.Deprecated('Use getIndexStatsRequestDescriptor instead')
const GetIndexStatsRequest$json = {
  '1': 'GetIndexStatsRequest',
};

/// Descriptor for `GetIndexStatsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIndexStatsRequestDescriptor =
    $convert.base64Decode('ChRHZXRJbmRleFN0YXRzUmVxdWVzdA==');

@$core.Deprecated('Use getIndexStatsResponseDescriptor instead')
const GetIndexStatsResponse$json = {
  '1': 'GetIndexStatsResponse',
  '2': [
    {'1': 'used_memory', '3': 1, '4': 1, '5': 3, '10': 'usedMemory'},
    {'1': 'used_memory_human', '3': 2, '4': 1, '5': 9, '10': 'usedMemoryHuman'},
    {'1': 'maxmemory', '3': 3, '4': 1, '5': 3, '10': 'maxmemory'},
    {'1': 'maxmemory_human', '3': 4, '4': 1, '5': 9, '10': 'maxmemoryHuman'},
    {'1': 'maxmemory_policy', '3': 5, '4': 1, '5': 9, '10': 'maxmemoryPolicy'},
    {'1': 'used_memory_ratio', '3': 6, '4': 1, '5': 1, '10': 'usedMemoryRatio'},
    {'1': 'memory_warning', '3': 7, '4': 1, '5': 8, '10': 'memoryWarning'},
    {'1': 'embed_model', '3': 8, '4': 1, '5': 9, '10': 'embedModel'},
    {
      '1': 'stored_embed_model',
      '3': 9,
      '4': 1,
      '5': 9,
      '10': 'storedEmbedModel'
    },
    {'1': 'embed_dim', '3': 10, '4': 1, '5': 5, '10': 'embedDim'},
    {
      '1': 'embed_model_mismatch',
      '3': 11,
      '4': 1,
      '5': 8,
      '10': 'embedModelMismatch'
    },
    {'1': 'rag_num_docs', '3': 12, '4': 1, '5': 5, '10': 'ragNumDocs'},
    {'1': 'weld_num_docs', '3': 13, '4': 1, '5': 5, '10': 'weldNumDocs'},
    {
      '1': 'rag_chunks_by_project',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.mediatag.rag.v1.GetIndexStatsResponse.RagChunksByProjectEntry',
      '10': 'ragChunksByProject'
    },
    {
      '1': 'weld_records_by_video',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.mediatag.rag.v1.GetIndexStatsResponse.WeldRecordsByVideoEntry',
      '10': 'weldRecordsByVideo'
    },
    {
      '1': 'shard_warn_project_ids',
      '3': 16,
      '4': 3,
      '5': 9,
      '10': 'shardWarnProjectIds'
    },
    {
      '1': 'shard_warn_chunks',
      '3': 17,
      '4': 1,
      '5': 5,
      '10': 'shardWarnChunks'
    },
    {
      '1': 'vector_index_type',
      '3': 18,
      '4': 1,
      '5': 9,
      '10': 'vectorIndexType'
    },
  ],
  '3': [
    GetIndexStatsResponse_RagChunksByProjectEntry$json,
    GetIndexStatsResponse_WeldRecordsByVideoEntry$json
  ],
};

@$core.Deprecated('Use getIndexStatsResponseDescriptor instead')
const GetIndexStatsResponse_RagChunksByProjectEntry$json = {
  '1': 'RagChunksByProjectEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 5, '10': 'value'},
  ],
  '7': {'7': true},
};

@$core.Deprecated('Use getIndexStatsResponseDescriptor instead')
const GetIndexStatsResponse_WeldRecordsByVideoEntry$json = {
  '1': 'WeldRecordsByVideoEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 5, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `GetIndexStatsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getIndexStatsResponseDescriptor = $convert.base64Decode(
    'ChVHZXRJbmRleFN0YXRzUmVzcG9uc2USHwoLdXNlZF9tZW1vcnkYASABKANSCnVzZWRNZW1vcn'
    'kSKgoRdXNlZF9tZW1vcnlfaHVtYW4YAiABKAlSD3VzZWRNZW1vcnlIdW1hbhIcCgltYXhtZW1v'
    'cnkYAyABKANSCW1heG1lbW9yeRInCg9tYXhtZW1vcnlfaHVtYW4YBCABKAlSDm1heG1lbW9yeU'
    'h1bWFuEikKEG1heG1lbW9yeV9wb2xpY3kYBSABKAlSD21heG1lbW9yeVBvbGljeRIqChF1c2Vk'
    'X21lbW9yeV9yYXRpbxgGIAEoAVIPdXNlZE1lbW9yeVJhdGlvEiUKDm1lbW9yeV93YXJuaW5nGA'
    'cgASgIUg1tZW1vcnlXYXJuaW5nEh8KC2VtYmVkX21vZGVsGAggASgJUgplbWJlZE1vZGVsEiwK'
    'EnN0b3JlZF9lbWJlZF9tb2RlbBgJIAEoCVIQc3RvcmVkRW1iZWRNb2RlbBIbCgllbWJlZF9kaW'
    '0YCiABKAVSCGVtYmVkRGltEjAKFGVtYmVkX21vZGVsX21pc21hdGNoGAsgASgIUhJlbWJlZE1v'
    'ZGVsTWlzbWF0Y2gSIAoMcmFnX251bV9kb2NzGAwgASgFUgpyYWdOdW1Eb2NzEiIKDXdlbGRfbn'
    'VtX2RvY3MYDSABKAVSC3dlbGROdW1Eb2NzEnEKFXJhZ19jaHVua3NfYnlfcHJvamVjdBgOIAMo'
    'CzI+Lm1lZGlhdGFnLnJhZy52MS5HZXRJbmRleFN0YXRzUmVzcG9uc2UuUmFnQ2h1bmtzQnlQcm'
    '9qZWN0RW50cnlSEnJhZ0NodW5rc0J5UHJvamVjdBJxChV3ZWxkX3JlY29yZHNfYnlfdmlkZW8Y'
    'DyADKAsyPi5tZWRpYXRhZy5yYWcudjEuR2V0SW5kZXhTdGF0c1Jlc3BvbnNlLldlbGRSZWNvcm'
    'RzQnlWaWRlb0VudHJ5UhJ3ZWxkUmVjb3Jkc0J5VmlkZW8SMwoWc2hhcmRfd2Fybl9wcm9qZWN0'
    'X2lkcxgQIAMoCVITc2hhcmRXYXJuUHJvamVjdElkcxIqChFzaGFyZF93YXJuX2NodW5rcxgRIA'
    'EoBVIPc2hhcmRXYXJuQ2h1bmtzEioKEXZlY3Rvcl9pbmRleF90eXBlGBIgASgJUg92ZWN0b3JJ'
    'bmRleFR5cGUaRQoXUmFnQ2h1bmtzQnlQcm9qZWN0RW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFA'
    'oFdmFsdWUYAiABKAVSBXZhbHVlOgI4ARpFChdXZWxkUmVjb3Jkc0J5VmlkZW9FbnRyeRIQCgNr'
    'ZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoBVIFdmFsdWU6AjgB');

const $core.Map<$core.String, $core.dynamic> RagServiceBase$json = {
  '1': 'RagService',
  '2': [
    {
      '1': 'AskQuestion',
      '2': '.mediatag.rag.v1.AskQuestionRequest',
      '3': '.mediatag.rag.v1.AskQuestionResponse'
    },
    {
      '1': 'GetSessionHistory',
      '2': '.mediatag.rag.v1.GetSessionHistoryRequest',
      '3': '.mediatag.rag.v1.GetSessionHistoryResponse'
    },
    {
      '1': 'IndexProject',
      '2': '.mediatag.rag.v1.IndexProjectRequest',
      '3': '.mediatag.rag.v1.IndexProjectResponse'
    },
    {
      '1': 'DeleteProject',
      '2': '.mediatag.rag.v1.DeleteProjectRequest',
      '3': '.mediatag.rag.v1.DeleteProjectResponse'
    },
    {
      '1': 'GetIndexStats',
      '2': '.mediatag.rag.v1.GetIndexStatsRequest',
      '3': '.mediatag.rag.v1.GetIndexStatsResponse'
    },
  ],
};

@$core.Deprecated('Use ragServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    RagServiceBase$messageJson = {
  '.mediatag.rag.v1.AskQuestionRequest': AskQuestionRequest$json,
  '.mediatag.rag.v1.AskQuestionResponse': AskQuestionResponse$json,
  '.mediatag.rag.v1.Citation': Citation$json,
  '.mediatag.rag.v1.GetSessionHistoryRequest': GetSessionHistoryRequest$json,
  '.mediatag.rag.v1.GetSessionHistoryResponse': GetSessionHistoryResponse$json,
  '.mediatag.rag.v1.ChatMessage': ChatMessage$json,
  '.mediatag.rag.v1.IndexProjectRequest': IndexProjectRequest$json,
  '.mediatag.rag.v1.IndexProjectResponse': IndexProjectResponse$json,
  '.mediatag.rag.v1.DeleteProjectRequest': DeleteProjectRequest$json,
  '.mediatag.rag.v1.DeleteProjectResponse': DeleteProjectResponse$json,
  '.mediatag.rag.v1.GetIndexStatsRequest': GetIndexStatsRequest$json,
  '.mediatag.rag.v1.GetIndexStatsResponse': GetIndexStatsResponse$json,
  '.mediatag.rag.v1.GetIndexStatsResponse.RagChunksByProjectEntry':
      GetIndexStatsResponse_RagChunksByProjectEntry$json,
  '.mediatag.rag.v1.GetIndexStatsResponse.WeldRecordsByVideoEntry':
      GetIndexStatsResponse_WeldRecordsByVideoEntry$json,
};

/// Descriptor for `RagService`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List ragServiceDescriptor = $convert.base64Decode(
    'CgpSYWdTZXJ2aWNlElgKC0Fza1F1ZXN0aW9uEiMubWVkaWF0YWcucmFnLnYxLkFza1F1ZXN0aW'
    '9uUmVxdWVzdBokLm1lZGlhdGFnLnJhZy52MS5Bc2tRdWVzdGlvblJlc3BvbnNlEmoKEUdldFNl'
    'c3Npb25IaXN0b3J5EikubWVkaWF0YWcucmFnLnYxLkdldFNlc3Npb25IaXN0b3J5UmVxdWVzdB'
    'oqLm1lZGlhdGFnLnJhZy52MS5HZXRTZXNzaW9uSGlzdG9yeVJlc3BvbnNlElsKDEluZGV4UHJv'
    'amVjdBIkLm1lZGlhdGFnLnJhZy52MS5JbmRleFByb2plY3RSZXF1ZXN0GiUubWVkaWF0YWcucm'
    'FnLnYxLkluZGV4UHJvamVjdFJlc3BvbnNlEl4KDURlbGV0ZVByb2plY3QSJS5tZWRpYXRhZy5y'
    'YWcudjEuRGVsZXRlUHJvamVjdFJlcXVlc3QaJi5tZWRpYXRhZy5yYWcudjEuRGVsZXRlUHJvam'
    'VjdFJlc3BvbnNlEl4KDUdldEluZGV4U3RhdHMSJS5tZWRpYXRhZy5yYWcudjEuR2V0SW5kZXhT'
    'dGF0c1JlcXVlc3QaJi5tZWRpYXRhZy5yYWcudjEuR2V0SW5kZXhTdGF0c1Jlc3BvbnNl');
