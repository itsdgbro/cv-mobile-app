import 'package:flutter/material.dart';

class GameResultRibbon extends StatelessWidget {
  const GameResultRibbon({
    required this.color,
    required this.level,
    required this.failed,
  });

  final Color color;
  final int level;
  final bool failed;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 90,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 22,
          child: CustomPaint(
            painter: _RibbonTailPainter(color),
            child: const SizedBox(height: 68),
          ),
        ),
        Positioned(
          left: 35,
          right: 35,
          top: 0,
          bottom: 22,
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
                    fontSize: 12,
                    height: 1,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  failed ? 'FAILED !' : 'COMPLETE',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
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
