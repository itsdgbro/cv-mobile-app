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
                        padding: const EdgeInsets.fromLTRB(8, 30, 8, 4),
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
                              const SizedBox(height: 6),
                              SizedBox(
                                width: 120,
                                height: 44,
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
                                    minimumSize: const Size(120, 44),
                                    textStyle: const TextStyle(
                                      fontSize: 14,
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
                    child: GameResultRibbon(
                      color: accent,
                      level: level,
                      failed: failed,
                    ),
                  ),
                ],
              ),
            ),
          );
}
