import 'package:flutter/material.dart';

import '../../game.dart';

class SavedGameDropdown extends StatelessWidget {
  const SavedGameDropdown({
    super.key,
    required this.code,
    required this.codes,
    required this.compact,
    required this.onSelect,
  });

  final String code;
  final List<String> codes;
  final bool compact;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      label: 'Ván đã lưu',
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: colors.outline),
          borderRadius: BorderRadius.circular(9),
          color: compact ? theme.scaffoldBackgroundColor : null,
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: codes.contains(code) ? code : null,
            isExpanded: true,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            borderRadius: BorderRadius.circular(9),
            dropdownColor: colors.surface,
            menuMaxHeight: 300,
            icon: Icon(
              Icons.expand_more_rounded,
              size: 21,
              color: colors.onSurfaceVariant,
            ),
            items: [
              for (final savedCode in codes)
                DropdownMenuItem(
                  value: savedCode,
                  child: Text(Board.formatCode(savedCode)),
                ),
            ],
            onChanged: (savedCode) {
              if (savedCode != null && savedCode != code) onSelect(savedCode);
            },
          ),
        ),
      ),
    );
  }
}
