import 'package:flutter/material.dart';

import 'package:d_matka/core/theme/app_design.dart';

class MarketCard extends StatelessWidget {
  final String marketName;
  final bool isOpen;
  final VoidCallback? onTap;

  const MarketCard({
    super.key,
    required this.marketName,
    required this.isOpen,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final statusColor = isOpen
        ? const Color(0xFF2E7D32)
        : const Color(0xFFC62828);

    final statusBackground = isOpen
        ? const Color(0xFFEAF8EC)
        : const Color(0xFFFFEBEE);

    return InkWell(
      borderRadius: BorderRadius.circular(AppDesign.cardRadius),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: AppDesign.cardPadding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppDesign.cardRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                marketName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: statusBackground,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                isOpen ? "OPEN" : "CLOSED",
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
