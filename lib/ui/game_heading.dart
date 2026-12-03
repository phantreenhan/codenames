import 'package:flutter/material.dart';

import 'controls/mode_switch.dart';

class GameHeading extends StatelessWidget {
  const GameHeading({
    super.key,
    required this.stacked,
    required this.captain,
    required this.onModeChange,
  });

  final bool stacked;
  final bool captain;
  final ValueChanged<bool> onModeChange;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final title = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bàn giải mã',
          style: TextStyle(
            color: colors.onSurface,
            height: 1.07,
            letterSpacing: -0.5,
            fontSize: stacked ? 26 : 32,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          captain
              ? 'Xem phe của từng thẻ để dẫn đội của bạn.'
              : 'Chọn ván bằng mã rồi lật thẻ theo gợi ý của Captain.',
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontSize: 15,
            height: 1.4,
          ),
        ),
      ],
    );
    final mode = ModeSwitch(captain: captain, onChange: onModeChange);
    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [title, const SizedBox(height: 12), mode],
      );
    }
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(child: title),
        const SizedBox(width: 16),
        mode,
      ],
    );
  }
}
