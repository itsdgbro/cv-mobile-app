import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/brand.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/continue_button.dart';
import 'package:flutter/material.dart';

class AccountStepView extends StatelessWidget {
  const AccountStepView({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Brand(),
          const Text('Sign in', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          const TextField(decoration: InputDecoration(labelText: 'Email address', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          const TextField(obscureText: true, decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          ContinueButton(enabled: true, label: 'Continue', onPressed: onContinue),
          TextButton(onPressed: onContinue, child: const Text('New here? Create an account')),
          const Divider(),
          OutlinedButton.icon(onPressed: onContinue, icon: const Icon(Icons.g_mobiledata), label: const Text('Continue with Google')),
          const SizedBox(height: 8),
          OutlinedButton.icon(onPressed: onContinue, icon: const Icon(Icons.apple), label: const Text('Continue with Apple')),
        ],
      );
}
