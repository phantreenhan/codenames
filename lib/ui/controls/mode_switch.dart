import 'package:flutter/material.dart';

class ModeSwitch extends StatelessWidget {
  const ModeSwitch({super.key, required this.captain, required this.onChange});

  final bool captain;
  final ValueChanged<bool> onChange;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.centerLeft,
      widthFactor: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          border: Border.all(color: colors.outline),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _option(
                colors: colors,
                title: 'Captain',
                icon: Icons.shield_outlined,
                selected: captain,
                mode: true,
              ),
              const SizedBox(width: 4),
              _option(
                colors: colors,
                title: 'Người chơi',
                icon: Icons.groups_outlined,
                selected: !captain,
                mode: false,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _option({
    required ColorScheme colors,
    required String title,
    required IconData icon,
    required bool selected,
    required bool mode,
  }) {
    return Semantics(
      selected: selected,
      child: TextButton.icon(
        onPressed: () => onChange(mode),
        style: TextButton.styleFrom(
          foregroundColor: selected
              ? colors.onSecondaryContainer
              : colors.onSurfaceVariant,
          backgroundColor: selected
              ? colors.secondaryContainer
              : Colors.transparent,
          minimumSize: const Size(100, 39),
          padding: const EdgeInsets.symmetric(horizontal: 13),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        icon: Icon(
          icon,
          size: 18,
          color: selected ? colors.primary : colors.onSurfaceVariant,
        ),
        label: Text(
          title,
          style: TextStyle(
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
