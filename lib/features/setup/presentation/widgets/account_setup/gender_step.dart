import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/brand.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/continue_button.dart';
import 'package:flutter/material.dart';

class GenderStep extends StatelessWidget {
  const GenderStep({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onContinue,
  });

  final String? selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Brand(),
      const Text(
        'Choose Your Gender',
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 20),
      Row(
        children: [
          GenderOption(
            label: 'Male',
            icon: Icons.male,
            color: const Color(0xff7cb5ff),
            selected: selected == 'Male',
            onTap: () => onSelect('Male'),
          ),
          const SizedBox(width: 10),
          GenderOption(
            label: 'Female',
            icon: Icons.female,
            color: const Color(0xffff7094),
            selected: selected == 'Female',
            onTap: () => onSelect('Female'),
          ),
          const SizedBox(width: 10),
          GenderOption(
            label: 'Others',
            icon: Icons.circle_outlined,
            color: Colors.black87,
            selected: selected == 'Others',
            onTap: () => onSelect('Others'),
          ),
        ],
      ),
      const SizedBox(height: 20),
      ContinueButton(enabled: selected != null, onPressed: onContinue),
    ],
  );
}

class GenderOption extends StatelessWidget {
  const GenderOption({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: 92,
        decoration: BoxDecoration(
          border: Border.all(
            color: selected ? const Color(0xffff6945) : const Color(0xffdedede),
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 38),
            const SizedBox(height: 5),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}
