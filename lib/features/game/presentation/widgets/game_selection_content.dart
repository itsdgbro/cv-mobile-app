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
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = wide ? 20.0 : 14.0;
        final tileWidth = wide
            ? (constraints.maxWidth * .22).clamp(150.0, 200.0).toDouble()
            : (constraints.maxWidth - gap) / 2;
        final tileHeight = wide ? tileWidth * .56 : tileWidth / 1.55;
        return Center(
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: gap,
            runSpacing: gap,
            children: [
              for (var i = 0; i < GameSelectionData.subjects.length; i++)
                SizedBox(
                  width: tileWidth,
                  height: tileHeight,
                  child: Material(
                    color: const Color(0xffe9e9e9),
                    child: InkWell(
                      onTap: () => onSelect(i),
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: selected == i
                                ? const Color(0xffff7043)
                                : Colors.white,
                            width: 3,
                          ),
                        ),
                        child: Text(
                          GameSelectionData.subjects[i],
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xff454047),
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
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
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = wide ? 4 : 3;
      final gap = wide ? 18.0 : 10.0;
      final aspectRatio = wide ? 1.35 : 1.0;
      final rows = (7 + columns - 1) ~/ columns;
      final tileWidthByColumns =
          (constraints.maxWidth - gap * (columns - 1)) / columns;
      final tileWidthByHeight = constraints.hasBoundedHeight
          ? (constraints.maxHeight - gap * (rows - 1)) / rows * aspectRatio
          : double.infinity;
      final tileWidth = tileWidthByColumns < tileWidthByHeight
          ? tileWidthByColumns
          : tileWidthByHeight;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (var level = 0; level < 7; level++)
            SizedBox(
              width: tileWidth,
              height: tileWidth / aspectRatio,
              child: Material(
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
        ],
      );
    },
  );
}

class _Games extends StatelessWidget {
  const _Games({required this.wide, required this.onSelect});
  final bool wide;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final columns = wide ? 4 : 2;
      const gap = 10.0;
      final aspectRatio = wide ? 1.7 : 1.45;
      final tileWidth = (constraints.maxWidth - gap * (columns - 1)) / columns;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (var i = 0; i < 4; i++)
            SizedBox(
              width: tileWidth,
              height: tileWidth / aspectRatio,
              child: Material(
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
            ),
        ],
      );
    },
  );
}
