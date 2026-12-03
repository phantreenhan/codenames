import 'dart:convert';

import 'package:web/web.dart' as web;

import '../game.dart';

class GameStore {
  static const _prefix = 'mat-tu.games.';
  static const _selectionKey = 'mat-tu.selected';
  static const _modeKey = 'mat-tu.mode';
  static const _themeKey = 'mat-tu.theme';

  final Map<String, String> _inMemory = {};

  Stream<String?> get gameChanges => web.EventStreamProviders.storageEvent
      .forTarget(web.window)
      .where((event) => event.key?.startsWith(_prefix) ?? false)
      .map((event) => event.key?.substring(_prefix.length));

  bool get hasStarted => _read(_selectionKey) != null;
  String? get selectedCode => Board.parseCode(_read(_selectionKey) ?? '');
  set selectedCode(String? code) => _write(_selectionKey, code ?? '');

  bool get playerMode => _read(_modeKey) == 'player';
  set playerMode(bool value) => _write(_modeKey, value ? 'player' : 'captain');

  bool get darkTheme => _read(_themeKey) == 'dark';
  set darkTheme(bool value) => _write(_themeKey, value ? 'dark' : 'light');

  List<String> get codes {
    final keys = _inMemory.keys.toSet();
    try {
      final storage = web.window.localStorage;
      for (var i = 0; i < storage.length; i++) {
        final key = storage.key(i);
        if (key != null) keys.add(key);
      }
    } catch (_) {
      // Private contexts can restrict access to storage.
    }
    return [
      for (final key in keys)
        if (key.startsWith(_prefix))
          ?Board.parseCode(key.substring(_prefix.length)),
    ];
  }

  Game? load(String code) {
    final saved = _read('$_prefix$code');
    if (saved == null) return null;

    final board = Board.fromCode(code);
    try {
      final data = jsonDecode(saved);
      if (data is Map<String, Object?>) return Game.restore(board, data);
    } on FormatException {
      // Recreate the board from the code if local progress is unreadable.
    }
    return Game(board);
  }

  void save(Game game) =>
      _write('$_prefix${game.board.code}', jsonEncode(game.toJson()));

  bool delete(String code) {
    final key = '$_prefix$code';
    try {
      web.window.localStorage.removeItem(key);
    } catch (_) {
      // Storage may have been unavailable when the game was created.
      return _inMemory.remove(key) != null;
    }
    _inMemory.remove(key);
    return true;
  }

  String? _read(String key) {
    try {
      return _inMemory[key] ?? web.window.localStorage.getItem(key);
    } catch (_) {
      return _inMemory[key];
    }
  }

  void _write(String key, String value) {
    try {
      web.window.localStorage.setItem(key, value);
      _inMemory.remove(key);
    } catch (_) {
      _inMemory[key] = value;
      // Keep the current session playable when storage is unavailable.
    }
  }
}
