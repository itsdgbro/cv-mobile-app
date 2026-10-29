import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/brand.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/continue_button.dart';
import 'package:flutter/material.dart';

class CountryStep extends StatelessWidget {
  const CountryStep({super.key, required this.selected, required this.onSelect, required this.onContinue});

  final String? selected;
  final ValueChanged<String> onSelect;
  final VoidCallback onContinue;
  static const _countries = [('🇬🇧', 'United Kingdom'), ('🇩🇪', 'Germany'), ('🇪🇸', 'Spain'), ('🇧🇷', 'Brazil'), ('🇺🇸', 'USA'), ('🇳🇵', 'Nepal')];

  @override
  Widget build(BuildContext context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Brand(),
          const Text('Choose Your Country', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) => Wrap(
              spacing: 8,
              runSpacing: 2,
              children: [
                for (final country in _countries)
                  SizedBox(
                    width: (constraints.maxWidth - 8) / 2,
                    child: RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      visualDensity: VisualDensity.compact,
                      value: country.$2,
                      groupValue: selected,
                      activeColor: const Color(0xffff6945),
                      onChanged: (value) => onSelect(value!),
                      title: Text(
                        '${country.$1}  ${country.$2}',
                        style: const TextStyle(fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ContinueButton(enabled: selected != null, onPressed: onContinue),
        ],
      );
}
