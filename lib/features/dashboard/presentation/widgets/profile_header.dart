import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          tooltip: 'Back',
        ),
        const Spacer(),
        Image.asset('assets/images/chimpvine_brand.png', width: 170),
        const Spacer(),
        const SizedBox(width: 48),
      ],
    );
  }
}
