import 'package:flutter/material.dart';

import 'game_result_ribbon.dart';

class GameResultCard extends StatelessWidget {
  const GameResultCard({
    super.key,
    required this.panelWidth,
    required this.panelHeight,
    required this.accent,
    required this.level,
    required this.failed,
    required this.onAction,
  });

  final double panelWidth;
  final double panelHeight;
  final Color accent;
  final int level;
  final bool failed;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) => Center(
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
                        padding: const EdgeInsets.fromLTRB(8, 93, 8, 8),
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
                                      fontSize: 18,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: 162,
                                    height: 38,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      color: const Color(0xffc9a9fa),
                                      borderRadius: BorderRadius.circular(22),
                                    ),
                                    child: Text(
                                      failed ? '0' : '100',
                                      style: const TextStyle(
                                        color: Color(0xff8139d7),
                                        fontWeight: FontWeight.w900,
                                        fontSize: 24,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    'REWARD',
                                    style: TextStyle(
                                      color: accent.withValues(alpha: .55),
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        'assets/images/coin_img.png',
                                        width: 42,
                                        height: 34,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        failed ? '0' : '200',
                                        style: const TextStyle(
                                          color: Color(0xff2384ec),
                                          fontWeight: FontWeight.w900,
                                        fontSize: 22,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: 112,
                                height: 46,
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
                                    minimumSize: const Size(112, 46),
                                    textStyle: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  onPressed: onAction,
                                  child: Text(failed ? 'TRY AGAIN' : 'OK'),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 18,
                    left: 20,
                    right: 20,
                    child: GameResultRibbon(
                      color: accent,
                      level: level,
                      failed: failed,
                    ),
                  ),
                  Positioned(
                    top: -42,
                    child: Image.asset(
                      failed
                          ? 'assets/images/star_ing (1).png'
                          : 'assets/images/star_ing.png',
                      width: 150,
                      height: 82,
                      fit: BoxFit.contain,
                    ),
                  ),
                ],
              ),
            ),
          );
}
