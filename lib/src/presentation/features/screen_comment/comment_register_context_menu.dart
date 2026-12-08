import 'package:fluent_ui/fluent_ui.dart';

/// 우클릭 커서 위치에 「코멘트 등록」 메뉴를 띄운다.
/// 항목을 고르면 `true`, 바깥 클릭·취소면 `false`.
///
/// [WaveformMaterialScope] 안처럼 Fluent Localizations가 가려진 context에서도
/// Fluent 조상(또는 rootNavigator)으로 다이얼로그를 연다.
Future<bool> showCommentRegisterContextMenu(
  BuildContext context, {
  required Offset globalPosition,
}) async {
  final host = _contextWithFluentLocalizations(context);
  final media = MediaQuery.sizeOf(host);
  const menuWidth = 160.0;
  const menuHeight = 40.0;
  final left = globalPosition.dx.clamp(8.0, media.width - menuWidth - 8.0);
  final top = globalPosition.dy.clamp(8.0, media.height - menuHeight - 8.0);
  final result = await showDialog<bool>(
    context: host,
    useRootNavigator: true,
    barrierDismissible: true,
    barrierColor: const Color(0x00000000),
    builder: (dialogContext) {
      return Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            left: left,
            top: top,
            child: FlyoutContent(
              padding: EdgeInsets.zero,
              child: SizedBox(
                width: menuWidth,
                child: Button(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Text('코멘트 등록'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    },
  );
  return result == true;
}

BuildContext _contextWithFluentLocalizations(BuildContext context) {
  if (Localizations.of<FluentLocalizations>(context, FluentLocalizations) !=
      null) {
    return context;
  }
  final rootNavigator = Navigator.maybeOf(context, rootNavigator: true);
  if (rootNavigator != null &&
      Localizations.of<FluentLocalizations>(
            rootNavigator.context,
            FluentLocalizations,
          ) !=
          null) {
    return rootNavigator.context;
  }
  BuildContext? host;
  context.visitAncestorElements((element) {
    if (Localizations.of<FluentLocalizations>(element, FluentLocalizations) ==
        null) {
      return true;
    }
    host = element;
    return false;
  });
  return host ?? context;
}
