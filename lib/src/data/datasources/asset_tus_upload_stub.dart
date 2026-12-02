import 'dart:typed_data';

Future<({String uploadUrl, String uploadId, String traceId})> createTusUpload({
  required String endpoint,
  required String metadataJson,
  required String fileName,
  required int totalBytes,
  String? bearerToken,
}) {
  throw UnsupportedError('이어 올리기는 웹에서만 지원합니다.');
}

Future<int> headTusOffset({
  required String uploadUrl,
  String? bearerToken,
}) {
  throw UnsupportedError('이어 올리기는 웹에서만 지원합니다.');
}

Future<String> patchTusUpload({
  required String uploadUrl,
  required String assetsUrl,
  required String uploadId,
  required int totalBytes,
  required Future<Uint8List> Function(int start, int end) readRange,
  int startOffset = 0,
  String? bearerToken,
  void Function(double progressPercent)? onProgress,
}) {
  throw UnsupportedError('이어 올리기는 웹에서만 지원합니다.');
}

/// 비웹에서는 이어 올리기를 쓰지 않는다.
Future<({String body, String traceId})> uploadAssetTus({
  required String endpoint,
  required String assetsUrl,
  required String metadataJson,
  required String fileName,
  required Uint8List bytes,
  String? bearerToken,
  void Function(double progressPercent)? onProgress,
}) {
  throw UnsupportedError('이어 올리기는 웹에서만 지원합니다.');
}
