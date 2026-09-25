import 'package:flutter/material.dart';

import 'game_selection_data.dart';

class GameSelectionContent extends StatelessWidget {
  const GameSelectionContent({
    required this.page,
    required this.selectedGame,
    required this.selectedLevel,
    required this.onGameSelected,
    required this.onLevelSelected,
    super.key,
  });

  final int page;
  final int selectedGame;
  final int selectedLevel;
  final ValueChanged<int> onGameSelected;
  final ValueChanged<int> onLevelSelected;

  @override
  Widget build(BuildContext context) {
    return page == 0
        ? _GameGrid(selectedGame: selectedGame, onGameSelected: onGameSelected)
        : _LevelWheel(
            selectedLevel: selectedLevel,
            onLevelSelected: onLevelSelected,
          );
  }
}

class _LevelWheel extends StatelessWidget {
  const _LevelWheel({
    required this.selectedLevel,
    required this.onLevelSelected,
  });

  final int selectedLevel;
  final ValueChanged<int> onLevelSelected;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 10,
        runSpacing: 12,
        children: List.generate(7, (level) {
          final selected = level == selectedLevel;
          return GestureDetector(
            onTap: () => onLevelSelected(level),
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
                    ? const [
                        BoxShadow(
                          color: Color(0x55000000),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: Image.asset(
                'assets/images/level$level.png',
                fit: BoxFit.contain,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _GameGrid extends StatelessWidget {
  const _GameGrid({required this.selectedGame, required this.onGameSelected});

  final int selectedGame;
  final ValueChanged<int> onGameSelected;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth > 560
            ? 4
            : constraints.maxWidth > 440
            ? 3
            : 2;
        return GridView.builder(
          itemCount: GameSelectionData.games.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.78,
          ),
          itemBuilder: (context, game) {
            return _GameTile(
              onTap: () => onGameSelected(game),
              selected: selectedGame == game,
              color: GameSelectionData
                  .colors[game % GameSelectionData.colors.length],
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: SizedBox.expand(
                  child: Image.asset(
                    GameSelectionData.gameImages[game],
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        const ColoredBox(color: Color(0xffeee7f8)),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _GameTile extends StatelessWidget {
  const _GameTile({
    required this.child,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final Widget child;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(15),
        child: Ink(
          decoration: BoxDecoration(
            color: selected ? color : Colors.white.withValues(alpha: .17),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(
              color: selected
                  ? Colors.white
                  : Colors.white.withValues(alpha: .55),
              width: selected ? 3 : 1.5,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
