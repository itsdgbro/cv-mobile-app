import 'package:flutter/material.dart';

class DashboardDecorations extends StatelessWidget {
  const DashboardDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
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
    );
  }
}
