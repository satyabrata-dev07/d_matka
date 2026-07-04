import 'package:flutter/material.dart';

class DMatkaSplashLogo extends StatelessWidget {
  final bool visible;

  const DMatkaSplashLogo({super.key, required this.visible});

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeOut,

      child: AnimatedScale(
        scale: visible ? 1 : 0.9,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeOut,

        child: Image.asset(
          'assets/images/logo.png',
          width: 200,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
