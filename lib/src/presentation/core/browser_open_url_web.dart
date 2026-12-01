import 'package:web/web.dart' as web;

import '../../data/datasources/remote/media_tag_data_source.dart';
import 'authenticated_files_sw.dart';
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
    await syncAuthenticatedFilesServiceWorkerToken(mediaTag.sessionToken);
    await ensureAuthenticatedFilesServiceWorker();
    final anchor = web.document.createElement('a') as web.HTMLAnchorElement
      ..href = resolved
      ..download = name
      ..rel = 'noopener'
      ..target = '_blank'
      ..style.display = 'none';
    web.document.body!.appendChild(anchor);
    anchor.click();
    anchor.remove();
    return null;
  } catch (_) {
    return '파일을 받지 못했습니다';
  }
}
