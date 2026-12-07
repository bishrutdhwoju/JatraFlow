import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/app_theme.dart';
import 'package:jatra_flow/pages/signup_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JatraFlow',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,

      home: const SignupPage(),

      
    );
  }
}