import 'package:flutter/material.dart';
import '../widgets/profile_navigation.dart';
import '../widgets/profile_details.dart';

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
    final wide = MediaQuery.sizeOf(context).width >= 700;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Spacer(),
                    Image.asset('assets/images/chimpvine_logo.png', width: 165),
                    const Spacer(),
                    const CircleAvatar(
                      backgroundImage: AssetImage('assets/images/profile.png'),
                      radius: 23,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Text(
                  'Welcome Back, Bishal Kumar Shrestha',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .95),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 900,
                      maxHeight: 650,
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      padding: const EdgeInsets.all(10),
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
                                  width: 205,
                                  child: SingleChildScrollView(
                                    child: ProfileNavigation(
                                      selected: section,
                                      onSelected: _select,
                                    ),
                                  ),
                                ),
                                const VerticalDivider(width: 18),
                                Expanded(
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.all(12),
                                    child: ProfileDetails(
                                      section: section,
                                      onPassword: () => _openSection(6),
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: [
                                SizedBox(
                                  height: 53,
                                  child: ListView(
                                    scrollDirection: Axis.horizontal,
                                    children: [
                                      for (
                                        var i = 0;
                                        i < ProfileNavigation.labels.length;
                                        i++
                                      )
                                        TextButton(
                                          onPressed: () => _select(i),
                                          child: Text(
                                            ProfileNavigation.labels[i],
                                            style: TextStyle(
                                              color: section == i
                                                  ? const Color(0xff934bd8)
                                                  : Colors.black87,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                const Divider(height: 1),
                                Expanded(
                                  child: SingleChildScrollView(
                                    padding: const EdgeInsets.all(12),
                                    child: ProfileDetails(
                                      section: section,
                                      onPassword: () => _openSection(6),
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
