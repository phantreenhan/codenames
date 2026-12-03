import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<bool> confirmDeleteGame(BuildContext context, String code) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) {
      final colors = Theme.of(context).colorScheme;
      return AlertDialog(
        title: Text('Xóa ván $code?'),
        content: const Text(
          'Mã ván và tiến độ lật thẻ sẽ bị xóa khỏi trình duyệt này.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
              foregroundColor: colors.onError,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Xóa ván'),
          ),
        ],
      );
    },
  );
  return confirmed ?? false;
}

Future<void> copyGameCode(BuildContext context, String code) async {
  try {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) showGameMessage(context, 'Đã sao chép mã $code');
  } on PlatformException {
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sao chép mã ván'),
        content: SelectableText(
          code,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }
}

void showGameMessage(BuildContext context, String message) {
  final colors = Theme.of(context).colorScheme;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(color: colors.onInverseSurface),
        ),
        backgroundColor: colors.inverseSurface,
        behavior: SnackBarBehavior.floating,
        width: MediaQuery.sizeOf(context).width > 550 ? 380 : null,
      ),
    );
}
