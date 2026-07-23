import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/features/play/models/bet_entry.dart';
import 'package:d_matka/features/play/models/game_type.dart';
import 'package:d_matka/features/play/engine/calculators/ank_calculator.dart';

class BetTile extends StatelessWidget {
  final BetEntry entry;
  final VoidCallback onDelete;

  const BetTile({super.key, required this.entry, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFD4AF37)..withValues(alpha: .25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          /// Delete Button
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onDelete,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.delete_outline,
                color: Colors.red.shade700,
                size: 20,
              ),
            ),
          ),

          const SizedBox(width: 14),

          /// User Input
          Expanded(
            child: Text(
              _displayInput(),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),

          /// Generated Bet Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .10),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "×${entry.generatedBetCount}",
              style: TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 14),

          /// Points
          Text(
            "${entry.points}",
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  String _displayInput() {
    switch (entry.gameType) {
      case GameType.halfSangam:
        {
          final parts = entry.input.split('-');

          if (parts.length != 2) return entry.input;

          // Open Half
          if (parts[0].length == 3) {
            final openAnk = AnkCalculator.fromPanna(parts[0]);

            return "${parts[0]}-$openAnk${parts[1]}";
          }

          // Close Half
          final closeAnk = AnkCalculator.fromPanna(parts[1]);

          return "${parts[0]}$closeAnk-${parts[1]}";
        }

      case GameType.fullSangam:
        {
          final parts = entry.input.split('-');

          if (parts.length != 2) return entry.input;

          final openAnk = AnkCalculator.fromPanna(parts[0]);

          final closeAnk = AnkCalculator.fromPanna(parts[1]);

          return "${parts[0]}-$openAnk$closeAnk-${parts[1]}";
        }

      default:
        return entry.input;
    }
  }
}
