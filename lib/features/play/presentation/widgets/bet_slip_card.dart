import 'package:flutter/material.dart';

import 'package:d_matka/features/play/models/bet_entry.dart';

import 'bet_tile.dart';

class BetSlipCard extends StatelessWidget {
  final List<BetEntry> entries;
  final ValueChanged<int> onDelete;
  final VoidCallback onViewAll;

  const BetSlipCard({
    super.key,
    required this.entries,
    required this.onDelete,
    required this.onViewAll,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFD4AF37), // Gold
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(50, 0, 0, 0)..withValues(alpha: .05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          //--------------------------------------------------
          // Header
          //--------------------------------------------------
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFFD4AF37),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    "Bet Slip",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                if (entries.isNotEmpty)
                  TextButton(
                    onPressed: onViewAll,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "View All",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        SizedBox(width: 3),
                        Icon(Icons.arrow_forward_ios_rounded, size: 13),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          //--------------------------------------------------
          // Empty State
          //--------------------------------------------------
          if (entries.isEmpty)
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 42,
                      color: Colors.grey.shade400,
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "No Bets Added Yet",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Enter number and points,\nthen tap ADD.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
            )
          //--------------------------------------------------
          // Bet List
          //--------------------------------------------------
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),

                /// newest first
                itemCount: entries.length,

                itemBuilder: (_, index) {
                  final entry = entries[entries.length - 1 - index];

                  final realIndex = entries.length - 1 - index;

                  return BetTile(
                    entry: entry,
                    onDelete: () => onDelete(realIndex),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
