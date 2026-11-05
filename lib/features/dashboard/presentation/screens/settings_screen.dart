import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.isSoundOn,
    required this.onSoundToggle,
  });

  final bool isSoundOn;
  final VoidCallback onSoundToggle;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _soundOn = widget.isSoundOn;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Settings'),
      backgroundColor: const Color(0xffff8f32),
      foregroundColor: Colors.white,
    ),
    body: ListView(
      children: [
        SwitchListTile(
          title: const Text('Sound effects'),
          subtitle: const Text('Play sounds in the app'),
          value: _soundOn,
          onChanged: (_) {
            setState(() => _soundOn = !_soundOn);
            widget.onSoundToggle();
          },
        ),
      ],
    ),
  );
}
