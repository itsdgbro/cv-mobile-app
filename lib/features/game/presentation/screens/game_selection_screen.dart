import 'package:flutter/material.dart';

import '../widgets/game_selection_data.dart';
import '../widgets/game_selection_content.dart';
import '../widgets/game_selection_header.dart';

class GameSelectionScreen extends StatefulWidget {
  const GameSelectionScreen({super.key});

  @override
  State<GameSelectionScreen> createState() => _GameSelectionScreenState();
}

class _GameSelectionScreenState extends State<GameSelectionScreen> {
  int _page = 0;
  int _subject = 0;
  int _level = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width > size.height;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Image(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Column(
              children: [
                GameSelectionHeader(
                  onBack: _page == 0 ? null : () => setState(() => _page--),
                  onMenu: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ChimpVine games')),
                  ),
                  onFilter: () => showDialog<void>(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Filter games'),
                      content: const Text('All games · Fun games · Learning'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Done'),
                        ),
                      ],
                    ),
                  ),
                ),
                Text(
                  _page == 0
                      ? 'Choose Subjects'
                      : _page == 1
                      ? 'Choose Level › ${GameSelectionData.subjects[_subject]}'
                      : 'Fun Games › Level $_level › ${GameSelectionData.subjects[_subject]}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(18, 14, 18, wide ? 24 : 72),
                    child: GameSelectionContent(
                      page: _page,
                      wide: wide,
                      selectedSubject: _subject,
                      selectedLevel: _level,
                      onSubjectSelected: (subject) => setState(() {
                        _subject = subject;
                        _page = 1;
                      }),
                      onLevelSelected: (level) => setState(() {
                        _level = level;
                        _page = 2;
                      }),
                      onGameSelected: (game) => showDialog<void>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(game),
                          content: const Text('Your game is ready!'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Let’s play'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Text(
                    '•  •  •  •',
                    style: TextStyle(color: Color(0xffffbd49), fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 2,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/champ.png',
                width: wide ? 58 : 86,
                height: wide ? 65 : 94,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/family.png',
                width: wide ? 88 : 135,
                height: wide ? 68 : 100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
