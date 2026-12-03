import 'dart:async';

import 'package:flutter/foundation.dart';

import '../game.dart';
import '../storage/game_store.dart';

class GameSession extends ChangeNotifier {
  GameSession() {
    _captain = !_store.playerMode;
    _game = _loadSavedGame(_store.selectedCode);
    if (_game == null && !_store.hasStarted) _game = _createGame();
    _storageSubscription = _store.gameChanges.listen((changedCode) {
      final activeCode = code;
      if (activeCode == null || changedCode == activeCode) {
        _game = _loadSavedGame(activeCode);
      }
      notifyListeners();
    });
  }

  final GameStore _store = GameStore();
  late final StreamSubscription<String?> _storageSubscription;
  Game? _game;
  late bool _captain;

  Game? get game => _game;
  bool get captain => _captain;
  String? get code => _game?.board.code;
  List<String> get savedCodes => _store.codes.reversed.toList();

  void select(String code) {
    final game = _store.load(code);
    if (game != null) _selectGame(game);
  }

  void join(String code) {
    final saved = _store.load(code);
    final game = saved ?? Game(Board.fromCode(code));
    if (saved == null) _store.save(game);
    _selectGame(game);
  }

  void _selectGame(Game game) {
    _game = game;
    _store.selectedCode = game.board.code;
    notifyListeners();
  }

  bool delete(String code) {
    if (!_store.delete(code)) return false;
    if (code == this.code) {
      _game = _loadSavedGame(null);
      _store.selectedCode = this.code;
    }
    notifyListeners();
    return true;
  }

  void setCaptain(bool captain) {
    if (captain == _captain) return;
    _captain = captain;
    _store.playerMode = !captain;
    notifyListeners();
  }

  String create() {
    final game = _createGame();
    _game = game;
    notifyListeners();
    return game.board.code;
  }

  bool reveal(int index) {
    var hitTrap = false;
    _updateGame((game) {
      final wasRevealed = game.isRevealed(index);
      game.reveal(index);
      hitTrap =
          !wasRevealed &&
          game.isRevealed(index) &&
          game.board.factions[index] == Faction.trap;
    });
    return hitTrap;
  }

  void endTurn() => _updateGame((game) => game.endTurn());

  Game? _loadSavedGame(String? preferredCode) {
    if (preferredCode != null) {
      final game = _store.load(preferredCode);
      if (game != null) return game;
    }
    for (final code in savedCodes) {
      final game = _store.load(code);
      if (game != null) return game;
    }
    return null;
  }

  Game _createGame() {
    final codes = _store.codes.toSet();
    var code = Board.generateCode();
    while (codes.contains(code)) {
      code = Board.generateCode();
    }
    final game = Game(Board.fromCode(code));
    _store.save(game);
    _store.selectedCode = code;
    return game;
  }

  void _updateGame(void Function(Game) update) {
    final code = this.code;
    if (code == null) return;

    // Always start with the most recent state from other tabs.
    final game = _store.load(code);
    if (game == null) {
      _game = _loadSavedGame(null);
    } else {
      update(game);
      _store.save(game);
      _game = game;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _storageSubscription.cancel();
    super.dispose();
  }
}
