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
  int _filterLevel = 0;
  final Set<String> _subjects = {'English'};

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
                  showLogo: _page != 1,
                  onMenu: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('ChimpVine games')),
                  ),
                  onFilter: _showFilters,
                ),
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
                      fontSize: _page == 1 ? 22 : 14,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(
                      18,
                      _page == 1 && wide ? 4 : 14,
                      18,
                      _page == 1 ? 4 : (wide ? 24 : 72),
                    ),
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
                      onGameSelected: (game) => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              GameResultScreen(game: game, level: _level),
                        ),
                      ),
                    ),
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

  Future<void> _showFilters() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialog) => AlertDialog(
          title: Row(
            children: [
              const Expanded(child: Text('Filter games')),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          content: SizedBox(
            width: 380,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Levels',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (var level = 0; level <= 5; level++)
                        ChoiceChip(
                          label: Text('Level $level'),
                          selected: _filterLevel == level,
                          onSelected: (_) =>
                              setDialog(() => _filterLevel = level),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Subjects',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Wrap(
                    spacing: 6,
                    children: [
                      for (final subject in [
                        'English',
                        'Science',
                        'Computer',
                        'Math',
                        'Social Studies',
                        'Mathematics',
                      ])
                        FilterChip(
                          label: Text(subject),
                          selected: _subjects.contains(subject),
                          onSelected: (value) => setDialog(() {
                            value
                                ? _subjects.add(subject)
                                : _subjects.remove(subject);
                          }),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => setDialog(() {
                _filterLevel = 0;
                _subjects
                  ..clear()
                  ..add('English');
              }),
              child: const Text('Reset'),
            ),
            FilledButton(
              onPressed: () {
                setState(() {
                  _level = _filterLevel;
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Confirm'),
            ),
          ],
        ),
      ),
    );
  }
}

class GameResultScreen extends StatefulWidget {
  const GameResultScreen({
    super.key,
    required this.game,
    required this.level,
    this.failed = false,
  });
  final String game;
  final int level;
  final bool failed;

  @override
  State<GameResultScreen> createState() => _GameResultScreenState();
}

class _GameResultScreenState extends State<GameResultScreen> {
  late bool failed = widget.failed;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height;
    final panelWidth = (landscape ? size.height * .53 : size.width * .72)
        .clamp(168.0, 300.0);
    final panelHeight = landscape ? 184.0 : 208.0;
    final accent = failed ? const Color(0xfffb3e48) : const Color(0xff9d39e8);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const Image(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Back',
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(
                        Icons.arrow_back_rounded,
                        color: Colors.white,
                      ),
                    ),
                    Image.asset(
                      'assets/images/chimpvine_logo.png',
                      width: 132,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: 2,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/champ.png',
                width: landscape ? 74 : 92,
                height: landscape ? 92 : 114,
                fit: BoxFit.contain,
                alignment: Alignment.bottomLeft,
              ),
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: IgnorePointer(
              child: Image.asset(
                'assets/images/family.png',
                width: landscape ? size.width * .22 : size.width * .36,
                height: landscape ? size.height * .33 : size.height * .19,
                fit: BoxFit.contain,
                alignment: Alignment.bottomRight,
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: panelWidth,
              height: panelHeight,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  Positioned(
                    top: 22,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: accent, width: 2.5),
                        borderRadius: BorderRadius.circular(5),
                        boxShadow: const [
                          BoxShadow(color: Color(0x667021a0), blurRadius: 5),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(8, 36, 8, 6),
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'XP Points',
                                    style: TextStyle(
                                      color: accent.withValues(alpha: .55),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 10,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Container(
                                    width: 88,
                                    height: 21,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffc9a9fa),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Text(
                                      failed ? '0' : '100',
                                      style: const TextStyle(
                                        color: Color(0xff8139d7),
                                        fontWeight: FontWeight.w900,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'REWARD',
                                    style: TextStyle(
                                      color: accent.withValues(alpha: .55),
                                      fontSize: 9,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 1),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/coin_img.png',
                                        width: 25,
                                        height: 19,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        failed ? '0' : '200',
                                        style: const TextStyle(
                                          color: Color(0xff2384ec),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: 120,
                                height: 48,
                                child: FilledButton(
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xff56df00),
                                    foregroundColor: Colors.white,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 22,
                                    ),
                                    minimumSize: const Size(120, 48),
                                    textStyle: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  onPressed: () => failed
                                      ? setState(() => failed = false)
                                      : Navigator.pop(context),
                                  child: Text(failed ? 'TRY AGAIN' : 'OK'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    child: Image.asset(
                      failed
                          ? 'assets/images/star_ing (1).png'
                          : 'assets/images/star_ing.png',
                      width: 96,
                      height: 48,
                      fit: BoxFit.contain,
                    ),
                  ),
                  Positioned(
                    top: 28,
                    left: 8,
                    right: 8,
                    child: _ResultRibbon(
                      color: accent,
                      level: widget.level,
                      failed: failed,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultRibbon extends StatelessWidget {
  const _ResultRibbon({
    required this.color,
    required this.level,
    required this.failed,
  });

  final Color color;
  final int level;
  final bool failed;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 42,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 8,
          child: CustomPaint(
            painter: _RibbonTailPainter(color),
            child: const SizedBox(height: 32),
          ),
        ),
        Positioned(
          left: 18,
          right: 18,
          top: 0,
          bottom: 7,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [color.withValues(alpha: .8), color],
              ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: const [BoxShadow(color: Color(0x332e0750), blurRadius: 3)],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'LEVEL ${level + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 7,
                    height: 1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  failed ? 'FAILED !' : 'COMPLETE',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    height: 1.05,
                    fontWeight: FontWeight.w900,
                    shadows: [Shadow(color: Colors.black26, blurRadius: 1)],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _RibbonTailPainter extends CustomPainter {
  const _RibbonTailPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withValues(alpha: .9);
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width - 9, 12)
      ..lineTo(size.width, size.height)
      ..lineTo(size.width - 25, size.height)
      ..lineTo(size.width - 33, size.height - 8)
      ..lineTo(33, size.height - 8)
      ..lineTo(25, size.height)
      ..lineTo(0, size.height)
      ..lineTo(9, 12)
      ..close();
    canvas.drawShadow(path, const Color(0x66000000), 2, false);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _RibbonTailPainter oldDelegate) =>
      oldDelegate.color != color;
}
