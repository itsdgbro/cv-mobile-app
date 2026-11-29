import 'package:flutter/material.dart';

class GameSelectionHeader extends StatelessWidget {
  const GameSelectionHeader({
    required this.onBack,
    required this.onMenu,
    required this.onFilter,
    this.showLogo = true,
    this.showFilter = true,
    super.key,
  });

  final VoidCallback? onBack;
  final VoidCallback onMenu;
  final VoidCallback onFilter;
  final bool showLogo;
  final bool showFilter;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack ?? onMenu,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 36, height: 40),
            icon: Icon(
              onBack == null ? Icons.menu_rounded : Icons.arrow_back_rounded,
              color: const Color(0xffff8f32),
            ),
            tooltip: onBack == null ? 'Menu' : 'Back',
          ),
          if (showLogo)
            Expanded(
              child: Center(
                child: Image.asset(
                  'assets/images/ChimpVineLogo.png',
                  width: 142,
                  height: 38,
                  fit: BoxFit.contain,
                ),
              ),
            )
          else
            const Spacer(),
          if (showFilter)
            SizedBox(
              height: 36,
              child: FilledButton.icon(
                onPressed: onFilter,
                icon: const Icon(Icons.tune_rounded, size: 17),
                label: const Text('Filter'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xffff8f32),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
