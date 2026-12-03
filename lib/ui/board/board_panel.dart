import 'package:flutter/material.dart';

import '../../game.dart';
import '../surface.dart';
import 'board_status.dart';
import 'word_card.dart';

class BoardPanel extends StatelessWidget {
  const BoardPanel({
    super.key,
    required this.game,
    required this.captain,
    required this.onReveal,
    required this.onEndTurn,
  });

  final Game game;
  final bool captain;
  final ValueChanged<int> onReveal;
  final VoidCallback onEndTurn;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 510;
        final padding = compact ? 10.0 : 18.0;
        final gap = compact ? 6.0 : 10.0;
        final cardWidth =
            (constraints.maxWidth - 2 * (padding + 1) - 4 * gap) / 5;
        final cardHeight = compact
            ? (cardWidth * 1.18).clamp(64.0, 82.0)
            : (cardWidth * 0.53).clamp(78.0, 110.0);
        final winner = game.winner;
        return Surface(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      captain ? 'Keycard' : 'Bàn từ khóa',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  if (captain)
                    const _BoardBadge(
                      icon: Icons.visibility_outlined,
                      label: 'Chỉ Captain',
                    )
                  else
                    const _BoardBadge(
                      icon: Icons.grid_view_rounded,
                      label: '5 × 5',
                    ),
                ],
              ),
              SizedBox(height: compact ? 12 : 17),
              for (var row = 0; row < 5; row++) ...[
                if (row > 0) SizedBox(height: gap),
                Row(
                  children: [
                    for (var col = 0; col < 5; col++) ...[
                      if (col > 0) SizedBox(width: gap),
                      Expanded(
                        child: _buildCard(
                          row * 5 + col,
                          compact,
                          cardHeight,
                          winner != null,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
              SizedBox(height: compact ? 14 : 19),
              Divider(color: colors.outline, height: 1),
              SizedBox(height: compact ? 12 : 15),
              BoardStatus(
                game: game,
                captain: captain,
                winner: winner,
                onEndTurn: onEndTurn,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCard(int index, bool compact, double height, bool finished) {
    final revealed = game.isRevealed(index);
    final faction = captain || revealed ? game.board.factions[index] : null;
    return WordCard(
      key: ValueKey('${game.board.code}-$index'),
      word: game.board.words[index],
      faction: faction,
      compact: compact,
      height: height,
      revealed: revealed,
      board: game.board,
      portraitIndex: revealed ? game.factionRevealOrder(index) : 0,
      onTap: captain || revealed || finished ? null : () => onReveal(index),
    );
  }
}

class _BoardBadge extends StatelessWidget {
  const _BoardBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: colors.outline),
        color: theme.scaffoldBackgroundColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        child: Row(
          children: [
            Icon(icon, size: 14, color: colors.onSurfaceVariant),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(color: colors.onSurfaceVariant, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
