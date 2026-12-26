import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_dimens.dart';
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
    // UI navigation only. Authentication will be added later.
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/dashboard', (route) => false);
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
    final colors = Theme.of(context).colorScheme;
    return FormPageScaffold(
      showBrand: true,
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

        PrimaryButton(label: 'Log in', onPressed: _login),

        SizedBox(
          height: AppDimens.buttonHeight,
          child: OutlinedButton(
            onPressed: _createAccount,
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.primary,
              side: BorderSide(color: colors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppDimens.radius),
              ),
            ),
            child: const Text('Create an account'),
          ),
        ),
        TextButton(
          onPressed: _volunteer,
          child: const Text('Volunteer? Join with an invite code'),
        ),
      ],
    );
  }
}
