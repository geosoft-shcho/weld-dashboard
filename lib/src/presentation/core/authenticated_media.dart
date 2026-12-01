import 'dart:typed_data';

import '../../data/datasources/remote/media_tag_data_source.dart';
import 'authenticated_files_sw.dart';
import 'di/locator.dart';

export 'authenticated_files_sw.dart'
    show
        ensureAuthenticatedFilesServiceWorker,
        syncAuthenticatedFilesServiceWorkerToken;

/// `/api/files` 등 http(s) 미디어 GET — `Authorization: Bearer` 포함.
Future<Uint8List> readAuthenticatedMediaBytes(String url) {
  return locator<MediaTagDataSource>().readBytes(url);
}

/// Web 영상용: SW에 토큰을 맞춘 뒤 원본 content URL을 반환한다.
Future<String> resolveAuthenticatedMediaPlaybackUrl(String url) async {
  final mediaTag = locator<MediaTagDataSource>();
  await syncAuthenticatedFilesServiceWorkerToken(mediaTag.sessionToken);
  await ensureAuthenticatedFilesServiceWorker();
  return mediaTag.resolveContentUrl(url);
}
