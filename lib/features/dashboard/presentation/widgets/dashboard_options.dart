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
          child: Stack(
            children: [
              SingleChildScrollView(
                controller: _cardsController,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: const EdgeInsets.fromLTRB(25, 0, 56, 0),
                child: Row(
                  children: [
                    HomeOptionCard(
                      title: 'Fun\nGames',
                      imagePath: 'assets/images/fun_games.gif',
                      isSelected: true,
                      width: 190,
                      height: 120,
                      onTap: widget.onFunGamesTap,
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
  }
}
