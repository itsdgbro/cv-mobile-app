import 'package:flutter/material.dart';

class GameSelectionFilterDialog extends StatefulWidget {
  const GameSelectionFilterDialog({
    super.key,
    required this.initialLevel,
    required this.initialSubjects,
    required this.onConfirm,
  });

  final int initialLevel;
  final Set<String> initialSubjects;
  final void Function(int level, Set<String> subjects) onConfirm;

  @override
  State<GameSelectionFilterDialog> createState() =>
      _GameSelectionFilterDialogState();
}

class _GameSelectionFilterDialogState extends State<GameSelectionFilterDialog> {
  late int _level = widget.initialLevel;
  late final Set<String> _subjects = Set.of(widget.initialSubjects);

  @override
  Widget build(BuildContext context) => AlertDialog(
    scrollable: true,
    title: Row(
      children: [
        const Expanded(child: Text('Filter games')),
        IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
        ),
      ],
    ),
    content: SizedBox(
      width: 380,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Levels', style: TextStyle(fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 6,
            children: [
              for (var level = 0; level <= 5; level++)
                ChoiceChip(
                  label: Text('Level $level'),
                  selected: _level == level,
                  onSelected: (_) => setState(() => _level = level),
                ),
            ],
          ),
          const SizedBox(height: 12),
          const Text('Subjects', style: TextStyle(fontWeight: FontWeight.bold)),
          Wrap(
            spacing: 6,
            children: [
              for (final subject in [
                'English',
                'Science',
                'Computer',
                'Math',
                'Social Studies',
                'Mathematics',
              ])
                FilterChip(
                  label: Text(subject),
                  selected: _subjects.contains(subject),
                  onSelected: (selected) => setState(() {
                    selected ? _subjects.add(subject) : _subjects.remove(subject);
                  }),
                ),
            ],
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => setState(() {
          _level = 0;
          _subjects
            ..clear()
            ..add('English');
        }),
        child: const Text('Reset'),
      ),
      FilledButton(
        onPressed: () => widget.onConfirm(_level, Set.of(_subjects)),
        child: const Text('Confirm'),
      ),
    ],
  );
}
