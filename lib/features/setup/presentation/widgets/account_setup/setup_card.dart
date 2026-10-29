import 'package:flutter/material.dart';

class SetupCard extends StatelessWidget {
  const SetupCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        elevation: 12,
        shadowColor: Colors.black45,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: const BorderSide(color: Colors.black, width: 1),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 16),
          child: child,
        ),
      );
}
