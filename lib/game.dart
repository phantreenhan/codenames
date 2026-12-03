import 'game/board.dart';
import 'game/faction.dart';

export 'game/board.dart';
export 'game/faction.dart';

class Game {
  Game(this.board) : turn = board.startingTeam;

  factory Game.restore(Board board, Map<String, Object?> data) {
    final game = Game(board);
    final turn = data['turn'];
    if (turn == Faction.red.name || turn == Faction.blue.name) {
      game.turn = turn == Faction.red.name ? Faction.red : Faction.blue;
    }
    final turnNumber = data['turnNumber'];
    if (turnNumber is int && turnNumber >= 1) game.turnNumber = turnNumber;
    final revealed = data['revealed'];
    if (revealed is List) {
      game._revealed.addAll(
        revealed.whereType<int>().where((i) => i >= 0 && i < Board.size),
      );
    }
    return game;
  }

  final Board board;
  final Set<int> _revealed = {};
  Faction turn;
  int turnNumber = 1;

  int get revealedCount => _revealed.length;
  bool isRevealed(int index) => _revealed.contains(index);
  int factionRevealOrder(int index) => _revealed
      .takeWhile((card) => card != index)
      .where((card) => board.factions[card] == board.factions[index])
      .length;
  int total(Faction faction) =>
      board.factions.where((f) => f == faction).length;

  int remaining(Faction faction) =>
      total(faction) -
      _revealed.where((i) => board.factions[i] == faction).length;

  Faction? get winner {
    if (remaining(Faction.trap) == 0) return turn.opponent;
    if (remaining(Faction.red) == 0) return Faction.red;
    if (remaining(Faction.blue) == 0) return Faction.blue;
    return null;
  }

  void reveal(int index) {
    RangeError.checkValidIndex(index, board.factions);
    if (winner != null || !_revealed.add(index)) return;
    final faction = board.factions[index];
    if (faction != turn && winner == null) endTurn();
  }

  void endTurn() {
    if (winner == null) {
      turn = turn.opponent;
      turnNumber++;
    }
  }

  Map<String, Object?> toJson() => {
    'turn': turn.name,
    'turnNumber': turnNumber,
    'revealed': _revealed.toList(),
  };
}
