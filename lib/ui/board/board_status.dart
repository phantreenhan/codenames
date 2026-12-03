import 'package:flutter/material.dart';

import '../../game.dart';
import 'faction_style.dart';

class BoardStatus extends StatelessWidget {
  const BoardStatus({
    super.key,
    required this.game,
    required this.captain,
    required this.winner,
    required this.onEndTurn,
  });

  final Game game;
  final bool captain;
  final Faction? winner;
  final VoidCallback onEndTurn;

  @override
  Widget build(BuildContext context) {
    final winner = this.winner;
    final turn = winner ?? game.turn;
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant;
    return Wrap(
      spacing: 14,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              turn.style.icon,
              color: turn.signalFor(theme.brightness),
              size: 17,
            ),
            const SizedBox(width: 7),
            Text(
              winner != null
                  ? '${winner.label} thắng!'
                  : game.turnNumber == 1 &&
                        game.revealedCount == 0 &&
                        turn == game.board.startingTeam
                  ? '${turn.label} đi trước'
                  : 'Lượt ${turn.label}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        ),
        if (captain)
          Text(
            '${game.revealedCount}/25 thẻ đã lật',
            style: TextStyle(color: muted, fontSize: 13),
          )
        else if (winner == null)
          OutlinedButton.icon(
            onPressed: onEndTurn,
            icon: const Icon(Icons.swap_horiz_rounded, size: 18),
            label: const Text('Kết thúc lượt'),
          )
        else
          Text('Ván đã kết thúc', style: TextStyle(color: muted)),
      ],
    );
  }
}
