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
    final scale = (size.width / 360).clamp(0.65, 1.0).toDouble().clamp(
      0.65,
      (size.height / 480).clamp(0.65, 1.0),
    ).toDouble();
    const panelWidth = 300.0;
    const panelHeight = 345.0;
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
                padding: const EdgeInsets.fromLTRB(12, 6, 0, 0),
                child: Image.asset(
                  'assets/images/ChimpVineLogo.png',
                  width: 132,
                  height: 34,
                  fit: BoxFit.contain,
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
          Transform.translate(
            offset: const Offset(0, 10),
            child: Transform.scale(
              scale: scale,
              child: GameResultCard(
                panelWidth: panelWidth,
                panelHeight: panelHeight,
                accent: accent,
                level: widget.level,
                failed: failed,
                onAction: () => failed
                    ? setState(() => failed = false)
                    : Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
