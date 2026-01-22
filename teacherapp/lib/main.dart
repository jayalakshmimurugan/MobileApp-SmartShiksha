import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const DietTeacherApp());
}

class DietTeacherApp extends StatelessWidget {
  const DietTeacherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DIET Teacher App',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF9F9FB),
        primaryColor: const Color(0xFF7E57C2),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
