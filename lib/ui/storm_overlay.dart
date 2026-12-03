import 'package:flutter/material.dart';

class StormOverlay extends StatefulWidget {
  const StormOverlay({super.key, required this.onFinished});

  final VoidCallback onFinished;

  @override
  State<StormOverlay> createState() => _StormOverlayState();
}

class _StormOverlayState extends State<StormOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animation;

  @override
  void initState() {
    super.initState();
    _animation =
        AnimationController(vsync: this, duration: const Duration(seconds: 8))
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed) widget.onFinished();
          });
    _animation.forward();
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: CustomPaint(painter: _StormPainter(_animation)),
    ),
  );
}

class _StormPainter extends CustomPainter {
  _StormPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    final progress = animation.value;
    final fade = ((1 - progress) * 12).clamp(0.0, 1.0);
    final elapsed = progress * 8;
    const flashTimes = [0.18, 0.66, 1.7, 2.3, 3.85, 4.4, 6.0, 6.75];
    var flash = 0.0;
    for (final time in flashTimes) {
      flash += (1 - (elapsed - time).abs() / 0.19).clamp(0.0, 1.0);
    }
    canvas.drawColor(
      const Color(0xff0f172a).withValues(alpha: 0.42 * fade),
      BlendMode.srcOver,
    );
    canvas.drawColor(
      const Color(0xffdbeafe).withValues(alpha: 0.24 * flash),
      BlendMode.srcOver,
    );

    final rain = Paint()..strokeWidth = 1.4;
    for (var i = 0; i < 96; i++) {
      final speed = 1.4 + (i % 7) * 0.15;
      final x = ((i * 0.618 - elapsed * speed * 0.08) % 1) * size.width;
      final y =
          ((i * 0.173 + elapsed * speed * 0.42) % 1) * (size.height + 36) - 36;
      rain.color = const Color(
        0xffbfdbfe,
      ).withValues(alpha: (0.18 + (i % 5) * 0.06) * fade);
      canvas.drawLine(Offset(x, y), Offset(x - 9, y + 30), rain);
    }
  }

  @override
  bool shouldRepaint(_StormPainter oldDelegate) =>
      oldDelegate.animation != animation;
}
