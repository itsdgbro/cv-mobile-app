import 'package:flutter/material.dart';

import 'profile_details.dart';
import 'profile_navigation.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Container(
        padding: EdgeInsets.all(isWide ? 14 : 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xff8b3ed6), width: 4),
          boxShadow: const [
            BoxShadow(
              color: Color(0x55000000),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Flex(
          direction: isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: isWide ? 210 : null,
              child: const ProfileNavigation(),
            ),
            if (isWide)
              const SizedBox(width: 18)
            else
              const SizedBox(height: 18),
            Expanded(flex: isWide ? 1 : 0, child: const ProfileDetails()),
          ],
        ),
      ),
    );
  }
}
