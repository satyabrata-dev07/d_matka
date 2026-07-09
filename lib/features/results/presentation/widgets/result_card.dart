import 'package:flutter/material.dart';

import 'package:d_matka/core/theme/app_design.dart';

class ResultCard extends StatelessWidget {
  final String marketName;
  final bool isActive;
  final String result;
  final VoidCallback onTap;

  const ResultCard({
    super.key,
    required this.marketName,
    required this.isActive,
    required this.result,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor = isActive
        ? const Color(0xFF43A047)
        : const Color(0xFFE53935);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.black.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDesign.cardRadius),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppDesign.cardRadius),
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppDesign.cardRadius),
              border: Border.all(color: statusColor, width: 0.8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        color: statusColor,
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        marketName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Center(
                  child: Text(
                    result,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
