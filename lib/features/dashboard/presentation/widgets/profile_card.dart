import 'package:flutter/material.dart';

import 'profile_details.dart';
import 'profile_navigation.dart';

class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key, required this.isWide});

  final bool isWide;

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  int _section = 0;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 760),
      child: Container(
        padding: EdgeInsets.all(widget.isWide ? 14 : 10),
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
          direction: widget.isWide ? Axis.horizontal : Axis.vertical,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: widget.isWide ? 210 : null,
              child: ProfileNavigation(
                selected: _section,
                onSelected: (section) => setState(() => _section = section),
              ),
            ),
            if (widget.isWide)
              const SizedBox(width: 18)
            else
              const SizedBox(height: 18),
            Expanded(
              flex: widget.isWide ? 1 : 0,
              child: ProfileDetails(
                section: _section,
                onPassword: () => setState(() => _section = 6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
