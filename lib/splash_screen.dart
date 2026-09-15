import 'dart:async';
import 'package:chimpvine_mobile_app/features/setup/presentation/screens/onboarding_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedRotation(
          turns: 1,
          duration: const Duration(seconds: 3),
          child: Image.asset(
            'assets/images/ChimpVine.png',
            width: 150,
            height: 150,
          ),
        ),
      ),
    );
  }
}
