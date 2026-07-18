import 'package:flutter/material.dart';

import 'package:d_matka/core/theme/app_design.dart';

class SessionCard extends StatelessWidget {
  final String marketName;
  final bool isOpenSession;
  final String timer;

  const SessionCard({
    super.key,
    required this.marketName,
    required this.isOpenSession,
    required this.timer,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor = isOpenSession
        ? const Color(0xFF43A047)
        : const Color(0xFFE53935);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppDesign.cardRadius),
        border: Border.all(color: statusColor, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$marketName ${isOpenSession ? "OPEN" : "CLOSE"}",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: statusColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.access_time_rounded, color: statusColor, size: 20),

              const SizedBox(width: 8),

              Text(
                timer,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
