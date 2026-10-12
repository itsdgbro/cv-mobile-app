import 'package:chimpvine_mobile_app/features/dashboard/presentation/screens/profile_screen.dart';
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
  bool isSoundOn = true;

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

  void openFunGames() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const GameSelectionScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
          child: Stack(
            children: [
              Positioned.fill(
                child: DashboardHeader(
                  isSoundOn: isSoundOn,
                  onSoundToggle: toggleSound,
                  onProfileTap: openProfile,
                ),
              ),
              Positioned(
                top: screenHeight * 0.16,
                left: 0,
                right: 0,
                child: DashboardOptions(
                  isSoundOn: isSoundOn,
                  onFunGamesTap: openFunGames,
                ),
              ),
              const Positioned.fill(
                child: IgnorePointer(child: DashboardDecorations()),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
