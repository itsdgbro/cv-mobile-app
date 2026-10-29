import 'package:flutter/material.dart';

class ContinueButton extends StatelessWidget {
  const ContinueButton({
    super.key,
    required this.enabled,
    required this.onPressed,
    this.label = 'Continue',
    this.fullWidth = false,
    this.compact = false,
  });

  final bool enabled;
  final VoidCallback onPressed;
  final String label;
  final bool fullWidth;
  final bool compact;

  @override
  Widget build(BuildContext context) => SizedBox(
        width: fullWidth ? double.infinity : 132,
        child: FilledButton(
          onPressed: enabled ? onPressed : null,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xffff6945),
            disabledBackgroundColor: const Color(0xffffc4b6),
            minimumSize: Size(0, compact ? 30 : 48),
            padding: compact ? EdgeInsets.zero : null,
            tapTargetSize: compact ? MaterialTapTargetSize.shrinkWrap : null,
            visualDensity: compact ? VisualDensity.compact : null,
          ),
          child: Text(label),
        ),
      );
}
