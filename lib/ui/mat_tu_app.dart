import 'package:flutter/material.dart';

import '../storage/game_store.dart';
import 'app_theme.dart';
import 'game_page.dart';

class MatTuApp extends StatefulWidget {
  const MatTuApp({super.key});

  @override
  State<MatTuApp> createState() => _MatTuAppState();
}

class _MatTuAppState extends State<MatTuApp> {
  static final _lightTheme = buildAppTheme(Brightness.light);
  static final _darkTheme = buildAppTheme(Brightness.dark);

  final _store = GameStore();
  late bool _darkMode = _store.darkTheme;

  void _toggleTheme() {
    setState(() {
      _darkMode = !_darkMode;
      _store.darkTheme = _darkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mật Từ',
      theme: _lightTheme,
      darkTheme: _darkTheme,
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: GamePage(onToggleTheme: _toggleTheme),
    );
  }
}
