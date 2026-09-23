import 'package:flutter/material.dart';

import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_field.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: Alignment.center,
          child: Container(
            width: 74,
            height: 74,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xff9549da), width: 3),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/profile.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),
        const ProfileField(label: 'Full Name', value: 'BISHAL KUMAR SHRESTHA'),
        const ProfileField(
          label: 'Mobile Number',
          value: '+977 - 981 - 000 - 0000',
        ),
        const ProfileField(label: 'Email', value: 'stha.bishal21@gmail.com'),
        const ProfileField(
          label: 'Date',
          value: '17 / 07 / 1996',
          suffix: Icons.calendar_month,
        ),
        const ProfileField(
          label: 'Country',
          value: 'Nepal',
          suffix: Icons.keyboard_arrow_down,
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 12,
          runSpacing: 8,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffff684f),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text('Save Changes', style: TextStyle(fontSize: 12)),
            ),
            OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xffff5260),
                foregroundColor: Colors.white,
                side: BorderSide.none,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              child: const Text('Cancel', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ],
    );
  }
}
