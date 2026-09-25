import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/home_option_card.dart';
import 'package:flutter/material.dart';

class DashboardOptions extends StatelessWidget {
  const DashboardOptions({
    super.key,
    required this.isSoundOn,
    required this.onFunGamesTap,
  });

  final bool isSoundOn;
  final VoidCallback onFunGamesTap;

  void _handleOptionTap(String option) {
    print('$option clicked');

    if (isSoundOn) {
      print('Play sound');
    }

  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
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
        const SizedBox(height: 34),
        SizedBox(
          height: 140,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              children: [
                HomeOptionCard(
                  title: 'Fun\nGames',
                  imagePath: 'assets/images/fun_games.gif',
                  isSelected: true,
                  width: 190,
                  height: 120,
                  onTap: onFunGamesTap,
                ),
                const SizedBox(width: 15),
                HomeOptionCard(
                  title: 'Interactive\nContent',
                  imagePath: 'assets/images/interactive_content.gif',
                  width: 190,
                  height: 120,
                  onTap: () => _handleOptionTap('Interactive Content'),
                ),
                const SizedBox(width: 15),
                HomeOptionCard(
                  title: 'Articles',
                  imagePath: 'assets/images/articles.gif',
                  width: 190,
                  height: 120,
                  onTap: () => _handleOptionTap('Articles'),
                ),
                const SizedBox(width: 15),
                HomeOptionCard(
                  title: 'Quizzes',
                  imagePath: 'assets/images/quiz.png',
                  width: 190,
                  height: 120,
                  onTap: () => _handleOptionTap('Quizzes'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
