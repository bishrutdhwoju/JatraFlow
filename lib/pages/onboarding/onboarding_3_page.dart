
import 'package:jatra_flow/pages/auth/signup_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/widgets/onboarding_layout.dart';

class Onboarding3Page extends StatelessWidget {
  const Onboarding3Page({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingLayout(
      image: 'assets/images/onboarding/onboarding_3.png',
      title: 'Stay ahead of the crowd',
      description:
          'Get alerts for busy streets and the procession schedule. Volunteers report in two taps.',
      pageIndex: 2,
      buttonText: 'Get started',
      showSkip: false,
      showLogin: true,
      onNext: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const SignupPage(),
          ),
        );
      },
    );
  }
}
