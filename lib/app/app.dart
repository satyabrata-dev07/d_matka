import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import '../features/splash/presentation/splash_screen.dart';

class DMatkaApp extends StatelessWidget {
  const DMatkaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'D Matka',
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
