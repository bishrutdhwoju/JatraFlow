
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/pages/onboarding/onboarding_3_page.dart';
import 'package:jatra_flow/pages/auth/login_page.dart';
import 'package:jatra_flow/core/widgets/onboarding_layout.dart';

class Onboarding2Page extends StatelessWidget {
  const Onboarding2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      image: 'assets/images/onboarding/onboarding_2.png',
      title: 'Find the best place to watch',
      description:
          'Ranked viewpoints and a route that avoids closed and Critical streets.',
      pageIndex: 1,
      buttonText: 'Next',
      onNext: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const Onboarding3Page(),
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
