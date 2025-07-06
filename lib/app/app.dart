import 'package:flutter/material.dart';
import 'app_theme.dart';
import '../modules/auth/welcome_screen.dart';
import '../modules/auth/login_screen.dart';
import '../modules/auth/register_screen.dart';
import '../modules/auth/forgot_password_screen.dart';
import '../modules/home/home_screen.dart';
import '../modules/translate/translate_screen.dart';
import '../modules/scan/scan_screen.dart';
import '../modules/explore/explore_screen.dart';
import '../modules/profile/profile_screen.dart';
import '../modules/notifications/notifications_screen.dart';

class ULenguageApp extends StatelessWidget {
  const ULenguageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ULenguage',
      theme: appTheme,
      debugShowCheckedModeBanner: false,
      initialRoute: '/welcome',
      routes: {
        '/welcome': (_) => const WelcomeScreen(),
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/forgot-password': (_) => const ForgotPasswordScreen(),
        '/home': (_) => const HomeScreen(),
        '/translate': (_) => const TranslateScreen(),
        '/scan': (_) => const ScanScreen(),
        '/explore': (_) => const ExploreScreen(),
        '/profile': (_) => const ProfileScreen(),
        '/notifications': (_) => const NotificationsScreen(),
      },
    );
  }
}
