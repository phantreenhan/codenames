import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mat_tu/game.dart';
import 'package:mat_tu/game/word_bank.dart';
import 'package:mat_tu/ui/board/board_panel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadVietnameseWords);
  for (final captain in [false, true]) {
    testWidgets(
      'revealed cards hide words and show team portraits in ${captain ? 'Captain' : 'Player'} mode',
      (tester) async {
        final game = Game(Board.fromCode('A2KM4THQ'));
        final positions = {
          for (final faction in Faction.values)
            faction: game.board.factions.indexOf(faction),
        };

        Future<void> showBoard() => tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: SingleChildScrollView(
                child: BoardPanel(
                  game: game,
                  captain: captain,
                  onReveal: game.reveal,
                  onEndTurn: game.endTurn,
                ),
              ),
            ),
          ),
        );

        await showBoard();
        expect(find.byType(Image), findsNothing);
        for (final index in positions.values) {
          expect(find.text(game.board.words[index]), findsOneWidget);
          game.reveal(index);
        }
        await showBoard();
        await tester.pumpAndSettle();

        for (final index in positions.values) {
          expect(find.text(game.board.words[index]), findsNothing);
        }
        final portraits = tester
            .widgetList<Image>(find.byType(Image))
            .map((image) => (image.image as AssetImage).assetName);
        String pathFor(Faction faction, int count) {
          final number = game.board.portraitIndex(faction, 0, count) + 1;
          final suffix = number == 1 && faction != Faction.neutral
              ? ''
              : '-$number';
          return 'assets/teams/${faction.name}/portrait$suffix.png';
        }

        expect(
          portraits,
          unorderedEquals([
            pathFor(Faction.red, 9),
            pathFor(Faction.blue, 9),
            'assets/teams/death/portrait.png',
            pathFor(Faction.neutral, 8),
          ]),
        );
      },
    );
  }
}
