import 'package:flutter/material.dart';

import 'package:d_matka/features/play/models/bet_entry.dart';
import 'package:d_matka/features/play/presentation/widgets/bet_tile.dart';
import 'package:d_matka/shared/widgets/app_top_bar.dart';

class BetSlipScreen extends StatefulWidget {
  final List<BetEntry> entries;
  final ValueChanged<int> onDelete;

  const BetSlipScreen({
    super.key,
    required this.entries,
    required this.onDelete,
  });

  @override
  State<BetSlipScreen> createState() => _BetSlipScreenState();
}

class _BetSlipScreenState extends State<BetSlipScreen> {
  int get _totalPoints {
    return widget.entries.fold(
      0,
      (total, entry) => total + (entry.generatedBetCount * entry.points),
    );
  }

  void _deleteBet(int index) {
    widget.onDelete(index);

    setState(() {
      // Rebuild after parent list has been updated.
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F2),

      appBar: const AppTopBar(title: "Bet Slip"),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: widget.entries.isEmpty
                  ? const Center(
                      child: Text(
                        "No Bets Added",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: widget.entries.length,
                      itemBuilder: (context, index) {
                        // Newest entry first.
                        final realIndex = widget.entries.length - 1 - index;

                        final entry = widget.entries[realIndex];

                        return BetTile(
                          entry: entry,
                          onDelete: () => _deleteBet(realIndex),
                        );
                      },
                    ),
            ),

            Container(
              width: double.infinity,
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFD4AF37).withValues(alpha: 0.40),
                ),
              ),
              child: Column(
                children: [
                  _SummaryRow(
                    label: "Total Entries",
                    value: widget.entries.length.toString(),
                  ),

                  const SizedBox(height: 12),

                  _SummaryRow(
                    label: "Total Points",
                    value: "$_totalPoints Pts",
                    highlight: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: highlight ? 20 : 17,
            fontWeight: FontWeight.bold,
            color: highlight ? const Color(0xFFD4AF37) : Colors.black87,
          ),
        ),
      ],
    );
  }
}
