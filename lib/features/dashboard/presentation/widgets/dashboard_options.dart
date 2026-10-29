import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/home_option_card.dart';
import 'package:flutter/material.dart';

class DashboardOptions extends StatefulWidget {
  const DashboardOptions({
    super.key,
    required this.isSoundOn,
    required this.onFunGamesTap,
  });

  final bool isSoundOn;
  final VoidCallback onFunGamesTap;

  @override
  State<DashboardOptions> createState() => _DashboardOptionsState();
}

class _DashboardOptionsState extends State<DashboardOptions> {
  void _handleOptionTap(String option) {
    print('$option clicked');

    if (widget.isSoundOn) {
      print('Play sound');
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final fitAllCards = availableWidth >= 620;
        final horizontalPadding = fitAllCards ? availableWidth * 0.062 : 25.0;
        final cardGap = fitAllCards ? 15.0 : 12.0;
        final cardWidth = fitAllCards
            ? (availableWidth - (horizontalPadding * 2) - (cardGap * 3)) / 4
            : (availableWidth - 50 - cardGap) / 2;
        final screenHeight = MediaQuery.sizeOf(context).height;
        final cardHeight = fitAllCards
            ? (screenHeight * 0.29).clamp(86.0, 120.0).toDouble()
            : (cardWidth * 0.72).clamp(100.0, 124.0).toDouble();

        return Column(
          children: [
            Text(
              'What do you want to try today ?',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: fitAllCards
                    ? 16
                    : availableWidth < 420
                    ? 19
                    : 23,
                fontWeight: FontWeight.bold,
                shadows: const [
                  Shadow(
                    color: Colors.black,
                    offset: Offset(1.5, 1.5),
                    blurRadius: 1,
                  ),
                ],
              ),
            ),
            SizedBox(height: fitAllCards ? 5 : 14),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              child: Wrap(
                spacing: cardGap,
                runSpacing: cardGap,
                children: [
                  HomeOptionCard(
                    title: 'Fun\nGames',
                    imagePath: 'assets/images/fun_games.gif',
                    isSelected: true,
                    width: cardWidth,
                    height: cardHeight,
                    onTap: widget.onFunGamesTap,
                  ),
                  HomeOptionCard(
                    title: 'Interactive\nContent',
                    imagePath: 'assets/images/interactive_content.gif',
                    width: cardWidth,
                    height: cardHeight,
                    onTap: () => _handleOptionTap('Interactive Content'),
                  ),
                  HomeOptionCard(
                    title: 'Articles',
                    imagePath: 'assets/images/articles.gif',
                    width: cardWidth,
                    height: cardHeight,
                    onTap: () => _handleOptionTap('Articles'),
                  ),
                  HomeOptionCard(
                    title: 'Quizzes',
                    imagePath: 'assets/images/quiz.png',
                    width: cardWidth,
                    height: cardHeight,
                    onTap: () => _handleOptionTap('Quizzes'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
