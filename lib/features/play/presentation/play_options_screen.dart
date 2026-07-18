import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';

import 'package:d_matka/features/play/models/game_type.dart';
import 'package:d_matka/features/play/presentation/game_play_screen.dart';

import 'package:d_matka/features/play/presentation/widgets/game_option_card.dart';
import 'package:d_matka/features/play/presentation/widgets/session_card.dart';

import 'package:d_matka/shared/widgets/app_top_bar.dart';

class PlayOptionsScreen extends StatelessWidget {
  final String marketName;
  final bool isOpenSession;

  const PlayOptionsScreen({
    super.key,
    required this.marketName,
    required this.isOpenSession,
  });

  static const List<_GameOption> _openGames = [
    _GameOption("Single Ank", GameType.singleAnk),
    _GameOption("Jodi", GameType.jodi),
    _GameOption("Single Panna", GameType.singlePanna),
    _GameOption("Double Panna", GameType.doublePanna),
    _GameOption("Triple Panna", GameType.triplePanna),
    _GameOption("DP Motor", GameType.dpMotor),
    _GameOption("SP Motor", GameType.spMotor),
    _GameOption("SP CP", GameType.spCp),
    _GameOption("DP CP", GameType.dpCp),
    _GameOption("Half Sangam", GameType.halfSangam),
    _GameOption("Full Sangam", GameType.fullSangam),
  ];

  static const List<_GameOption> _closeGames = [
    _GameOption("Single Ank", GameType.singleAnk),
    _GameOption("Single Panna", GameType.singlePanna),
    _GameOption("Double Panna", GameType.doublePanna),
    _GameOption("Triple Panna", GameType.triplePanna),
    _GameOption("DP Motor", GameType.dpMotor),
    _GameOption("SP Motor", GameType.spMotor),
    _GameOption("SP CP", GameType.spCp),
    _GameOption("DP CP", GameType.dpCp),
  ];

  @override
  Widget build(BuildContext context) {
    final games = isOpenSession ? _openGames : _closeGames;
    final timer = isOpenSession ? "01:42:15" : "00:38:42";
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
              timer: timer,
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
                final game = games[index];

                return GameOptionCard(
                  title: game.title,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => GamePlayScreen(
                          marketName: marketName,
                          gameType: game.gameType,
                          isOpenSession: isOpenSession,
                          timer: timer,
                        ),
                      ),
                    );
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

class _GameOption {
  final String title;
  final GameType gameType;

  const _GameOption(this.title, this.gameType);
}
