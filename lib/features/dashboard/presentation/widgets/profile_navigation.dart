import 'package:flutter/material.dart';

class ProfileNavigation extends StatelessWidget {
  const ProfileNavigation({
    super.key,
    required this.selected,
    required this.onSelected,
  });
  final int selected;
  final ValueChanged<int> onSelected;
  static const labels = [
    'Profile Info',
    'Notification',
    'Security',
    'Help Center',
    'About Chimpvine',
    'Logout',
  ];
  static const icons = [
    Icons.account_circle,
    Icons.notifications,
    Icons.shield,
    Icons.help,
    Icons.info,
    Icons.logout,
  ];
  static const colors = [
    Color(0xffffbf59),
    Color(0xffff6b76),
    Color(0xff45d6aa),
    Colors.black,
    Color(0xff934bd8),
    Color(0xffff5c5c),
  ];

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < labels.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: Material(
            color: selected == i ? const Color(0xfff2f2f2) : Colors.transparent,
            borderRadius: BorderRadius.circular(7),
            child: InkWell(
              borderRadius: BorderRadius.circular(7),
              onTap: () => onSelected(i),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Row(
                  children: [
                    Icon(icons[i], color: colors[i], size: 24),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        labels[i],
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 22),
                  ],
                ),
              ),
            ),
          ),
        ),
    ],
  );
}
