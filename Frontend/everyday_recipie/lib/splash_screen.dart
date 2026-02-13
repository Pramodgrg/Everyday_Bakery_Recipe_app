import 'package:everyday_recipie/screens/auth%20/login_page.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToLogin();
  }

  _navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return Stack(
      children: [
        /// 🔽 BACKGROUND IMAGE
        Positioned.fill(
          child: Image.asset("assets/background2.png", fit: BoxFit.cover),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,

          body: Center(
            child: Image.asset(
              'assets/logo.png',
              height: 300,
              width: 300,
              color: isDarkMode ? Colors.white : null,
            ),
          ),
        ),
      ],
    );
  }
}
