import 'package:fluent_ui/fluent_ui.dart';

/// 우클릭 커서 위치에 「코멘트 등록」 메뉴를 띄운다.
/// 항목을 고르면 `true`, 바깥 클릭·취소면 `false`.
Future<bool> showCommentRegisterContextMenu(
  BuildContext context, {
  required Offset globalPosition,
}) async {
  final media = MediaQuery.sizeOf(context);
  const menuWidth = 160.0;
  const menuHeight = 40.0;
  final left = globalPosition.dx.clamp(8.0, media.width - menuWidth - 8.0);
  final top = globalPosition.dy.clamp(8.0, media.height - menuHeight - 8.0);
  final result = await showDialog<bool>(
    context: context,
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
