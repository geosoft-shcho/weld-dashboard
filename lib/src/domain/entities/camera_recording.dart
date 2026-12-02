import 'dart:typed_data';

typedef CameraRecordingRangeReader = Future<Uint8List> Function(
  int start,
  int end,
);

class CameraRecordingFile {
  CameraRecordingFile({
    required this.mimeType,
    required this.fileName,
    Uint8List? bytes,
    this.sizeBytes,
    this.readRange,
    this.lastModifiedAt,
  }) : bytes = bytes ?? Uint8List(0),
       assert(
         sizeBytes == null || sizeBytes >= 0,
         'sizeBytes must be non-negative',
       );

  /// 메모리에 올린 본문. 웹 피커·tus는 비우고 [readRange]를 쓴다.
  final Uint8List bytes;
  final String mimeType;
  final String fileName;
  final DateTime? lastModifiedAt;

  /// 파일 전체 길이. 없으면 [bytes.length].
  final int? sizeBytes;

  /// 구간만 읽을 때(웹 `File.slice`). 없으면 [bytes]를 자른다.
  final CameraRecordingRangeReader? readRange;

  int get byteLength => sizeBytes ?? bytes.length;

  bool get isEmpty => byteLength <= 0;

  bool get hasRangeReader => readRange != null;

  Future<Uint8List> readBytes({required int start, required int end}) async {
    final length = byteLength;
    final from = start < 0 ? 0 : start;
    final to = end > length ? length : end;
    if (from >= to) {
      return Uint8List(0);
    }
    final reader = readRange;
    if (reader != null) {
      return reader(from, to);
    }
    if (bytes.isEmpty) {
      return Uint8List(0);
    }
    return Uint8List.fromList(bytes.sublist(from, to));
  }

  Future<Uint8List> readAllBytes() => readBytes(start: 0, end: byteLength);
}

/// 웹 파일 선택 결과. 읽기 실패한 파일은 [warnings]에만 남긴다.
class AssetPickResult {
  const AssetPickResult({
    this.files = const [],
    this.warnings = const [],
  });

  final List<CameraRecordingFile> files;
  final List<String> warnings;
}

class CameraRecording {
  const CameraRecording({
    required this.video,
    required this.audio,
    required this.recordedAt,
  });

  final CameraRecordingFile video;
  final CameraRecordingFile audio;
  final DateTime recordedAt;
}
