import 'package:chimpvine_mobile_app/features/dashboard/presentation/screens/profile_screen.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/screens/settings_screen.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/dashboard_decorations.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/dashboard_header.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/dashboard_options.dart';
import 'package:chimpvine_mobile_app/features/game/presentation/screens/game_selection_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isSoundOn = false;

  void toggleSound() {
    setState(() {
      isSoundOn = !isSoundOn;
    });

    print(isSoundOn ? 'Sound turned ON' : 'Sound turned OFF');
  }

  void openProfile() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const ProfileScreen()));
  }

  void openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SettingsScreen(
          isSoundOn: isSoundOn,
          onSoundToggle: toggleSound,
        ),
      ),
    );
  }

  void openFunGames() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const GameSelectionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isLandscape = screenSize.width > screenSize.height;
              final optionsTop = isLandscape
                  ? (screenSize.height * 0.30 - topInset)
                      .clamp(0.0, constraints.maxHeight * 0.5)
                      .toDouble()
                  : (constraints.maxHeight * 0.20)
                      .clamp(72.0, 132.0)
                      .toDouble();

              return Stack(
                children: [
                  const Positioned.fill(
                    child: IgnorePointer(child: DashboardDecorations()),
                  ),
                  Positioned(
                    top: optionsTop,
                    bottom: 82,
                    left: 0,
                    right: 0,
                    child: SingleChildScrollView(
                      child: DashboardOptions(
                        isSoundOn: isSoundOn,
                        onFunGamesTap: openFunGames,
                      ),
                    ),
                  ),
                  Positioned.fill(
                    child: DashboardHeader(
                      isSoundOn: isSoundOn,
                      onSoundToggle: toggleSound,
                      onProfileTap: openProfile,
                      onSettingsTap: openSettings,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
