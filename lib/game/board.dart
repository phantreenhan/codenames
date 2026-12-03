import 'dart:math';

import 'faction.dart';
import 'word_bank.dart';

class Board {
  Board.fromCode(this.code) {
    final random = _BoardRandom(code);
    startingTeam = random.next(2) == 0 ? Faction.red : Faction.blue;
    final shuffledWords = [...vietnameseWords];
    random.shuffle(shuffledWords);
    words = List.unmodifiable(shuffledWords.take(size));
    final shuffledFactions = [
      ...List.filled(9, startingTeam),
      ...List.filled(8, startingTeam.opponent),
      ...List.filled(7, Faction.neutral),
      Faction.trap,
    ];
    random.shuffle(shuffledFactions);
    factions = List.unmodifiable(shuffledFactions);
  }

  static const size = 25;
  static const _codeAlphabet = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';
  static final _codePattern = RegExp(
    '^A[$_codeAlphabet]{7}'
    r'$',
  );

  final String code;
  late final Faction startingTeam;
  late final List<String> words;
  late final List<Faction> factions;

  int portraitIndex(Faction faction, int revealOrder, int count) {
    final indices = List.generate(count, (i) => i);
    _BoardRandom('$code:${faction.name}').shuffle(indices);
    return indices[revealOrder % count];
  }

  static String? parseCode(String input) {
    final code = input.toUpperCase().replaceAll(RegExp(r'[-\s]'), '');
    return _codePattern.hasMatch(code) ? code : null;
  }

  static String formatCode(String code) =>
      '${code.substring(0, 4)}-${code.substring(4)}';

  static String generateCode() {
    final random = Random.secure();
    final suffix = List.generate(
      7,
      (_) => _codeAlphabet[random.nextInt(_codeAlphabet.length)],
    ).join();
    return 'A$suffix';
  }
}

// Keep the seed and shuffle stable across Dart VM, JavaScript and Wasm.
class _BoardRandom {
  _BoardRandom(String code)
    : _state = code.codeUnits.fold(
        1,
        (seed, unit) => (seed * 131 + unit) % _modulus,
      );

  static const _modulus = 2147483647;
  int _state;

  int next(int range) {
    _state = (_state * 48271) % _modulus;
    return _state % range;
  }

  void shuffle<T>(List<T> values) {
    for (var index = values.length - 1; index > 0; index--) {
      final other = next(index + 1);
      final value = values[index];
      values[index] = values[other];
      values[other] = value;
    }
  }
}
