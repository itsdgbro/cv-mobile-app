import 'dart:async';

import 'package:chimpvine_mobile_app/device_permission_service.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/screens/account_setup_screen.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/permission_page.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/story_page.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const _tapHintDelay = Duration(seconds: 5);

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
  Timer? _tapHintTimer;
  int _sceneIndex = 0;
  bool _isRequestingPermission = false;
  bool _showTapHint = false;

  void _continue() {
    setState(() {
      _step = _step == _Step.microphone ? _Step.notification : _Step.story;
    });
    if (_step == _Step.story) _startStory();
  }

  Future<void> _requestCurrentPermission() async {
    if (_isRequestingPermission) return;
    setState(() => _isRequestingPermission = true);

    PermissionStatus status;
    try {
      status = switch (_step) {
        _Step.microphone => await DevicePermissionService.requestMicrophone(),
        _Step.notification =>
          await DevicePermissionService.requestNotifications(),
        _Step.story => PermissionStatus.granted,
      };
    } catch (_) {
      if (mounted) {
        setState(() => _isRequestingPermission = false);
        _showPermissionMessage(
          'Could not request permission. You can try again in Settings.',
        );
      }
      return;
    }

    if (!mounted) return;
    setState(() => _isRequestingPermission = false);
    final permissionName = switch (_step) {
      _Step.microphone => 'Microphone',
      _Step.notification => 'Notification',
      _Step.story => 'Permission',
    };
    if (status.isGranted) {
      _showPermissionMessage('$permissionName permission granted.');
    } else if (status.isPermanentlyDenied) {
      _showPermissionMessage(
        'Permission was denied. Enable it in your device settings.',
        showSettings: true,
      );
    } else if (status.isRestricted) {
      _showPermissionMessage('This permission is restricted on your device.');
    } else if (status.isDenied) {
      _showPermissionMessage(
        'Permission wasn’t granted. You can enable it later in Settings.',
      );
    }
    _continue();
  }

  void _showPermissionMessage(String message, {bool showSettings = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: showSettings
              ? SnackBarAction(
                  label: 'Settings',
                  onPressed: DevicePermissionService.openSettings,
                )
              : null,
        ),
      );
  }

  void _startStory() {
    _scheduleTapHint();
  }

  void _nextScene() {
    if (!mounted) return;
    _tapHintTimer?.cancel();
    if (_sceneIndex == _scenes.length - 1) {
      _finish();
    } else {
      setState(() {
        _sceneIndex++;
        _showTapHint = false;
      });
      _scheduleTapHint();
    }
  }

  void _scheduleTapHint() {
    _tapHintTimer?.cancel();
    _tapHintTimer = Timer(_tapHintDelay, () {
      if (mounted) setState(() => _showTapHint = true);
    });
  }

  void _finish() {
    _tapHintTimer?.cancel();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AccountSetupScreen()),
    );
  }

  @override
  void dispose() {
    _tapHintTimer?.cancel();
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
            isRequesting: _isRequestingPermission,
            onRequest: _requestCurrentPermission,
            onSkip: _continue,
          ),
        _Step.notification => PermissionPage(
            title: 'NOTIFICATION PERMISSION',
            iconAsset: 'assets/images/notification.png',
            description:
                'Allow notifications so we can share your adventure updates.',
            isRequesting: _isRequestingPermission,
            onRequest: _requestCurrentPermission,
            onSkip: _continue,
          ),
        _Step.story => StoryPage(
            scene: _scenes[_sceneIndex],
            current: _sceneIndex,
            total: _scenes.length,
            showTapHint: _showTapHint,
            onNext: _nextScene,
            onSkip: _finish,
          ),
      },
    );
  }
}

enum _Step { microphone, notification, story }
