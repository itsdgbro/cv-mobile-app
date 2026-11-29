import 'package:flutter/material.dart';

import '../widgets/game_selection_content.dart';
import '../widgets/game_selection_data.dart';
import '../widgets/game_selection_filter_dialog.dart';
import '../widgets/game_selection_header.dart';
import 'game_result_screen.dart';

class GameSelectionScreen extends StatefulWidget {
  const GameSelectionScreen({super.key});

  @override
  State<GameSelectionScreen> createState() => _GameSelectionScreenState();
}

class _GameSelectionScreenState extends State<GameSelectionScreen> {
  int _page = 0;
  int _subject = 0;
  int _level = 0;
  int _filterLevel = 0;
  final Set<String> _subjects = {'English'};

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width > size.height;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final selectionContent = GameSelectionContent(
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
      onGameSelected: (game) => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => GameResultScreen(game: game, level: _level),
        ),
      ),
    );
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            _page == 1
                ? 'assets/images/Background5.png'
                : 'assets/images/background3.png',
            fit: BoxFit.cover,
          ),
          if (_page != 1) ...[
            Positioned(
              left: 20,
              bottom: bottomInset,
              child: IgnorePointer(
                child: Image.asset(
                  'assets/images/champ.png',
                  width: wide ? 68 : 100,
                ),
              ),
            ),
            Positioned(
              right: 12,
              bottom: bottomInset,
              child: IgnorePointer(
                child: Image.asset(
                  'assets/images/family.png',
                  width: wide ? 114 : 170,
                ),
              ),
            ),
          ],
          SafeArea(
            child: Column(
              children: [
                GameSelectionHeader(
                  onBack: () {
                    if (_page == 0) {
                      Navigator.of(context).maybePop();
                    } else {
                      setState(() => _page--);
                    }
                  },
                  showLogo: _page != 1,
                  showFilter: _page >= 2,
                  onMenu: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ChimpVine games')),
                  ),
                  onFilter: _showFilters,
                ),
                if (_page == 0) const SizedBox(height: 22),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    _page == 0
                        ? 'Choose Subjects'
                        : _page == 1
                        ? 'Choose Level › ${GameSelectionData.subjects[_subject]}'
                        : 'Fun Games › Level $_level › ${GameSelectionData.subjects[_subject]}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: _page == 1 ? 22 : 18,
                      shadows: const [
                        Shadow(
                          color: Colors.black54,
                          offset: Offset(1, 1),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: _page == 1
                      ? Padding(
                          padding: EdgeInsets.fromLTRB(
                            18,
                            wide ? 4 : 14,
                            18,
                            4,
                          ),
                          child: selectionContent,
                        )
                      : SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(
                            18,
                            14,
                            18,
                            wide ? 24 : 72,
                          ),
                          child: selectionContent,
                        ),
                ),
                if (_page != 1)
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
        ],
      ),
    );
  }

  Future<void> _showFilters() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => GameSelectionFilterDialog(
        initialLevel: _filterLevel,
        initialSubjects: _subjects,
        onConfirm: (level, subjects) {
          setState(() {
            _level = level;
            _filterLevel = level;
            _subjects
              ..clear()
              ..addAll(subjects);
          });
          Navigator.pop(dialogContext);
        },
      ),
    );
  }
}
