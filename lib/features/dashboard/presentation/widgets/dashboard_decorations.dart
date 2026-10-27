import 'package:flutter/material.dart';

class DashboardDecorations extends StatelessWidget {
  const DashboardDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final champWidth = (constraints.maxWidth * 0.11)
            .clamp(70.0, 145.0)
            .toDouble();
        final familyWidth = (constraints.maxWidth * 0.23)
            .clamp(140.0, 220.0)
            .toDouble();

        return Stack(
          children: [
            Positioned(
              left: constraints.maxWidth < 720 ? 20 : 25,
              bottom: 0,
              child: Image.asset('assets/images/champ.png', width: champWidth),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Image.asset(
                'assets/images/family.png',
                width: familyWidth,
              ),
            ),
          ],
        );
      },
    );
  }
}
