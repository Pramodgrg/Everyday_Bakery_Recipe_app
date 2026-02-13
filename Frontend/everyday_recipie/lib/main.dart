import 'package:everyday_recipie/provider/theme_provider.dart';
import 'package:everyday_recipie/screens/home_page.dart';
import 'package:everyday_recipie/splash_screen.dart';
import 'package:everyday_recipie/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Theme Demo',
      theme: lightTheme().copyWith(
        textTheme: GoogleFonts.rubikTextTheme(Theme.of(context).textTheme),
      ),
      darkTheme: darkTheme().copyWith(
        textTheme: GoogleFonts.rubikTextTheme(Theme.of(context).textTheme),
      ),
      themeMode: themeProvider.themeMode,
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
      routes: {'/home': (context) => const Homepage()},
    );
  }
}
