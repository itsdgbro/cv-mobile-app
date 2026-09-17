import 'package:flutter/material.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Image.asset('assets/images/ChimpVine.png', width: 116),
          const SizedBox(height: 18),
        ],
      );
}
