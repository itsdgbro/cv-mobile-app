import 'package:flutter/material.dart';

import '../widgets/game_result_card.dart';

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
    final panelHeight = landscape ? 198.0 : 220.0;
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
                      'assets/images/chimpvine_brand.png',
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
          GameResultCard(
            panelWidth: panelWidth,
            panelHeight: panelHeight,
            accent: accent,
            level: widget.level,
            failed: failed,
            onAction: () => failed
                ? setState(() => failed = false)
                : Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}
