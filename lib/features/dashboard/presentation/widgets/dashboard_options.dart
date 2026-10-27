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
  final ScrollController _cardsController = ScrollController();

  @override
  void dispose() {
    _cardsController.dispose();
    super.dispose();
  }

  void _showMoreCards() {
    if (!_cardsController.hasClients) return;
    final position = _cardsController.position;
    final nextOffset = (position.pixels + 205)
        .clamp(0.0, position.maxScrollExtent)
        .toDouble();
    _cardsController.animateTo(
      nextOffset,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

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
        final cardGap = 15.0;
        final cardWidth = fitAllCards
            ? (availableWidth -
                      (horizontalPadding * 2) -
                      (cardGap * 3)) /
                  4
            : (availableWidth - 50).clamp(150.0, 190.0).toDouble();
        final screenHeight = MediaQuery.sizeOf(context).height;
        final cardHeight = fitAllCards
            ? (screenHeight * 0.29).clamp(86.0, 120.0).toDouble()
            : 120.0;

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
            SizedBox(height: fitAllCards ? 5 : 34),
            SizedBox(
              height: fitAllCards ? cardHeight : 140,
              child: Stack(
                children: [
                  SingleChildScrollView(
                    controller: _cardsController,
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      0,
                    ),
                    child: Row(
                      children: [
                        HomeOptionCard(
                          title: 'Fun\nGames',
                          imagePath: 'assets/images/fun_games.gif',
                          isSelected: true,
                          width: cardWidth,
                          height: cardHeight,
                          onTap: widget.onFunGamesTap,
                        ),
                        SizedBox(width: cardGap),
                        HomeOptionCard(
                          title: 'Interactive\nContent',
                          imagePath: 'assets/images/interactive_content.gif',
                          width: cardWidth,
                          height: cardHeight,
                          onTap: () => _handleOptionTap('Interactive Content'),
                        ),
                        SizedBox(width: cardGap),
                        HomeOptionCard(
                          title: 'Articles',
                          imagePath: 'assets/images/articles.gif',
                          width: cardWidth,
                          height: cardHeight,
                          onTap: () => _handleOptionTap('Articles'),
                        ),
                        SizedBox(width: cardGap),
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
                  if (!fitAllCards)
                    Positioned(
                      right: 5,
                      top: 48,
                      child: Material(
                        color: Colors.white.withValues(alpha: .94),
                        shape: const CircleBorder(),
                        elevation: 4,
                        child: IconButton(
                          tooltip: 'Scroll to more games and activities',
                          onPressed: _showMoreCards,
                          icon: const Icon(
                            Icons.chevron_right_rounded,
                            color: Color(0xff6429a5),
                          ),
                        ),
                      ),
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
