import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/home_option_card.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/profile_menu.dart';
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
              Positioned(
                left: 25,
                top: 15,

                child: Image.asset(
                  'assets/images/chimpvine_logo.png',
                  width: 185,
                ),
              ),

              Positioned(
                right: 75,
                top: 20,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,

                  children: const [
                    Text(
                      'Welcome Back,',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'Bishal Kumar Shrestha',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                right: 20,
                top: 15,

                child: ProfileMenu(
                  isSoundOn: isSoundOn,
                  onSoundToggle: toggleSound,
                ),
              ),

              Positioned(
                top: screenHeight * 0.16,
                left: 0,
                right: 0,

                child: const Text(
                  'What do you want to try today ?',

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,

                    shadows: [
                      Shadow(
                        color: Colors.black,
                        offset: Offset(1.5, 1.5),
                        blurRadius: 1,
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: screenHeight * 0.27,
                left: 0,
                right: 0,

                child: SizedBox(
                  height: 140,

                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    padding: const EdgeInsets.symmetric(horizontal: 25),

                    child: Row(
                      children: [
                        // FUN GAMES
                        HomeOptionCard(
                          title: 'Fun\nGames',
                          imagePath: 'assets/images/fun_games.gif',
                          isSelected: true,
                          width: 190,
                          height: 120,

                          onTap: () {
                            print('Fun Games clicked');

                            if (isSoundOn) {
                              print('Play sound');
                            }
                          },
                        ),

                        const SizedBox(width: 15),

                        // INTERACTIVE CONTENT
                        HomeOptionCard(
                          title: 'Interactive\nContent',
                          imagePath: 'assets/images/interactive_content.gif',
                          width: 190,
                          height: 120,

                          onTap: () {
                            print('Interactive Content clicked');

                            if (isSoundOn) {
                              print('Play sound');
                            }
                          },
                        ),

                        const SizedBox(width: 15),

                        // ARTICLES
                        HomeOptionCard(
                          title: 'Articles',
                          imagePath: 'assets/images/articles.gif',
                          width: 190,
                          height: 120,

                          onTap: () {
                            print('Articles clicked');

                            if (isSoundOn) {
                              print('Play sound');
                            }
                          },
                        ),

                        const SizedBox(width: 15),

                        // QUIZZES
                        HomeOptionCard(
                          title: 'Quizzes',
                          imagePath: 'assets/images/quiz.png',
                          width: 190,
                          height: 120,

                          onTap: () {
                            print('Quizzes clicked');

                            if (isSoundOn) {
                              print('Play sound');
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Positioned(
                left: 25,
                bottom: 0,

                child: Image.asset('assets/images/champ.png', width: 145),
              ),

              Positioned(
                right: 0,
                bottom: 0,

                child: Image.asset('assets/images/family.png', width: 220),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
