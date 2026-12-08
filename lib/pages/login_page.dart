
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_text_styles.dart';
import 'package:jatra_flow/widgets/app_text_field.dart';
import 'package:jatra_flow/widgets/form_page_scaffold.dart';
import 'package:jatra_flow/widgets/primary_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    // UI only for now.
    debugPrint('Login -> email: ${_email.text.trim()}');
  }

  void _createAccount() {
    Navigator.pushNamed(context, '/signup');
  }

  void _volunteer() {
    // UI only for now.
    debugPrint('Volunteer button pressed');
  }

  @override
  Widget build(BuildContext context) {
    return FormPageScaffold(
      barTitle: 'Log in',
      title: 'Welcome back',
      subtitle: 'Log in to save routes and get alerts.',
      children: [
        AppTextField(
          label: 'Email',
          hint: 'name@example.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
        ),

        AppTextField(
          label: 'Password',
          hint: 'Password',
          controller: _password,
          obscureText: true,
        ),

        PrimaryButton(
          label: 'Log in',
          onPressed: _login,
        ),

        SizedBox(
          width: double.infinity,
          height: 46,
          child: OutlinedButton(
            onPressed: _createAccount,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2D3E75),
              side: const BorderSide(
                color: Color(0xFFDCD3C2),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text(
              'Create an account',
              style: AppTextStyles.label.copyWith(
                color: const Color(0xFF2D3E75),
              ),
            ),
          ),
        ),

        SizedBox(
          width: double.infinity,
          height: 46,
          child: OutlinedButton(
            onPressed: _volunteer,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF2D3E75),
              side: const BorderSide(
                color: Color(0xFFDCD3C2),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            child: Text(
              'Volunteer? Join with an invite code',
              style: AppTextStyles.label.copyWith(
                color: const Color(0xFF2D3E75),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
