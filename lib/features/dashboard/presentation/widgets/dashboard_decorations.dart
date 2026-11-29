import 'package:flutter/material.dart';

class DashboardDecorations extends StatelessWidget {
  const DashboardDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final landscape = constraints.maxWidth > constraints.maxHeight;
        final champWidth = landscape ? 68.0 : 100.0;
        final familyWidth = landscape ? 114.0 : 170.0;

        return Stack(
          children: [
            Positioned(
              left: constraints.maxWidth < 720 ? 20 : 25,
              bottom: 0,
              child: Image.asset('assets/images/champ.png', width: champWidth),
            ),
            Positioned(
              right: 12,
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
