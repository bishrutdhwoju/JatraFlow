import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_text_styles.dart';
import 'package:jatra_flow/widgets/app_text_field.dart';
import 'package:jatra_flow/widgets/form_page_scaffold.dart';
import 'package:jatra_flow/widgets/primary_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    // UI only for now: no auth, just log what was submitted (password hidden).
    debugPrint(
      'Signup -> name: ${_name.text.trim()}, email: ${_email.text.trim()}, '
      'password: ${'*' * _password.text.length}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormPageScaffold(
      barTitle: 'Create account',
      title: 'Create your account',
      subtitle:
          'Visitors can browse without one. An account lets you save a route and get alerts.',
      children: [
        AppTextField(
          label: 'Name',
          hint: 'Your name',
          controller: _name,
          keyboardType: TextInputType.name,
        ),
        AppTextField(
          label: 'Email',
          hint: 'name@example.com',
          controller: _email,
          keyboardType: TextInputType.emailAddress,
        ),
        AppTextField(
          label: 'Password',
          hint: 'Password',
          helper: 'Use a password you do not use elsewhere.',
          controller: _password,
          obscureText: true,
        ),
        PrimaryButton(label: 'Create account', onPressed: _submit),
        Text('Your location is never stored.', style: AppTextStyles.helper),
      ],
    );
  }
}
