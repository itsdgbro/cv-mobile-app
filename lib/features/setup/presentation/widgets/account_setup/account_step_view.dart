import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/brand.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/continue_button.dart';
import 'package:flutter/material.dart';

class AccountStepView extends StatefulWidget {
  const AccountStepView({super.key, required this.onContinue});

  final VoidCallback onContinue;

  @override
  State<AccountStepView> createState() => _AccountStepViewState();
}

class _AccountStepViewState extends State<AccountStepView> {
  bool _signUp = true;
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const Brand(),
      _ModeSwitch(
        signUp: _signUp,
        onChanged: (value) => setState(() => _signUp = value),
      ),
      const SizedBox(height: 13),
      LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth >= 390
            ? _WideForm(
                signUp: _signUp,
                rememberMe: _rememberMe,
                onRememberMeChanged: (value) =>
                    setState(() => _rememberMe = value),
                onContinue: widget.onContinue,
              )
            : _NarrowForm(
                signUp: _signUp,
                rememberMe: _rememberMe,
                onRememberMeChanged: (value) =>
                    setState(() => _rememberMe = value),
                onContinue: widget.onContinue,
              ),
      ),
    ],
  );
}

class _ModeSwitch extends StatelessWidget {
  const _ModeSwitch({required this.signUp, required this.onChanged});

  final bool signUp;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    width: 156,
    height: 30,
    decoration: BoxDecoration(
      color: const Color(0xffdddddd),
      borderRadius: BorderRadius.circular(18),
    ),
    child: Row(
      children: [
        _ModeOption(
          label: 'Sign Up',
          selected: signUp,
          onTap: () => onChanged(true),
        ),
        _ModeOption(
          label: 'Sign In',
          selected: !signUp,
          onTap: () => onChanged(false),
        ),
      ],
    ),
  );
}

class _ModeOption extends StatelessWidget {
  const _ModeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          border: selected
              ? Border.all(color: const Color(0xffdddddd), width: 1.5)
              : null,
        ),
        child: Text(label, style: const TextStyle(fontSize: 10)),
      ),
    ),
  );
}

class _WideForm extends StatelessWidget {
  const _WideForm({
    required this.signUp,
    required this.rememberMe,
    required this.onRememberMeChanged,
    required this.onContinue,
  });

  final bool signUp;
  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Column(
            children: [
              _EntryField(
                hint: signUp
                    ? 'Enter your username'
                    : 'Enter your email address',
              ),
              if (signUp) ...[
                const SizedBox(height: 8),
                const _EntryField(hint: 'Enter your parent email address'),
              ],
              const SizedBox(height: 8),
              const _EntryField(hint: 'Enter your Password', obscure: true),
              if (!signUp) ...[
                const SizedBox(height: 6),
                _SignInOptions(
                  rememberMe: rememberMe,
                  onRememberMeChanged: onRememberMeChanged,
                  compact: true,
                ),
              ],
              const SizedBox(height: 8),
              ContinueButton(
                enabled: true,
                label: 'Continue',
                onPressed: onContinue,
                fullWidth: true,
                compact: true,
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        const VerticalDivider(width: 1, thickness: 1, color: Color(0xff777777)),
        SizedBox(
          width: 20,
          child: Center(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: const Text('OR', style: TextStyle(fontSize: 9)),
            ),
          ),
        ),
        Expanded(
          child: Column(
            children: [
              _SocialButton.google(onPressed: onContinue),
              const SizedBox(height: 8),
              _SocialButton.apple(onPressed: onContinue),
              const SizedBox(height: 18),
              const Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontSize: 9,
                    color: Colors.black,
                    height: 1.45,
                  ),
                  children: [
                    TextSpan(text: 'By Continuing, you agree to our\n'),
                    TextSpan(
                      text: 'terms of service',
                      style: TextStyle(
                        color: Color(0xff6b35ff),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'privacy policy',
                      style: TextStyle(
                        color: Color(0xff6b35ff),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(text: '.'),
                  ],
                ),
                textAlign: TextAlign.left,
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _NarrowForm extends StatelessWidget {
  const _NarrowForm({
    required this.signUp,
    required this.rememberMe,
    required this.onRememberMeChanged,
    required this.onContinue,
  });

  final bool signUp;
  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      _EntryField(
        hint: signUp ? 'Enter your username' : 'Enter your email address',
      ),
      if (signUp) ...[
        const SizedBox(height: 8),
        const _EntryField(hint: 'Enter your parent email address'),
      ],
      const SizedBox(height: 8),
      const _EntryField(hint: 'Enter your Password', obscure: true),
      if (!signUp) ...[
        const SizedBox(height: 6),
        _SignInOptions(
          rememberMe: rememberMe,
          onRememberMeChanged: onRememberMeChanged,
        ),
      ],
      const SizedBox(height: 8),
      ContinueButton(
        enabled: true,
        label: 'Continue',
        onPressed: onContinue,
        fullWidth: true,
        compact: true,
      ),
      const SizedBox(height: 8),
      const Text('OR', style: TextStyle(fontSize: 10)),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(child: _SocialButton.google(onPressed: onContinue)),
          const SizedBox(width: 8),
          Expanded(child: _SocialButton.apple(onPressed: onContinue)),
        ],
      ),
      const SizedBox(height: 12),
      const Text.rich(
        TextSpan(
          style: TextStyle(fontSize: 10, color: Colors.black, height: 1.4),
          children: [
            TextSpan(text: 'By continuing, you agree to our '),
            TextSpan(
              text: 'terms of service',
              style: TextStyle(
                color: Color(0xff6b35ff),
                decoration: TextDecoration.underline,
              ),
            ),
            TextSpan(text: ' and '),
            TextSpan(
              text: 'privacy policy',
              style: TextStyle(
                color: Color(0xff6b35ff),
                decoration: TextDecoration.underline,
              ),
            ),
            TextSpan(text: '.'),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

class _SignInOptions extends StatelessWidget {
  const _SignInOptions({
    required this.rememberMe,
    required this.onRememberMeChanged,
    this.compact = false,
  });

  final bool rememberMe;
  final ValueChanged<bool> onRememberMeChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox(
        width: compact ? 16 : 20,
        height: compact ? 18 : 22,
        child: Checkbox(
          value: rememberMe,
          onChanged: (value) => onRememberMeChanged(value ?? false),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
          activeColor: const Color(0xffff653d),
          side: const BorderSide(color: Color(0xff777777)),
        ),
      ),
      const SizedBox(width: 3),
      GestureDetector(
        onTap: () => onRememberMeChanged(!rememberMe),
        child: Text(
          'Remember Me',
          style: TextStyle(fontSize: compact ? 8 : 10, color: Colors.black),
        ),
      ),
      const Spacer(),
      GestureDetector(
        onTap: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Forgot Password?'),
            content: const Text(
              'Please contact support to reset your password.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        ),
        child: Text(
          'Forgot Password ?',
          style: TextStyle(
            fontSize: compact ? 8 : 10,
            color: const Color(0xffff4f32),
          ),
        ),
      ),
    ],
  );
}

class _EntryField extends StatelessWidget {
  const _EntryField({required this.hint, this.obscure = false});

  final String hint;
  final bool obscure;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 30,
    child: TextField(
      obscureText: obscure,
      style: const TextStyle(fontSize: 10),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 9, color: Color(0xffaaaaaa)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xff555555)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xff6b35ff), width: 1.5),
        ),
      ),
    ),
  );
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });
  final Widget icon;
  final String label;
  final VoidCallback onPressed;

  factory _SocialButton.google({required VoidCallback onPressed}) =>
      _SocialButton(
        icon: Text(
          'G',
          style: TextStyle(
            color: Color(0xff4285f4),
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
        label: 'Continue with Google',
        onPressed: onPressed,
      );

  factory _SocialButton.apple({required VoidCallback onPressed}) =>
      _SocialButton(
        icon: Icon(Icons.apple, size: 14, color: Colors.black),
        label: 'Continue with Apple',
        onPressed: onPressed,
      );

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 30,
    width: double.infinity,
    child: OutlinedButton.icon(
      onPressed: onPressed,
      icon: icon,
      label: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 9, color: Color(0xffaaaaaa)),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black,
        side: const BorderSide(color: Color(0xff555555)),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        shape: const StadiumBorder(),
      ),
    ),
  );
}
