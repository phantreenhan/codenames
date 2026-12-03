import 'package:flutter/material.dart';

import '../../game.dart';
import '../surface.dart';
import 'saved_game_dropdown.dart';

class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.code,
    required this.codes,
    required this.captain,
    required this.compact,
    required this.onSelect,
    required this.onCopy,
    required this.onDelete,
    required this.onJoin,
    required this.onCreate,
  });

  final String? code;
  final List<String> codes;
  final bool captain;
  final bool compact;
  final ValueChanged<String> onSelect;
  final ValueChanged<String> onCopy;
  final ValueChanged<String> onDelete;
  final VoidCallback onJoin;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final title = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.key_outlined, size: 19, color: colors.primary),
        const SizedBox(width: 8),
        Text('Mã ván', style: Theme.of(context).textTheme.titleMedium),
      ],
    );
    final action = FilledButton.icon(
      onPressed: captain ? onCreate : onJoin,
      icon: Icon(captain ? Icons.add_rounded : Icons.login_rounded, size: 19),
      label: Text(captain ? 'Tạo ván mới' : 'Nhập mã ván'),
    );
    final code = this.code;
    if (code == null) {
      return Surface(
        padding: compact ? 12 : 20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [title, const SizedBox(height: 12), action],
        ),
      );
    }

    final copy = IconButton(
      onPressed: () => onCopy(code),
      tooltip: 'Sao chép mã',
      color: colors.onSurfaceVariant,
      icon: const Icon(Icons.copy_outlined, size: 18),
    );
    final delete = IconButton(
      onPressed: () => onDelete(code),
      tooltip: 'Xóa ván đã lưu',
      color: colors.onSurfaceVariant,
      icon: const Icon(Icons.delete_outline, size: 20),
    );
    final choices = Expanded(
      child: SavedGameDropdown(
        code: code,
        codes: codes,
        compact: compact,
        onSelect: onSelect,
      ),
    );

    if (compact) {
      return Surface(
        padding: 12,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [title, action],
            ),
            const SizedBox(height: 8),
            Row(children: [choices, copy, delete]),
          ],
        ),
      );
    }

    return Surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          title,
          const SizedBox(height: 12),
          Container(
            height: 54,
            padding: const EdgeInsets.only(left: 12, right: 5),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: colors.outline),
            ),
            child: Row(
              children: [
                Expanded(
                  child: SelectableText(
                    Board.formatCode(code),
                    maxLines: 1,
                    style: TextStyle(
                      color: colors.onSurface,
                      fontSize: 22,
                      letterSpacing: 2.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                copy,
              ],
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Ván đã lưu',
            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 13),
          ),
          const SizedBox(height: 6),
          Row(children: [choices, delete]),
          const SizedBox(height: 13),
          action,
        ],
      ),
    );
  }
}
