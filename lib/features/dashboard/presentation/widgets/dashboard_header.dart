import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_menu.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.isSoundOn,
    required this.onSoundToggle,
    required this.onProfileTap,
  });

  final bool isSoundOn;
  final VoidCallback onSoundToggle;
  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 25,
          top: 15,
          child: Image.asset('assets/images/chimpvine_logo.png', width: 185),
        ),
        Positioned(
          right: 75,
          top: 20,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Welcome Back,',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Bishal Kumar Shrestha',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          right: 20,
          top: 15,
          child: ProfileMenu(
            isSoundOn: isSoundOn,
            onSoundToggle: onSoundToggle,
            onProfileTap: onProfileTap,
          ),
        ),
      ],
    );
  }
}
