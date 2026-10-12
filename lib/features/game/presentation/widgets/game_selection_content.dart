import 'package:flutter/material.dart';

import 'game_selection_data.dart';

class GameSelectionContent extends StatelessWidget {
  const GameSelectionContent({
    required this.page,
    required this.wide,
    required this.selectedSubject,
    required this.selectedLevel,
    required this.onSubjectSelected,
    required this.onLevelSelected,
    required this.onGameSelected,
    super.key,
  });

  final int page, selectedSubject, selectedLevel;
  final bool wide;
  final ValueChanged<int> onSubjectSelected, onLevelSelected;
  final ValueChanged<String> onGameSelected;

  @override
  Widget build(BuildContext context) => switch (page) {
    0 => _Subjects(
      wide: wide,
      selected: selectedSubject,
      onSelect: onSubjectSelected,
    ),
    1 => _Levels(
      wide: wide,
      selected: selectedLevel,
      onSelect: onLevelSelected,
    ),
    _ => _Games(wide: wide, onSelect: onGameSelected),
  };
}

class _Subjects extends StatelessWidget {
  const _Subjects({
    required this.wide,
    required this.selected,
    required this.onSelect,
  });
  final bool wide;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final tiles = List.generate(
      GameSelectionData.subjects.length,
      (i) => Material(
        color: const Color(0xfff1eff2),
        child: InkWell(
          onTap: () => onSelect(i),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border.all(
                color: selected == i ? const Color(0xffff6348) : Colors.white,
                width: selected == i ? 2.5 : 1,
              ),
            ),
            child: Text(
              GameSelectionData.subjects[i],
              style: const TextStyle(color: Color(0xff454047)),
            ),
          ),
        ),
      ),
    );
    return wide
        ? Row(
            children: [
              for (var i = 0; i < tiles.length; i++) ...[
                if (i > 0) const SizedBox(width: 10),
                Expanded(child: tiles[i]),
              ],
            ],
          )
        : GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 1.7,
            children: tiles,
          );
  }
}

class _Levels extends StatelessWidget {
  const _Levels({
    required this.wide,
    required this.selected,
    required this.onSelect,
  });
  final bool wide;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) => GridView.count(
    crossAxisCount: wide ? 4 : 3,
    crossAxisSpacing: wide ? 18 : 10,
    mainAxisSpacing: wide ? 6 : 10,
    childAspectRatio: wide ? 1.35 : 1,
    children: List.generate(
      7,
      (level) => Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => onSelect(level),
          child: Container(
            decoration: BoxDecoration(
              border: selected == level
                  ? Border.all(color: Colors.white, width: 2)
                  : null,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(2),
            child: Image.asset(
              'assets/images/level$level.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
      ),
    ),
  );
}

class _Games extends StatelessWidget {
  const _Games({required this.wide, required this.onSelect});
  final bool wide;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => GridView.builder(
    itemCount: 4,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: wide ? 4 : 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: wide ? 1.7 : 1.45,
    ),
    itemBuilder: (context, i) => Material(
      color: Colors.white,
      child: InkWell(
        onTap: () => onSelect(GameSelectionData.games[i]),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Image.asset(
            GameSelectionData.gameImages[i],
            fit: BoxFit.contain,
          ),
        ),
      ),
    ),
  );
}
