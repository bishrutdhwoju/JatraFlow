
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/pages/onboarding/onboarding_2_page.dart';
import 'package:jatra_flow/core/widgets/onboarding_layout.dart';
import 'package:jatra_flow/pages/auth/login_page.dart';

class Onboarding1Page extends StatelessWidget {
  const Onboarding1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      image: 'assets/images/onboarding/onboarding_1.png',
      title: "See every street's crowd, live",
      description:
          'Live crowd levels for every lane, so you never walk into a packed street.',
      pageIndex: 0,
      buttonText: 'Next',
      onNext: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const Onboarding2Page(),
          ),
        );
      },
      onSkip: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const LoginPage(),
          ),
        );
      },
    );
  }
}
