import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

import '../../data/datasources/remote/media_tag_data_source.dart';
import 'authenticated_media.dart';
import 'di/locator.dart';

void openBrowserUrl(String url) {
  if (url.isEmpty) {
    return;
  }
  web.window.open(url, '_blank');
}

/// 성공 시 null, 실패 시 사용자용 안내 문구.
Future<String?> downloadBrowserUrl(String url, {String fileName = ''}) async {
  if (url.isEmpty) {
    return '받을 주소가 없습니다';
  }
  final name = fileName.trim().isEmpty ? 'download' : fileName.trim();
  final mediaTag = locator<MediaTagDataSource>();
  final resolved = mediaTag.resolveContentUrl(url.trim());
  final isNetwork =
      resolved.startsWith('http://') || resolved.startsWith('https://');
  if (!isNetwork) {
    return '받을 수 있는 주소가 아닙니다';
  }
  try {
    // cross-origin <a href>는 SW가 가로채지 못해 무인증 GET이 된다.
    // Bearer가 붙은 readBytes → blob URL로 저장한다.
    final bytes = await readAuthenticatedMediaBytes(resolved);
    final objectUrl = _objectUrlForBytes(bytes);
    final anchor = web.document.createElement('a') as web.HTMLAnchorElement
      ..href = objectUrl
      ..download = name
      ..rel = 'noopener'
      ..style.display = 'none';
    web.document.body!.appendChild(anchor);
    anchor.click();
    anchor.remove();
    web.URL.revokeObjectURL(objectUrl);
    return null;
  } catch (_) {
    return '파일을 받지 못했습니다';
  }
}

String _objectUrlForBytes(Uint8List bytes) {
  final blob = web.Blob(
    [bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'application/octet-stream'),
  );
  return web.URL.createObjectURL(blob);
}
