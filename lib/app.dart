import 'package:jatra_flow/pages/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/themes/theme_data.dart';
import 'package:jatra_flow/pages/login_page.dart';
import 'package:jatra_flow/pages/signup_page.dart';
import 'package:jatra_flow/pages/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JatraFlow',
      debugShowCheckedModeBanner: false,
      theme: getApplicationTheme(),

      home: const SplashScreen(),

      routes: {
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
      },
    );
  }
}
