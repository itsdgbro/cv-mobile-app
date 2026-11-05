import 'package:flutter/material.dart';

class DashboardDecorations extends StatelessWidget {
  const DashboardDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final landscape = constraints.maxWidth > constraints.maxHeight;
        final champWidth = landscape ? 58.0 : 86.0;
        final familyWidth = landscape ? 88.0 : 135.0;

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
