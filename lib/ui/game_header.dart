import 'package:flutter/material.dart';

class GameHeader extends StatelessWidget {
  const GameHeader({
    super.key,
    required this.gutter,
    required this.contentWidth,
    required this.onHelp,
    required this.onToggleTheme,
  });

  final double gutter;
  final double contentWidth;
  final VoidCallback onHelp;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final compact = MediaQuery.sizeOf(context).width < 360;
    return Container(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(bottom: BorderSide(color: theme.colorScheme.outline)),
      ),
      padding: EdgeInsets.symmetric(horizontal: gutter),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: contentWidth),
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                const Expanded(child: _Brand()),
                IconButton.outlined(
                  tooltip: dark
                      ? 'Chuyển sang chế độ sáng'
                      : 'Chuyển sang chế độ tối',
                  onPressed: onToggleTheme,
                  icon: Icon(
                    dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
                if (compact)
                  IconButton.outlined(
                    onPressed: onHelp,
                    tooltip: 'Cách chơi',
                    icon: const Icon(Icons.help_outline_rounded, size: 20),
                  )
                else
                  OutlinedButton.icon(
                    onPressed: onHelp,
                    icon: const Icon(Icons.help_outline_rounded, size: 17),
                    label: const Text('Cách chơi'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: Color(0xffff8568),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          child: SizedBox.square(
            dimension: 37,
            child: Icon(
              Icons.grid_view_rounded,
              color: Color(0xff321b15),
              size: 23,
            ),
          ),
        ),
        SizedBox(width: 10),
        Flexible(
          child: Text(
            'Mật Từ',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            ),
          ),
        ),
      ],
    );
  }
}

class GameBackdrop extends CustomPainter {
  const GameBackdrop({required this.background, required this.accent});

  final Color background;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final gradient = RadialGradient(
      center: const Alignment(0.58, -1),
      radius: 0.8,
      colors: [accent.withValues(alpha: 0.10), background],
    );
    canvas.drawRect(bounds, Paint()..shader = gradient.createShader(bounds));
    final dots = Paint();
    for (var y = 10.0; y < 175; y += 15) {
      for (var x = 10.0; x < size.width; x += 15) {
        final position = (x / size.width - 0.15).clamp(0.0, 1.0);
        dots.color = accent.withValues(alpha: 0.23 * position * (1 - y / 180));
        canvas.drawCircle(Offset(x, y), 0.8, dots);
      }
    }
  }

  @override
  bool shouldRepaint(GameBackdrop oldDelegate) =>
      oldDelegate.background != background || oldDelegate.accent != accent;
}
