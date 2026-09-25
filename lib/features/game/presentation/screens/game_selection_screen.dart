import 'package:flutter/material.dart';

import '../widgets/game_selection_content.dart';
import '../widgets/game_selection_header.dart';
import '../widgets/game_selection_panel.dart';
import '../widgets/game_selection_data.dart';

class GameSelectionScreen extends StatefulWidget {
  const GameSelectionScreen({super.key});

  @override
  State<GameSelectionScreen> createState() => _GameSelectionScreenState();
}

class _GameSelectionScreenState extends State<GameSelectionScreen> {
  int _page = 0;
  int _level = 0;
  int _game = 0;

  String get _title => _page == 0 ? '' : 'Select Level';

  void _next() {
    _showGamePreview();
  }

  void _showGamePreview() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(
          Icons.celebration_rounded,
          color: Color(0xff853dd2),
          size: 42,
        ),
        title: Text(GameSelectionData.games[_game]),
        content: Text(
          '${GameSelectionData.games[_game]} · Level $_level\nYour game is ready!',
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Let’s play'),
          ),
        ],
      ),
    );
  }

  void _back() {
    if (_page > 0) setState(() => _page--);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              GameSelectionHeader(onBack: _page == 0 ? null : _back),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: GameSelectionPanel(
                      title: _title,
                      width: width,
                      showPlayButton: _page != 0,
                      onPlay: _next,
                      child: GameSelectionContent(
                        page: _page,
                        selectedGame: _game,
                        selectedLevel: _level,
                        onGameSelected: (game) => setState(() {
                          _game = game;
                          _page = 1;
                        }),
                        onLevelSelected: (level) => setState(() {
                          _level = level;
                        }),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
