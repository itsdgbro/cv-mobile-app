import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_menu.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({
    super.key,
    required this.isSoundOn,
    required this.onSoundToggle,
    required this.onProfileTap,
    required this.onSettingsTap,
  });

  final bool isSoundOn;
  final VoidCallback onSoundToggle;
  final VoidCallback onProfileTap;
  final VoidCallback onSettingsTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 720;
        final avatarSize = (constraints.maxWidth * 0.055)
            .clamp(compact ? 34.0 : 44.0, compact ? 40.0 : 52.0)
            .toDouble();
        final logoWidth = (constraints.maxWidth * 0.20)
            .clamp(120.0, 185.0)
            .toDouble();

        return Stack(
          children: [
            Positioned(
              left: compact ? 20 : 25,
              top: 8,
              child: Image.asset(
                'assets/images/chimpvine_brand.png',
                width: logoWidth,
                color: Colors.white,
                colorBlendMode: BlendMode.srcIn,
              ),
            ),
            Positioned(
              right: avatarSize + 26,
              top: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Welcome Back,',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: compact ? 10 : 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Bishal Kumar Shrestha',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: compact ? 9 : 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 18,
              top: 8,
              child: ProfileMenu(
                isSoundOn: isSoundOn,
                avatarSize: avatarSize,
                compact: compact,
                onSoundToggle: onSoundToggle,
                onProfileTap: onProfileTap,
                onSettingsTap: onSettingsTap,
              ),
            ),
          ],
        );
      },
    );
  }
}
