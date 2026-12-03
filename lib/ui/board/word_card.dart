import 'package:flutter/material.dart';

import '../../game.dart';
import 'faction_style.dart';
import 'revealed_card_face.dart';

class WordCard extends StatelessWidget {
  const WordCard({
    super.key,
    required this.word,
    required this.faction,
    required this.compact,
    required this.height,
    required this.revealed,
    required this.portraitIndex,
    required this.board,
    required this.onTap,
  });

  final Board board;
  final String word;
  final Faction? faction;
  final bool compact;
  final double height;
  final bool revealed;
  final int portraitIndex;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final faction = this.faction;
    final style = faction?.style;
    final ink = style?.ink ?? const Color(0xff35312d);
    final inset = compact ? 7.0 : 10.0;
    final label = [
      if (!revealed) word,
      if (faction != null) faction.label,
      if (revealed) 'đã lật',
    ].join(', ');
    return Semantics(
      label: label,
      button: onTap != null,
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: style?.face ?? const Color(0xfff0e9dc),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(compact ? 7 : 9),
          side: faction == Faction.trap
              ? const BorderSide(color: Color(0xff505158))
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          excludeFromSemantics: true,
          splashFactory: NoSplash.splashFactory,
          hoverColor: const Color(0x0d000000),
          focusColor: const Color(0x24000000),
          child: SizedBox(
            height: height,
            child: revealed && faction != null
                ? RevealedCardFace(
                    faction: faction,
                    compact: compact,
                    portraitIndex: portraitIndex,
                    board: board,
                  )
                : Stack(
                    alignment: Alignment.center,
                    children: [
                      if (style != null)
                        Positioned(
                          top: inset,
                          left: inset,
                          child: Icon(
                            style.icon,
                            color: ink.withValues(alpha: 0.9),
                            size: compact ? 12 : 15,
                          ),
                        ),
                      Positioned.fill(
                        left: compact ? 4 : 9,
                        right: compact ? 4 : 9,
                        top: compact ? 16 : 8,
                        bottom: 8,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final narrow = constraints.maxWidth < 58;
                            final text = Text(
                              narrow ? word.replaceAll(' ', '\n') : word,
                              textAlign: TextAlign.center,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: ink,
                                fontSize: compact ? 13 : 20,
                                fontWeight: FontWeight.w700,
                                height: 1.1,
                              ),
                            );
                            return narrow
                                ? FittedBox(fit: BoxFit.scaleDown, child: text)
                                : Center(child: text);
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
