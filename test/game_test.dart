import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:mat_tu/game.dart';
import 'package:mat_tu/game/word_bank.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadVietnameseWords);
  test('portrait orders are shuffled per board and use each image once', () {
    final board = Board.fromCode('A2KM4THQ');
    final other = Board.fromCode('A2KM4THR');
    for (final faction in [Faction.red, Faction.blue, Faction.neutral]) {
      final count = faction == Faction.neutral ? 8 : 9;
      List<int> order(Board source) =>
          List.generate(count, (i) => source.portraitIndex(faction, i, count));
      expect(order(board).toSet(), hasLength(count));
      expect(order(Board.fromCode(board.code)), order(board));
      expect(order(other), isNot(order(board)));
    }
  });

  for (final faction in [Faction.red, Faction.blue]) {
    test(
      '${faction.label} portraits follow reveal order after restoring a game',
      () {
        final board = Board.fromCode('A2KM4THQ');
        final game = Game(board);
        final teamCards = List.generate(
          Board.size,
          (i) => i,
        ).reversed.where((i) => board.factions[i] == faction).take(7).toList();
        for (final card in teamCards) {
          game.reveal(card);
        }
        final restored = Game.restore(board, game.toJson());
        expect(
          teamCards.map(restored.factionRevealOrder),
          orderedEquals(List.generate(7, (i) => i)),
        );
      },
    );
  }

  test('a shared code reproduces the same Vietnamese grid and keycard', () {
    final code = Board.parseCode(' a2km-4thq ')!;
    final captain = Board.fromCode(code);
    final player = Board.fromCode(Board.parseCode(Board.formatCode(code))!);

    expect(Board.parseCode('A10O-####'), isNull);
    expect(captain.words.toSet(), hasLength(25));
    expect(captain.words.take(5), [
      'Bữa trưa',
      'Buôn Ma Thuột',
      'Albert Einstein',
      'Mặt trăng',
      'Cơm tấm',
    ]);
    expect(player.words, captain.words);
    expect(player.factions, captain.factions);
    expect(player.startingTeam, captain.startingTeam);
    expect(
      captain.factions.where((f) => f == captain.startingTeam),
      hasLength(9),
    );
    expect(
      captain.factions.where((f) => f == captain.startingTeam.opponent),
      hasLength(8),
    );
    expect(captain.factions.where((f) => f == Faction.neutral), hasLength(7));
    expect(captain.factions.where((f) => f == Faction.trap), hasLength(1));
  });

  test(
    'an imported board retains turned cards and the current turn locally',
    () {
      final game = Game(Board.fromCode('A2KM4THQ'));
      final neutralIndex = game.board.factions.indexOf(Faction.neutral);
      game.reveal(neutralIndex);
      final saved =
          jsonDecode(jsonEncode(game.toJson())) as Map<String, Object?>;
      final restored = Game.restore(Board.fromCode(game.board.code), saved);

      expect(restored.isRevealed(neutralIndex), isTrue);
      expect(restored.remaining(Faction.neutral), 6);
      expect(restored.turn, restored.board.startingTeam.opponent);
      expect(restored.turnNumber, 2);
      restored.reveal(neutralIndex);
      expect(restored.turn, game.turn);
    },
  );

  test('both finishing a faction and flipping the trap settle the winner', () {
    final board = Board.fromCode('A2KM4THQ');
    final winByCards = Game(board);
    for (var index = 0; index < Board.size; index++) {
      if (board.factions[index] == board.startingTeam) winByCards.reveal(index);
    }
    expect(winByCards.winner, board.startingTeam);

    final winByTrap = Game(board);
    winByTrap.reveal(board.factions.indexOf(Faction.trap));
    expect(winByTrap.winner, board.startingTeam.opponent);
    winByTrap.endTurn();
    winByTrap.reveal(board.factions.indexOf(board.startingTeam));
    expect(winByTrap.winner, board.startingTeam.opponent);
    expect(winByTrap.revealedCount, 1);
  });
}
