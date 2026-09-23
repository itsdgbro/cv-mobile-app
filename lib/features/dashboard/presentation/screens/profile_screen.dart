import 'package:flutter/material.dart';

import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_details.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_navigation.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background3.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Builder(
            builder: (context) {
              final contentWidth = MediaQuery.sizeOf(context).width - 48;
              final isWide = contentWidth >= 650;
              final cardWidth = contentWidth.clamp(0.0, 760.0).toDouble();

              return SizedBox(
                width: double.infinity,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            tooltip: 'Back',
                          ),
                          const Spacer(),
                          Image.asset(
                            'assets/images/chimpvine_logo.png',
                            width: 170,
                          ),
                          const Spacer(),
                          const SizedBox(width: 48),
                        ],
                      ),
                      const SizedBox(height: 28),
                      ConstrainedBox(
                        constraints: BoxConstraints.tightFor(width: cardWidth),
                        child: Container(
                          padding: EdgeInsets.all(isWide ? 14 : 10),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                              color: const Color(0xff8b3ed6),
                              width: 4,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x55000000),
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: isWide
                              ? const Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SizedBox(
                                      width: 210,
                                      child: ProfileNavigation(),
                                    ),
                                    SizedBox(width: 18),
                                    Expanded(child: ProfileDetails()),
                                  ],
                                )
                              : const Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    ProfileNavigation(),
                                    SizedBox(height: 18),
                                    ProfileDetails(),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
