import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/app_text_styles.dart';
import 'package:jatra_flow/core/widgets/app_text_field.dart';
import 'package:jatra_flow/core/widgets/form_page_scaffold.dart';
import 'package:jatra_flow/core/widgets/primary_button.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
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
    if (!_formKey.currentState!.validate()) return;
    debugPrint(
      'Signup -> name: ${_name.text.trim()}, email: ${_email.text.trim()}, '
      'password: ${'*' * _password.text.length}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: FormPageScaffold(
        barTitle: 'Create account',
        title: 'Create your account',
        subtitle: 'Save your routes and get crowd alerts.',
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
            hint: 'Choose a password',
            helper: 'Use a password you do not use elsewhere.',
            controller: _password,
            obscureText: true,
          ),
          PrimaryButton(label: 'Create account', onPressed: _submit),
          Text(
            'Your location is never stored.',
            textAlign: TextAlign.center,
            style: AppTextStyles.helper,
          ),
          TextButton(
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              } else {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            child: const Text('Already have an account? Log in'),
          ),
        ],
      ),
    );
  }
}
