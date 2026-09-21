import 'package:chimpvine_mobile_app/features/setup/presentation/screens/dashboard_screen.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/screens/home_screen.dart';
import 'package:flutter/material.dart';

class EarthLandingScreen extends StatefulWidget {
  const EarthLandingScreen({super.key});

  @override
  State<EarthLandingScreen> createState() => _EarthLandingScreenState();
}

class _EarthLandingScreenState extends State<EarthLandingScreen> {
  _LandingScene _scene = _LandingScene.earth;

  void _next() {
    if (_scene == _LandingScene.earth) {
      setState(() => _scene = _LandingScene.school);
      return;
    }
    _goHome();
  }

  void _goHome() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          _scene == _LandingScene.earth
              ? 'assets/images/earth.png'
              : 'assets/images/school.png',
          fit: BoxFit.cover,
        ),
        SafeArea(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: _next,
            child: Stack(
              children: [
                Positioned(
                  left: _scene == _LandingScene.earth ? 20 : 145,
                  bottom: _scene == _LandingScene.earth ? 40 : 1,
                  child: Image.asset(
                    _scene == _LandingScene.earth
                        ? 'assets/images/champ.png'
                        : 'assets/images/Student.png',
                    width: _scene == _LandingScene.earth ? 92 : 118,
                  ),
                ),
                Positioned(
                  left: _scene == _LandingScene.earth ? 80 : 235,
                  bottom: _scene == _LandingScene.earth ? 95 : 40,
                  child: _SpeechBubble(
                    text: _scene == _LandingScene.earth
                        ? 'Huh ... what’s this?\nPlanet Earth, Let’s Go!'
                        : 'Ooh, is this a school?\nLet’s go inside!',
                  ),
                ),
                Positioned(
                  right: 24,
                  bottom: 24,
                  child: TextButton.icon(
                    onPressed: _goHome,
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.fast_forward_rounded),
                    label: const Text('Skip'),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.black38,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

class _SpeechBubble extends StatelessWidget {
  const _SpeechBubble({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      Image.asset(
        'assets/images/cloud.png',
        width: 190,
        filterQuality: FilterQuality.high,
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 20, 20),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ),
    ],
  );
}

enum _LandingScene { earth, school }
