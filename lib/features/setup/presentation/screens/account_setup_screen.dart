import 'package:chimpvine_mobile_app/features/setup/presentation/screens/earth_landing_screen.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/account_step_view.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/country_step.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/gender_step.dart';
import 'package:chimpvine_mobile_app/features/setup/presentation/widgets/account_setup/setup_card.dart';
import 'package:flutter/material.dart';

class AccountSetupScreen extends StatefulWidget {
  const AccountSetupScreen({super.key});

  @override
  State<AccountSetupScreen> createState() => _AccountSetupScreenState();
}

class _AccountSetupScreenState extends State<AccountSetupScreen> {
  _AccountStep _step = _AccountStep.gender;
  String? _gender;
  String? _country;

  void _next() {
    setState(() {
      _step = switch (_step) {
        _AccountStep.gender => _AccountStep.country,
        _AccountStep.country => _AccountStep.account,
        _AccountStep.account => _AccountStep.account,
      };
    });
  }

  void _finish() {
    Navigator.of(
      context,
    ).pushReplacement(
      MaterialPageRoute(builder: (_) => const EarthLandingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/fantasyscene.png', fit: BoxFit.cover),
          ColoredBox(color: Colors.indigo.withValues(alpha: 0.22)),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: SetupCard(
                    child: switch (_step) {
                      _AccountStep.gender => GenderStep(
                        selected: _gender,
                        onSelect: (value) => setState(() => _gender = value),
                        onContinue: _next,
                      ),
                      _AccountStep.country => CountryStep(
                        selected: _country,
                        onSelect: (value) => setState(() => _country = value),
                        onContinue: _next,
                      ),
                      _AccountStep.account => AccountStepView(
                        onContinue: _finish,
                      ),
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _AccountStep { gender, country, account }
