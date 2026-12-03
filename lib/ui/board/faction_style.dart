import 'package:flutter/material.dart';

import '../../game.dart';

typedef FactionStyle = ({Color face, Color ink, Color signal, IconData icon});

extension FactionVisuals on Faction {
  Color signalFor(Brightness brightness) => switch (brightness) {
    Brightness.dark => style.signal,
    Brightness.light =>
      this == Faction.neutral ? const Color(0xff475569) : style.face,
  };

  FactionStyle get style => switch (this) {
    Faction.red => (
      face: const Color(0xffe11d48),
      ink: Colors.white,
      signal: const Color(0xffff8793),
      icon: Icons.change_history_rounded,
    ),
    Faction.blue => (
      face: const Color(0xff2563eb),
      ink: Colors.white,
      signal: const Color(0xffa0bdff),
      icon: Icons.circle_outlined,
    ),
    Faction.neutral => (
      face: const Color(0xffe8d4b0),
      ink: const Color(0xff0f172a),
      signal: const Color(0xffe8d4b0),
      icon: Icons.horizontal_rule_rounded,
    ),
    Faction.trap => (
      face: const Color(0xff0f172a),
      ink: Colors.white,
      signal: const Color(0xffb6c4dd),
      icon: Icons.close_rounded,
    ),
  };
}
