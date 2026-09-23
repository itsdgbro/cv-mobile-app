import 'package:flutter/material.dart';

class ProfileMenu extends StatefulWidget {
  final bool isSoundOn;
  final VoidCallback onSoundToggle;
  final VoidCallback onProfileTap;

  const ProfileMenu({
    super.key,
    required this.isSoundOn,
    required this.onSoundToggle,
    required this.onProfileTap,
  });

  @override
  State<ProfileMenu> createState() => _ProfileMenuState();
}

class _ProfileMenuState extends State<ProfileMenu> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,

      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },

      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // PROFILE LOGO
          GestureDetector(
            onTap: widget.onProfileTap,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                border: Border.all(color: Colors.white, width: 2),
              ),
              padding: const EdgeInsets.all(3),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),

          // HOVER MENU
          if (isHovered)
            Container(
              margin: const EdgeInsets.only(top: 5),
              width: 105,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(2),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),

              child: Column(
                children: [
                  // SOUND
                  InkWell(
                    onTap: widget.onSoundToggle,

                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),

                      child: Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          widget.isSoundOn ? 'Sound On 🔊' : 'Sound Off 🔇',

                          style: const TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // SETTINGS
                  InkWell(
                    onTap: () {
                      print('Settings clicked');
                    },

                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),

                      child: Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          'Settings',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // LOGOUT
                  InkWell(
                    onTap: () {
                      print('Logout clicked');
                    },

                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),

                      child: Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          'Logout',
                          style: TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
