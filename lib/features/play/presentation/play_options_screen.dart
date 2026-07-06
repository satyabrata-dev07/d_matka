import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';
import 'package:d_matka/features/play/presentation/widgets/game_option_card.dart';
import 'package:d_matka/features/play/presentation/widgets/session_card.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class PlayOptionsScreen extends StatelessWidget {
  final String marketName;

  const PlayOptionsScreen({super.key, required this.marketName});

  @override
  Widget build(BuildContext context) {
    // Temporary. Later this will come from backend/business logic.
    final bool isOpenSession = true;

    final List<String> games = isOpenSession
        ? [
            "Single Ank",
            "Jodi",
            "Single Panna",
            "Double Panna",
            "Triple Panna",
            "DP Motor",
            "SP Motor",
            "SP CP",
            "DP CP",
            "Half Sangam",
            "Full Sangam",
          ]
        : [
            "Single Ank",
            "Single Panna",
            "Double Panna",
            "Triple Panna",
            "DP Motor",
            "SP Motor",
            "SP CP",
            "DP CP",
          ];

    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppTopBar(title: marketName),

      body: SingleChildScrollView(
        padding: AppDesign.screenPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppDesign.gap16,

            SessionCard(
              marketName: marketName,
              isOpenSession: isOpenSession,
              timer: "01:42:15",
            ),

            const SizedBox(height: 20),

            const Text(
              "Play Games",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: games.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 2.4,
              ),
              itemBuilder: (context, index) {
                return GameOptionCard(
                  title: games[index],
                  onTap: () {
                    // Navigation to each game screen will be added later.
                  },
                );
              },
            ),

            AppDesign.gap20,
          ],
        ),
      ),
    );
  }
}
