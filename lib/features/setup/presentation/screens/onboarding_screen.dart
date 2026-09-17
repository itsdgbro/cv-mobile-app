import 'dart:async';

import 'package:chimpvine_mobile_app/features/setup/presentation/screens/account_setup_screen.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/permission_page.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/story_page.dart';
import 'package:flutter/material.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _sceneDuration = Duration(milliseconds: 2600);

  static const _scenes = [
    StoryScene(
      characterAsset: 'assets/images/champ.png',
      message: 'Welcome, young explorer!\nI’m your CHIMPU.',
    ),
    StoryScene(
      characterAsset: 'assets/images/champ.png',
      message: 'We need your help!',
    ),
    StoryScene(
      backgroundAsset: 'assets/images/fantasyscene.png',
      characterAsset: 'assets/images/monkey.png',
      message: 'A Mysterious Portal?',
    ),
    StoryScene(
      backgroundAsset: 'assets/images/fantasyscene.png',
      characterAsset: 'assets/images/monkey.png',
      message: 'Huh ... what is this?',
    ),
    StoryScene(
      backgroundAsset: 'assets/images/fantasyscene.png',
      characterAsset: 'assets/images/introseven.png',
      message: 'To pass through, each explorer must identify themselves.',
    ),
    StoryScene(
      backgroundAsset: 'assets/images/fantasyscene.png',
      characterAsset: 'assets/images/introten.png',
      message: 'You ready? Let’s GO!',
    ),
  ];

  _Step _step = _Step.microphone;
  Timer? _storyTimer;
  int _sceneIndex = 0;

  void _continue() {
    setState(() {
      _step = _step == _Step.microphone ? _Step.notification : _Step.story;
    });
    if (_step == _Step.story) _startStory();
  }

  void _startStory() {
    _storyTimer?.cancel();
    _storyTimer = Timer.periodic(_sceneDuration, (_) => _nextScene());
  }

  void _nextScene() {
    if (!mounted) return;
    if (_sceneIndex == _scenes.length - 1) {
      _finish();
    } else {
      setState(() => _sceneIndex++);
    }
  }

  void _finish() {
    _storyTimer?.cancel();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AccountSetupScreen()),
    );
  }

  @override
  void dispose() {
    _storyTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: switch (_step) {
        _Step.microphone => PermissionPage(
            title: 'MICROPHONE PERMISSION',
            iconAsset: 'assets/images/Head1.png',
            description:
                'Allow microphone access so ChimpVine can hear and respond to you.',
            onContinue: _continue,
          ),
        _Step.notification => PermissionPage(
            title: 'NOTIFICATION PERMISSION',
            iconAsset: 'assets/images/notification.png',
            description:
                'Allow notifications so we can share your adventure updates.',
            onContinue: _continue,
          ),
        _Step.story => StoryPage(
            scene: _scenes[_sceneIndex],
            current: _sceneIndex,
            total: _scenes.length,
            onSkip: _finish,
          ),
      },
    );
  }
}

enum _Step { microphone, notification, story }
