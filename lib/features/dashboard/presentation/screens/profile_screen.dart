import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import '../widgets/profile_navigation.dart';
import '../widgets/profile_details.dart';
import '../widgets/dashboard_decorations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.initialSection = 0});
  final int initialSection;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late int section = widget.initialSection;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= 700;
    return Scaffold(
      body: Container(
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImageFiltered(
              imageFilter: ui.ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
              child: Image.asset(
                'assets/images/background3.png',
                fit: BoxFit.cover,
              ),
            ),
            const IgnorePointer(child: DashboardDecorations()),
            SafeArea(
              child: Column(
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(wide ? 22 : 8, 8, 18, 12),
                child: Row(
                  children: [
                    if (wide)
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.menu, color: Color(0xffff8f32)),
                      )
                    else
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    Expanded(
                      child: SizedBox(
                        height: wide ? 68 : 48,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Image.asset(
                              'assets/images/ChimpVineLogo.png',
                              width: wide
                                  ? (size.width - 500)
                                        .clamp(200, 290)
                                        .toDouble()
                                  : 160,
                              height: wide ? 68 : 48,
                              fit: BoxFit.contain,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                      maxWidth: wide ? 130 : 112,
                                    ),
                                    child: Text(
                                      'Welcome Back,\nBishal Kumar Shrestha',
                                      textAlign: TextAlign.right,
                                      style: TextStyle(
                                        color: Colors.white.withValues(
                                          alpha: .98,
                                        ),
                                        fontWeight: FontWeight.w600,
                                        fontSize: wide ? 15 : 11,
                                        height: 1.1,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: wide ? 10 : 8),
                                  CircleAvatar(
                                    backgroundImage: const AssetImage(
                                      'assets/images/profile.png',
                                    ),
                                    radius: wide ? 24 : 22,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 500,
                      maxHeight: 270,
                    ),
                    child: Container(
                      margin: EdgeInsets.fromLTRB(wide ? 4 : 12, 4, 12, 18),
                      padding: EdgeInsets.all(wide ? 12 : 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: const Color(0xff934bd8),
                          width: 4,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors400,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: wide
                          ? Row(
                              children: [
                                SizedBox(
                                  width: 170,
                                  child: SingleChildScrollView(
                                    child: ProfileNavigation(
                                      selected: section,
                                      onSelected: _select,
                                    ),
                                  ),
                                ),
                                const VerticalDivider(
                                  width: 22,
                                  thickness: 1,
                                  color: Color(0xffdddddd),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      12,
                                      8,
                                      10,
                                      8,
                                    ),
                                    child: SingleChildScrollView(
                                      child: ProfileDetails(
                                        section: section,
                                        onPassword: () => _openSection(6),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                SizedBox(
                                  height: 104,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 4,
                                    ),
                                    child: Wrap(
                                      alignment: WrapAlignment.center,
                                      runAlignment: WrapAlignment.center,
                                      spacing: 4,
                                      runSpacing: 0,
                                      children: [
                                        for (
                                          var i = 0;
                                          i < ProfileNavigation.labels.length;
                                          i++
                                        )
                                          SizedBox(
                                            width:
                                                (MediaQuery.sizeOf(
                                                      context,
                                                    ).width -
                                                    48) /
                                                3,
                                            child: TextButton(
                                              onPressed: () => _select(i),
                                              style: TextButton.styleFrom(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                    ),
                                                visualDensity:
                                                    VisualDensity.compact,
                                              ),
                                              child: Text(
                                                ProfileNavigation.labels[i],
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: section == i
                                                      ? const Color(0xff934bd8)
                                                      : Colors.black87,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                                const Divider(height: 1),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: SingleChildScrollView(
                                      child: ProfileDetails(
                                        section: section,
                                        onPassword: () => _openSection(6),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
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
      ),
    );
  }

  void _select(int index) {
    if (index == 5) {
      showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Logout'),
          content: const Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(this.context);
              },
              child: const Text('Yes, Logout'),
            ),
          ],
        ),
      );
      return;
    }
    _openSection(index);
  }

  void _openSection(int index) {
    if (index == section) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ProfileScreen(initialSection: index),
      ),
    );
  }
}

const Colors400 = Color(0x55000000);
