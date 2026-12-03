import 'package:flutter/material.dart';

import '../../game.dart';
import '../surface.dart';
import 'faction_style.dart';

class LegendPanel extends StatelessWidget {
  const LegendPanel({super.key, required this.game});

  final Game game;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Phe trên bàn', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 5),
          Text(
            'Số thẻ chưa lật',
            style: TextStyle(color: colors.onSurfaceVariant, fontSize: 14),
          ),
          const SizedBox(height: 11),
          for (final faction in Faction.values)
            Padding(
              padding: const EdgeInsets.only(top: 11),
              child: Row(
                children: [
                  Container(
                    width: 28,
                    height: 27,
                    decoration: BoxDecoration(
                      color: faction
                          .signalFor(theme.brightness)
                          .withValues(alpha: 0.13),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      faction.style.icon,
                      size: 15,
                      color: faction.signalFor(theme.brightness),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(faction.label)),
                  Text(
                    '${game.remaining(faction)}',
                    style: TextStyle(
                      color: colors.onSurface,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
