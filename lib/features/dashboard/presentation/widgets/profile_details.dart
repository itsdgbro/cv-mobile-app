import 'package:flutter/material.dart';
import 'package:chimpvine_mobile_app/features/dashboard/presentation/widgets/profile_field.dart';

class ProfileDetails extends StatefulWidget {
  const ProfileDetails({
    super.key,
    required this.section,
    required this.onPassword,
  });
  final int section;
  final VoidCallback onPassword;
  @override
  State<ProfileDetails> createState() => _ProfileDetailsState();
}

class _ProfileDetailsState extends State<ProfileDetails> {
  final toggles = <bool>[true, false, true, true, false, false];
  bool faqTab = true;

  @override
  Widget build(BuildContext context) {
    switch (widget.section) {
      case 1:
        return Column(
          children: [
            _switch('App Updates', 0),
            _switch('News & Promotion', 1),
            _switch('New Tips Available', 2),
          ],
        );
      case 2:
        return Column(
          children: [
            _switch('Remember Me', 3),
            _switch('Biometric ID', 4),
            _switch('Face ID', 5),
            _row('Two Factor Authentication', Icons.chevron_right),
            const SizedBox(height: 18),
            OutlinedButton(
              onPressed: widget.onPassword,
              child: const Text('Change your password'),
            ),
          ],
        );
      case 3:
        return _help();
      case 4:
        return Column(
          children: [
            const SizedBox(height: 8),
            const Icon(Icons.verified_user, color: Color(0xff713bea), size: 46),
            const Text(
              'Chimpvine v1.0',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            for (final item in [
              'Privacy Policy',
              'Accessibility',
              'Feedback',
              'Visit our website',
              'Follow us on social media',
            ])
              _row(item, Icons.chevron_right),
          ],
        );
      case 6:
        return _password();
      default:
        return _profile();
    }
  }

  Widget _profile() => Column(
    children: [
      Stack(
        clipBehavior: Clip.none,
        children: [
          const CircleAvatar(
            radius: 29,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 26,
              backgroundImage: AssetImage('assets/images/profile.png'),
            ),
          ),
          Positioned(
            right: -1,
            bottom: -1,
            child: Container(
              width: 15,
              height: 15,
              decoration: BoxDecoration(
                color: const Color(0xff934bd8),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 9),
            ),
          ),
        ],
      ),
      const SizedBox(height: 4),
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
      const SizedBox(height: 8),
      Row(
        children: [
          FilledButton(
            onPressed: () => _message('Profile saved'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xffff653d),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            child: const Text('Save Changes'),
          ),
          const Spacer(),
          FilledButton(
            onPressed: () => _message('Changes canceled'),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xfff34a53),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 9),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            child: const Text('Cancel'),
          ),
        ],
      ),
    ],
  );

  Widget _switch(String title, int index) => SwitchListTile(
    title: Text(title, style: const TextStyle(fontSize: 14)),
    value: toggles[index],
    activeThumbColor: const Color(0xffff853e),
    onChanged: (value) => setState(() => toggles[index] = value),
  );
  Widget _row(String title, IconData icon) => ListTile(
    dense: true,
    title: Text(title, style: const TextStyle(fontSize: 14)),
    trailing: Icon(icon),
  );

  Widget _help() => Column(
    children: [
      Row(
        children: [
          Expanded(child: _tab('FAQ', true)),
          const SizedBox(width: 10),
          Expanded(child: _tab('Contact Us', false)),
        ],
      ),
      const SizedBox(height: 10),
      if (faqTab) ...[
        for (final entry in const [
          (
            'What is Chimpvine?',
            'Chimpvine is an educational platform that offers educational games and interactive content for children in Pre-K to Grade 5.',
          ),
          (
            'How do I subscribe to Chimpvine?',
            'Choose a plan from your account and follow the secure checkout steps.',
          ),
          (
            'How does Chimpvine benefit my child?',
            'Children learn through age-appropriate games, practice, and feedback.',
          ),
          (
            'What can I find on Chimpvine?',
            'Explore learning games, quizzes, stories, and other interactive content.',
          ),
        ])
          ExpansionTile(
            title: Text(entry.$1, style: const TextStyle(fontSize: 13)),
            initiallyExpanded: entry.$1 == 'What is Chimpvine?',
            children: [
              Padding(padding: const EdgeInsets.all(12), child: Text(entry.$2)),
            ],
          ),
      ] else ...[
        for (final item in const [
          ('WhatsApp', Icons.chat, Color(0xff4caf50)),
          ('LinkedIn', Icons.business, Color(0xff0877b9)),
          ('Facebook', Icons.facebook, Color(0xff1877f2)),
          ('X / Twitter', Icons.close, Colors.black),
          ('Instagram', Icons.camera_alt, Color(0xffd5488c)),
        ])
          Card(
            child: ListTile(
              leading: Icon(item.$2, color: item.$3),
              title: Text(item.$1),
              onTap: () => _message('${item.$1} contact'),
            ),
          ),
      ],
    ],
  );

  Widget _tab(String label, bool isFaq) => FilledButton(
    onPressed: () => setState(() => faqTab = isFaq),
    style: FilledButton.styleFrom(
      backgroundColor: faqTab == isFaq ? const Color(0xffff853e) : Colors.white,
      foregroundColor: faqTab == isFaq ? Colors.white : const Color(0xffff853e),
    ),
    child: Text(label),
  );

  Widget _password() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final label in [
        'Old Password',
        'New Password',
        'Re-type New Password',
      ])
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: TextField(
            obscureText: true,
            decoration: InputDecoration(
              labelText: label,
              border: const OutlineInputBorder(),
              isDense: true,
            ),
          ),
        ),
      Center(
        child: FilledButton(
          onPressed: () => _message('Password updated'),
          child: const Text('Confirm'),
        ),
      ),
    ],
  );
  void _message(String value) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(value)));
}
