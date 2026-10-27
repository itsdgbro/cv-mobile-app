import 'package:flutter/material.dart';

class ProfileMenu extends StatefulWidget {
  final bool isSoundOn;
  final double avatarSize;
  final bool compact;
  final VoidCallback onSoundToggle;
  final VoidCallback onProfileTap;
  final VoidCallback onSettingsTap;

  const ProfileMenu({
    super.key,
    required this.isSoundOn,
    required this.avatarSize,
    required this.compact,
    required this.onSoundToggle,
    required this.onProfileTap,
    required this.onSettingsTap,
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
            onTap: () {
              if (isHovered) {
                widget.onProfileTap();
              } else {
                setState(() => isHovered = true);
              }
            },
            child: Container(
              width: widget.avatarSize,
              height: widget.avatarSize,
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
              width: widget.compact ? 66 : 105,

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
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: widget.compact ? 2 : 6,
                      ),

                      child: Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          widget.isSoundOn ? 'Sound On 🔊' : 'Sound Off 🔇',

                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: widget.compact ? 8 : 12,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // SETTINGS
                  InkWell(
                    onTap: widget.onSettingsTap,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: widget.compact ? 2 : 6,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Settings',
                          style: TextStyle(
                            color: Colors.deepPurple,
                            fontSize: widget.compact ? 8 : 12,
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

                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: widget.compact ? 2 : 6,
                      ),

                      child: Align(
                        alignment: Alignment.centerLeft,

                        child: Text(
                          'Logout',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: widget.compact ? 8 : 12,
                          ),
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
