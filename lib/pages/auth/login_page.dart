import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_dimens.dart';
import 'package:jatra_flow/core/widgets/app_text_field.dart';
import 'package:jatra_flow/core/widgets/form_page_scaffold.dart';
import 'package:jatra_flow/core/widgets/primary_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context)
        .pushNamedAndRemoveUntil('/dashboard', (route) => false);
  }

  void _createAccount() {
    Navigator.pushNamed(context, '/signup');
  }

  void _volunteer() {
    debugPrint('Volunteer button pressed');
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Form(
      key: _formKey,
      child: FormPageScaffold(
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
      ),
    );
  }
}
