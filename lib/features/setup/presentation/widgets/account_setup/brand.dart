import 'package:flutter/material.dart';

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      ColorFiltered(
        colorFilter: const ColorFilter.mode(Color(0xff6535ff), BlendMode.srcIn),
        child: Image.asset('assets/images/CV-Logo.png', width: 138),
      ),
      const SizedBox(height: 14),
    ],
  );
}
