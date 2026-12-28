import 'package:jatra_flow/pages/visitor/dashboard/dashboard_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:jatra_flow/core/theme/theme_data.dart';
import 'package:jatra_flow/pages/auth/login_page.dart';
import 'package:jatra_flow/pages/auth/signup_page.dart';
import 'package:jatra_flow/pages/splash/splash_screen.dart';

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
