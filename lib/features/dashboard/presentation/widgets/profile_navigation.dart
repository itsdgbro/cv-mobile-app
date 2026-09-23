import 'package:flutter/material.dart';

class ProfileNavigation extends StatelessWidget {
  const ProfileNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        ProfileNavItem(
          icon: Icons.account_circle_outlined,
          label: 'Profile Info',
          color: Color(0xffffbf59),
          selected: true,
        ),
        ProfileNavItem(
          icon: Icons.notifications_none,
          label: 'Notification',
          color: Color(0xffff6b76),
        ),
        ProfileNavItem(
          icon: Icons.shield_outlined,
          label: 'Security',
          color: Color(0xff45d6aa),
        ),
        ProfileNavItem(
          icon: Icons.help_outline,
          label: 'Help Center',
          color: Colors.black,
        ),
        ProfileNavItem(
          icon: Icons.info_outline,
          label: 'About Chimpvine',
          color: Color(0xff934bd8),
        ),
        ProfileNavItem(
          icon: Icons.logout,
          label: 'Logout',
          color: Color(0xffff5c5c),
        ),
      ],
    );
  }
}

class ProfileNavItem extends StatelessWidget {
  const ProfileNavItem({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.selected = false,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      decoration: BoxDecoration(
        color: selected ? const Color(0xfff2f2f2) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: ListTile(
        dense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
        leading: Icon(icon, color: color, size: 20),
        title: Text(label, style: const TextStyle(fontSize: 13)),
        trailing: const Icon(Icons.chevron_right, size: 20),
      ),
    );
  }
}
