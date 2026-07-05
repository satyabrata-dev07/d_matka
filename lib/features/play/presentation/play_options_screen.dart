import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class PlayOptionsScreen extends StatelessWidget {
  const PlayOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: const AppTopBar(title: "Play Options"),

      body: const Center(
        child: Text(
          "Play Options Coming Soon",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
