import 'dart:convert';
import 'dart:js_interop';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

import 'asset_json_post_web.dart';

const int tusChunkSize = 8 * 1024 * 1024;

/// tus 시작만. 조각은 [patchTusUpload]로 보낸다.
Future<({String uploadUrl, String uploadId, String traceId})> createTusUpload({
  required String endpoint,
  required String metadataJson,
  required String fileName,
  required int totalBytes,
  String? bearerToken,
}) async {
  final token = bearerToken?.trim() ?? '';
  final createHeaders = web.Headers();
  createHeaders.set('Tus-Resumable', '1.0.0');
  createHeaders.set('Upload-Length', '$totalBytes');
  createHeaders.set(
    'Upload-Metadata',
    'filename ${_b64(fileName)},metadata ${_b64(metadataJson)}',
  );
  if (token.isNotEmpty) {
    createHeaders.set('Authorization', 'Bearer $token');
  }
  final created = await web.window
      .fetch(
        endpoint.toJS,
        web.RequestInit(method: 'POST', headers: createHeaders),
      )
      .toDart;
  if (!created.ok) {
    throw StateError(await _errorBody(created, '이어 올리기 시작 실패'));
  }
  final location = created.headers.get('Location');
  if (location == null || location.isEmpty) {
    throw StateError('이어 올리기 주소를 받지 못했습니다.');
  }
  final uploadUrl = _absoluteUrl(endpoint, location);
  final uploadId = uploadUrl.split('/').where((p) => p.isNotEmpty).last;
  final traceId = (created.headers.get('Upload-Trace-Id') ?? '').trim();
  if (kDebugMode) {
    debugPrint(
      '[upload] tus create uploadId=$uploadId '
      'Upload-Trace-Id=${traceId.isEmpty ? '(empty)' : traceId}',
    );
  }
  return (uploadUrl: uploadUrl, uploadId: uploadId, traceId: traceId);
}

Future<int> headTusOffset({
  required String uploadUrl,
  String? bearerToken,
}) async {
  final token = bearerToken?.trim() ?? '';
  final headers = web.Headers();
  headers.set('Tus-Resumable', '1.0.0');
  if (token.isNotEmpty) {
    headers.set('Authorization', 'Bearer $token');
  }
  final response = await web.window
      .fetch(
        uploadUrl.toJS,
        web.RequestInit(method: 'HEAD', headers: headers),
      )
      .toDart;
  if (!response.ok) {
    throw StateError(await _errorBody(response, '이어 올리기 위치 조회 실패'));
  }
  final offsetText = response.headers.get('Upload-Offset') ?? '0';
  return int.tryParse(offsetText.trim()) ?? 0;
}

/// [readRange]로 구간만 읽어 PATCH. 끝나면 등록 본문(또는 빈 문자열).
Future<String> patchTusUpload({
  required String uploadUrl,
  required String assetsUrl,
  required String uploadId,
  required int totalBytes,
  required Future<Uint8List> Function(int start, int end) readRange,
  int startOffset = 0,
  String? bearerToken,
  void Function(double progressPercent)? onProgress,
}) async {
  final token = bearerToken?.trim() ?? '';
  var offset = startOffset < 0 ? 0 : startOffset;
  if (offset > totalBytes) {
    offset = totalBytes;
  }
  var lastBody = '';
  while (offset < totalBytes) {
    final end = math.min(offset + tusChunkSize, totalBytes);
    final chunk = await readRange(offset, end);
    final patchHeaders = web.Headers();
    patchHeaders.set('Tus-Resumable', '1.0.0');
    patchHeaders.set('Upload-Offset', '$offset');
    patchHeaders.set('Content-Type', 'application/offset+octet-stream');
    if (token.isNotEmpty) {
      patchHeaders.set('Authorization', 'Bearer $token');
    }
    final patched = await web.window
        .fetch(
          uploadUrl.toJS,
          web.RequestInit(
            method: 'PATCH',
            headers: patchHeaders,
            body: chunk.toJS,
          ),
        )
        .toDart;
    final body = (await patched.text().toDart).toDart;
    if (!patched.ok) {
      throw StateError(
        body.trim().isEmpty ? '이어 올리기 실패 (${patched.status})' : body.trim(),
      );
    }
    offset = end;
    onProgress?.call(totalBytes == 0 ? 100 : offset * 100.0 / totalBytes);
    lastBody = body;
  }

  if (lastBody.trim().isEmpty) {
    lastBody = await postAssetJson(
      url: assetsUrl,
      jsonBody: jsonEncode({'uploadId': uploadId}),
      bearerToken: bearerToken,
    );
  }
  return lastBody;
}

/// 호환: 전체를 한 번에 보낸다(메모리 본문).
Future<({String body, String traceId})> uploadAssetTus({
  required String endpoint,
  required String assetsUrl,
  required String metadataJson,
  required String fileName,
  required Uint8List bytes,
  String? bearerToken,
  void Function(double progressPercent)? onProgress,
}) async {
  final created = await createTusUpload(
    endpoint: endpoint,
    metadataJson: metadataJson,
    fileName: fileName,
    totalBytes: bytes.length,
    bearerToken: bearerToken,
  );
  final body = await patchTusUpload(
    uploadUrl: created.uploadUrl,
    assetsUrl: assetsUrl,
    uploadId: created.uploadId,
    totalBytes: bytes.length,
    readRange: (start, end) async =>
        Uint8List.fromList(bytes.sublist(start, end)),
    bearerToken: bearerToken,
    onProgress: onProgress,
  );
  return (body: body, traceId: created.traceId);
}

String _b64(String value) => base64Encode(utf8.encode(value));

String _absoluteUrl(String endpoint, String location) {
  if (location.startsWith('http://') || location.startsWith('https://')) {
    return location;
  }
  final base = Uri.parse(endpoint);
  return base.resolve(location).toString();
}

Future<String> _errorBody(web.Response response, String fallback) async {
  final body = (await response.text().toDart).toDart.trim();
  if (body.isEmpty) {
    return '$fallback (${response.status})';
  }
  return body;
}
