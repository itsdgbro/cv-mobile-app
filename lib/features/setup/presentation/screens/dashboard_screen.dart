import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/home_option_card.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isProfileHovered = false;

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
                child: MouseRegion(
                  onEnter: (_) {
                    setState(() {
                      isProfileHovered = true;
                    });
                  },
                  onExit: (_) {
                    setState(() {
                      isProfileHovered = false;
                    });
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      // Profile Image
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/profile.png',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // HOVER MENU
                      if (isProfileHovered)
                        Container(
                          margin: const EdgeInsets.only(top: 5),
                          width: 105,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(2),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                blurRadius: 5,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              // Sound Off
                              InkWell(
                                onTap: () {
                                  print('Sound Off clicked');
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 6,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Sound Off 🔊',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // Settings
                              InkWell(
                                onTap: () {
                                  print('Settings clicked');
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 6,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Settings',
                                      style: TextStyle(
                                        color: Colors.deepPurple,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              // Logout
                              InkWell(
                                onTap: () {
                                  print('Logout clicked');
                                },
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 6,
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'Logout',
                                      style: TextStyle(
                                        color: Colors.red,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // QUESTION TEXT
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

              // HORIZONTAL SLIDER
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
                        // Fun Games
                        HomeOptionCard(
                          title: 'Fun\nGames',
                          imagePath: 'assets/images/fun_games.gif',
                          isSelected: true,
                          width: 190,
                          height: 120,
                          onTap: () {
                            print('Fun Games clicked');
                          },
                        ),

                        const SizedBox(width: 15),

                        // Interactive Content
                        HomeOptionCard(
                          title: 'Interactive\nContent',
                          imagePath: 'assets/images/interactive_content.gif',
                          width: 190,
                          height: 120,
                          onTap: () {
                            print('Interactive Content clicked');
                          },
                        ),

                        const SizedBox(width: 15),

                        // Articles
                        HomeOptionCard(
                          title: 'Articles',
                          imagePath: 'assets/images/articles.gif',
                          width: 190,
                          height: 120,
                          onTap: () {
                            print('Articles clicked');
                          },
                        ),

                        const SizedBox(width: 15),

                        // Quizzes
                        HomeOptionCard(
                          title: 'Quizzes',
                          imagePath: 'assets/images/quiz.png',
                          width: 190,
                          height: 120,
                          onTap: () {
                            print('Quizzes clicked');
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // CHAMP CHARACTER
              Positioned(
                left: 25,
                bottom: 0,
                child: Image.asset('assets/images/champ.png', width: 145),
              ),

              // FAMILY IMAGE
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
