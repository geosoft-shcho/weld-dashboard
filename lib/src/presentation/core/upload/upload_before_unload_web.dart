import 'dart:js_interop';

import 'package:web/web.dart' as web;

void Function() installUploadBeforeUnload() {
  void handler(web.Event event) {
    event.preventDefault();
    (event as web.BeforeUnloadEvent).returnValue = '';
  }

  final jsHandler = handler.toJS;
  web.window.addEventListener('beforeunload', jsHandler);
  return () {
    web.window.removeEventListener('beforeunload', jsHandler);
  };
}
