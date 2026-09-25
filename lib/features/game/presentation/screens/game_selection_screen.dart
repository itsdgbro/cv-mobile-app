import 'package:flutter/material.dart';

/// Curriculum picker shown once a learner has finished entering profile info.
class GameSelectionScreen extends StatefulWidget {
  const GameSelectionScreen({super.key});

  @override
  State<GameSelectionScreen> createState() => _GameSelectionScreenState();
}

class _GameSelectionScreenState extends State<GameSelectionScreen> {
  int _page = 0;
  int _level = 0;
  int _game = 0;

  static const _colors = [Color(0xffffbb45), Color(0xff58c7a7), Color(0xff5b9dec), Color(0xfff07b80), Color(0xffad7be5), Color(0xff77bd66)];
  static const _games = [
    'EAT UP!',
    'ANIMAL QUIZ',
    'MONO JUMP',
    'EAT UP!',
    'PRONUNCIATION',
    'ANIMAL QUIZ',
    'DICTION DERBY',
    'EAT UP!',
  ];
  static const _gameImages = [
    'assets/images/eatup.png',
    'assets/images/animal_quiz.png',
    'assets/images/mono_jump.png',
    'assets/images/eatup.png',
    'assets/images/pronounciation.png',
    'assets/images/animal_quiz.png',
    'assets/images/durby.png',
    'assets/images/eatup.png',
  ];

  String get _title => _page == 0 ? '' : 'Select Level';

  void _next() {
    _showGamePreview();
  }

  void _showGamePreview() {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.celebration_rounded, color: Color(0xff853dd2), size: 42),
        title: Text(_games[_game]),
        content: Text('${_games[_game]} · Level $_level\nYour game is ready!'),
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
        decoration: const BoxDecoration(image: DecorationImage(image: AssetImage('assets/images/background3.png'), fit: BoxFit.cover)),
        child: SafeArea(
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 16, 8),
              child: Row(children: [
                IconButton(onPressed: _page == 0 ? null : _back, icon: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
                const Spacer(),
                Image.asset('assets/images/chimpvine_logo.png', width: 125, height: 42, fit: BoxFit.contain),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.tune_rounded, color: Colors.white), tooltip: 'Options'),
              ]),
            ),
            Expanded(child: Center(child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Container(
                margin: const EdgeInsets.fromLTRB(18, 4, 18, 18),
                padding: EdgeInsets.fromLTRB(width < 420 ? 18 : 28, 22, width < 420 ? 18 : 28, 18),
                decoration: BoxDecoration(color: const Color(0xff883ed6), borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.white.withValues(alpha: .82), width: 2), boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 16, offset: Offset(0, 8))]),
                child: Column(children: [
                  if (_title.isNotEmpty) ...[
                    Text(_title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 14),
                  ],
                  Expanded(child: _content()),
                  if (_page != 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: SizedBox(width: 130, height: 40, child: FilledButton.icon(onPressed: _next, icon: const Icon(Icons.play_arrow_rounded), label: const Text('Play Game'), style: FilledButton.styleFrom(backgroundColor: const Color(0xffe85e94), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), textStyle: const TextStyle(fontSize: 12)))),
                    ),
                ]),
              ),
            ))),
          ]),
        ),
      ),
    );
  }

  Widget _content() => _page == 0 ? _gameGrid() : _levelWheel();

  Widget _levelWheel() => Center(child: Wrap(alignment: WrapAlignment.center, spacing: 10, runSpacing: 12, children: List.generate(7, (n) {
    final selected = n == _level;
    return GestureDetector(
      onTap: () => setState(() => _level = n),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 82,
        height: 82,
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: selected ? Colors.white : Colors.white54,
            width: selected ? 4 : 1,
          ),
          boxShadow: selected
              ? const [BoxShadow(color: Color(0x55000000), blurRadius: 8, offset: Offset(0, 4))]
              : null,
        ),
        child: Image.asset('assets/images/level$n.png', fit: BoxFit.contain),
      ),
    );
  })));

  Widget _gameGrid() => LayoutBuilder(builder: (context, constraints) {
    final columns = constraints.maxWidth > 560 ? 4 : constraints.maxWidth > 440 ? 3 : 2;
    return GridView.builder(itemCount: _games.length, gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: columns, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 1.78), itemBuilder: (context, i) {
      final selected = _game == i;
      return _tile(
        onTap: () => setState(() { _game = i; _page = 1; }),
        selected: selected,
        color: _colors[i % _colors.length],
        child: ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: SizedBox.expand(
            child: Image.asset(
              _gameImages[i],
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const ColoredBox(color: Color(0xffeee7f8)),
            ),
          ),
        ),
      );
    });
  });

  Widget _tile({required Widget child, required Color color, required bool selected, required VoidCallback onTap}) => Material(color: Colors.transparent, child: InkWell(onTap: onTap, borderRadius: BorderRadius.circular(15), child: Ink(decoration: BoxDecoration(color: selected ? color : Colors.white.withValues(alpha: .17), borderRadius: BorderRadius.circular(15), border: Border.all(color: selected ? Colors.white : Colors.white.withValues(alpha: .55), width: selected ? 3 : 1.5)), child: child)));
}
