import 'package:flutter/material.dart';

import '../game.dart';
import '../game/game_session.dart';
import 'board/board_panel.dart';
import 'board/empty_board.dart';
import 'board/legend_panel.dart';
import 'controls/game_controls.dart';
import 'controls/help_dialog.dart';
import 'controls/join_dialog.dart';
import 'game_feedback.dart';
import 'game_layout.dart';
import 'storm_overlay.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key, required this.onToggleTheme});

  final VoidCallback onToggleTheme;

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  late final GameSession _session;
  bool _showStorm = false;

  void _reveal(int index) {
    if (_session.reveal(index) && !MediaQuery.disableAnimationsOf(context)) {
      setState(() => _showStorm = true);
    }
  }

  @override
  void initState() {
    super.initState();
    _session = GameSession();
  }

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  Future<void> _join() async {
    final code = await showDialog<String>(
      context: context,
      builder: (context) => const JoinDialog(),
    );
    if (!mounted || code == null) return;
    _session.join(code);
    showGameMessage(context, 'Đã mở ván ${Board.formatCode(code)}');
  }

  void _create() {
    final code = _session.create();
    showGameMessage(context, 'Đã tạo ván ${Board.formatCode(code)}');
  }

  Future<void> _delete(String code) async {
    final label = Board.formatCode(code);
    final confirmed = await confirmDeleteGame(context, label);
    if (!mounted || !confirmed) return;
    final deleted = _session.delete(code);
    showGameMessage(
      context,
      deleted ? 'Đã xóa ván $label' : 'Không thể xóa ván $label',
    );
  }

  Future<void> _showHelp() => showDialog<void>(
    context: context,
    builder: (context) => const HelpDialog(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          ListenableBuilder(
            listenable: _session,
            builder: (context, child) => LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth;
                final game = _session.game;
                return GameLayout(
                  width: width,
                  captain: _session.captain,
                  onModeChange: _session.setCaptain,
                  onHelp: _showHelp,
                  onToggleTheme: widget.onToggleTheme,
                  board: game == null
                      ? EmptyBoard(captain: _session.captain)
                      : BoardPanel(
                          game: game,
                          captain: _session.captain,
                          onReveal: _reveal,
                          onEndTurn: _session.endTurn,
                        ),
                  controls: GameControls(
                    code: _session.code,
                    codes: _session.savedCodes,
                    captain: _session.captain,
                    compact: width < 530,
                    onSelect: _session.select,
                    onCopy: (code) =>
                        copyGameCode(context, Board.formatCode(code)),
                    onDelete: _delete,
                    onJoin: _join,
                    onCreate: _create,
                  ),
                  legend: game == null ? null : LegendPanel(game: game),
                );
              },
            ),
          ),
          if (_showStorm)
            StormOverlay(onFinished: () => setState(() => _showStorm = false)),
        ],
      ),
    );
  }
}
