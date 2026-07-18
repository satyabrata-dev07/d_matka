import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';

class TotalCard extends StatelessWidget {
  final int entryCount;
  final int totalPoints;

  const TotalCard({
    super.key,
    required this.entryCount,
    required this.totalPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withValues(alpha: .30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "SUMMARY",
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),

          const SizedBox(height: 16),

          _SummaryRow(title: "Total Entries", value: entryCount.toString()),

          const SizedBox(height: 12),

          _SummaryRow(
            title: "Total Points",
            value: "$totalPoints Pts",
            highlight: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const _SummaryRow({
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: highlight ? 20 : 17,
            fontWeight: FontWeight.bold,
            color: highlight ? AppColors.primary : Colors.black87,
          ),
        ),
      ],
    );
  }
}
