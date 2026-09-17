import 'package:flutter/material.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({super.key, required this.enabled, required this.onPressed, this.label = 'Continue'});

  final bool enabled;
  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: 132,
        child: FilledButton(
          onPressed: enabled ? onPressed : null,
          style: FilledButton.styleFrom(backgroundColor: const Color(0xffff6945), disabledBackgroundColor: const Color(0xffffc4b6)),
          child: Text(label),
        ),
      );
}
