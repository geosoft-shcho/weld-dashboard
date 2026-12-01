import 'dart:js_interop';

import 'package:web/web.dart' as web;

const String _swScriptUrl = 'authenticated_files_sw.js';
const String _authCacheName = 'mediatag-auth-v1';
const String _authTokenUrl = 'https://mediatag.local/bearer-token';

Future<bool> ensureAuthenticatedFilesServiceWorker() async {
  final container = web.window.navigator.serviceWorker;
  try {
    await container.register(_swScriptUrl.toJS).toDart;
    final ready = await container.ready.toDart;
    return ready.active != null;
  } catch (_) {
    return false;
  }
}

Future<void> syncAuthenticatedFilesServiceWorkerToken(String? token) async {
  final trimmed = token?.trim() ?? '';
  await _persistTokenInCache(trimmed);
  final ready = await ensureAuthenticatedFilesServiceWorker();
  if (!ready) {
    return;
  }
  final payload = <String, String>{
    'type': 'auth-token',
    'token': trimmed,
  }.jsify();
  final container = web.window.navigator.serviceWorker;
  final readyRegistration = await container.ready.toDart;
  readyRegistration.active?.postMessage(payload);
  container.controller?.postMessage(payload);
}

Future<void> _persistTokenInCache(String token) async {
  try {
    final cache = await web.window.caches.open(_authCacheName).toDart;
    if (token.isEmpty) {
      await cache.delete(_authTokenUrl.toJS).toDart;
      return;
    }
    await cache
        .put(
          _authTokenUrl.toJS,
          web.Response(
            token.toJS,
            web.ResponseInit(status: 200),
          ),
        )
        .toDart;
  } catch (_) {}
}
