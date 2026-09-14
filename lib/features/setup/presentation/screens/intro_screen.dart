import 'package:chimpvine_mobile_app/features/setup/presentation/screens/home_screen.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/screens/intro_screen_two.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/skip_button.dart';
import 'package:flutter/material.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreen();
}

class _IntroScreen extends State<IntroScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: Stack(
          children: [
            Positioned(
              left: 20,
              bottom: 30,
              child: Image.asset('assets/images/champ.png', height: 280),
            ),

            Positioned(
              left: 150,
              bottom: 200,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset('assets/images/cloud.png', width: 280),

                  const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Welcome, young explorer!',
                        style: TextStyle(fontSize: 16, color: Colors.black),
                      ),

                      SizedBox(height: 10),

                      Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "I'm your ",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                              text: 'CHIMPU',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            Positioned(
              right: 15,
              bottom: 40,
              child: SkipButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const IntroScreenTwo(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
