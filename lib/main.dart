import 'package:flutter/material.dart';
import 'package:foodlify/features/auth/presentation/onboarding/get_started.dart';
import 'package:foodlify/features/dashboard/presentation/pages/dashboard/dashboard.dart';
import 'package:foodlify/features/dashboard/presentation/pages/nav/home_nav_widget.dart';
import 'package:foodlify/features/dashboard/presentation/pages/profile/profile_page.dart';
import 'features/auth/presentation/pages/splash_screen.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodlify APP',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        inputDecorationTheme: const InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black),
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
