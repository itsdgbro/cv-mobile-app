import 'package:chimpvine_mobile_app/features/setup/presentation/screens/intro_screen.dart';
import 'package:flutter/material.dart';

class NotificationPermissionScreen extends StatefulWidget {
  const NotificationPermissionScreen({super.key});

  @override
  State<NotificationPermissionScreen> createState() =>
      _NotificationPermissionScreenState();
}

class _NotificationPermissionScreenState
    extends State<NotificationPermissionScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // WHOLE SCREEN BACKGROUND IMAGE
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),

        // PERMISSION CONTAINER ON TOP
        child: Center(
          child: Container(
            width: 440,
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'NOTIFICATION PERMISSION',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                Image.asset('assets/images/notification.png', height: 90),

                const SizedBox(height: 8),

                const Text(
                  'We need permission to use your\n'
                  'notification in order to send\n'
                  'and receive data',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 12),

                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const IntroScreen(),
                      ),
                    );
                  },
                  child: const Text('Continue'),
                ),

                const SizedBox(height: 8),

                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Maybe Later'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
