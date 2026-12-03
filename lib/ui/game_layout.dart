import 'package:flutter/material.dart';

import 'game_header.dart';
import 'game_heading.dart';

class GameLayout extends StatelessWidget {
  const GameLayout({
    super.key,
    required this.width,
    required this.captain,
    required this.onModeChange,
    required this.onHelp,
    required this.onToggleTheme,
    required this.board,
    required this.controls,
    required this.legend,
  });

  static const _contentWidth = 1440.0;

  final double width;
  final bool captain;
  final ValueChanged<bool> onModeChange;
  final VoidCallback onHelp;
  final VoidCallback onToggleTheme;
  final Widget board;
  final Widget controls;
  final Widget? legend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gutter = width < 530 ? 12.0 : 24.0;
    final wide = width >= 960;
    final stackedHeading = width < 670;
    return SingleChildScrollView(
      child: Stack(
        children: [
          Positioned(
            top: 66,
            left: 0,
            right: 0,
            height: 300,
            child: IgnorePointer(
              child: CustomPaint(
                painter: GameBackdrop(
                  background: theme.scaffoldBackgroundColor,
                  accent: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
          Column(
            children: [
              GameHeader(
                gutter: gutter,
                contentWidth: _contentWidth,
                onHelp: onHelp,
                onToggleTheme: onToggleTheme,
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  gutter,
                  stackedHeading ? 18 : 22,
                  gutter,
                  32,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _contentWidth),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        GameHeading(
                          stacked: stackedHeading,
                          captain: captain,
                          onModeChange: onModeChange,
                        ),
                        SizedBox(height: stackedHeading ? 14 : 18),
                        if (wide)
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: board),
                              const SizedBox(width: 16),
                              SizedBox(
                                width: 268,
                                child: Column(
                                  children: [
                                    controls,
                                    if (legend case final panel?) ...[
                                      const SizedBox(height: 16),
                                      panel,
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          )
                        else ...[
                          controls,
                          const SizedBox(height: 14),
                          board,
                          if (legend case final panel?) ...[
                            const SizedBox(height: 14),
                            panel,
                          ],
                        ],
                        const SizedBox(height: 19),
                        const _LocalStatus(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LocalStatus extends StatelessWidget {
  const _LocalStatus();

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      children: [
        Icon(Icons.save_outlined, color: muted, size: 15),
        const SizedBox(width: 7),
        Flexible(
          child: Text(
            'Ván chơi được lưu trong trình duyệt này',
            style: TextStyle(fontSize: 13, color: muted),
          ),
        ),
      ],
    );
  }
}
