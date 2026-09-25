import 'package:flutter/material.dart';

class GameSelectionHeader extends StatelessWidget {
  const GameSelectionHeader({required this.onBack, super.key});

  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 16, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          ),
          const Spacer(),
          Image.asset(
            'assets/images/chimpvine_logo.png',
            width: 125,
            height: 42,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.tune_rounded, color: Colors.white),
            tooltip: 'Options',
          ),
        ],
      ),
    );
  }
}
