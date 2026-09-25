import 'package:flutter/material.dart';

class GameSelectionPanel extends StatelessWidget {
  const GameSelectionPanel({
    required this.title,
    required this.width,
    required this.showPlayButton,
    required this.onPlay,
    required this.child,
    super.key,
  });

  final String title;
  final double width;
  final bool showPlayButton;
  final VoidCallback onPlay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = width < 420 ? 18.0 : 28.0;
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 4, 18, 18),
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        22,
        horizontalPadding,
        18,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff883ed6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.white.withValues(alpha: .82),
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          if (title.isNotEmpty) ...[
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 21,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 14),
          ],
          Expanded(child: child),
          if (showPlayButton)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: SizedBox(
                width: 130,
                height: 40,
                child: FilledButton.icon(
                  onPressed: onPlay,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: const Text('Play Game'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xffe85e94),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
