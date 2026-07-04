import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import 'widgets/splash_loader.dart';
import 'widgets/splash_logo.dart';
import 'widgets/splash_title.dart';
import '../../auth/presentation/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        _visible = true;
      });
    });

    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_background.png',
              fit: BoxFit.cover,
            ),
          ),

          // Main Content
          SafeArea(
            child: Align(
              alignment: const Alignment(0, -0.15),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DMatkaSplashLogo(visible: _visible),

                    const SizedBox(height: 30),

                    const SplashTitle(),

                    const SizedBox(height: 55),

                    const SplashLoader(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
