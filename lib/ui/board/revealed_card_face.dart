import 'package:flutter/material.dart';

import '../../game.dart';
import 'faction_style.dart';
import 'team_portraits.dart';

class RevealedCardFace extends StatelessWidget {
  const RevealedCardFace({
    super.key,
    required this.faction,
    required this.compact,
    required this.portraitIndex,
    required this.board,
  });

  final Board board;
  final Faction faction;
  final bool compact;
  final int portraitIndex;

  @override
  Widget build(BuildContext context) {
    final portraits = portraitsFor(faction);
    final portrait =
        portraits[board.portraitIndex(
          faction,
          portraitIndex,
          portraits.length,
        )];
    final icon = Center(
      child: Icon(
        faction.style.icon,
        size: compact ? 25 : 36,
        color: faction.style.ink,
      ),
    );
    return Padding(
      padding: EdgeInsets.all(compact ? 2 : 3),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(compact ? 5 : 6),
        child: SizedBox.expand(
          child: Image.asset(
            portrait.path,
            fit: BoxFit.cover,
            alignment: portrait.alignment,
            color: faction == Faction.trap ? null : faction.style.face,
            colorBlendMode: BlendMode.color,
            excludeFromSemantics: true,
            errorBuilder: (context, error, stackTrace) => icon,
          ),
        ),
      ),
    );
  }
}
