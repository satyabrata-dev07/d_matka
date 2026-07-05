import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';

class ResultCard extends StatelessWidget {
  final String marketName;
  final String openPanna;
  final String jodi;
  final String closePanna;

  const ResultCard({
    super.key,
    required this.marketName,
    required this.openPanna,
    required this.jodi,
    required this.closePanna,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppDesign.cardRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              marketName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),

            const SizedBox(height: 12),

            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: openPanna,
                    style: const TextStyle(color: Colors.black),
                  ),
                  const TextSpan(
                    text: " - ",
                    style: TextStyle(color: Colors.black54),
                  ),
                  TextSpan(
                    text: jodi,
                    style: const TextStyle(color: AppColors.primary),
                  ),
                  const TextSpan(
                    text: " - ",
                    style: TextStyle(color: Colors.black54),
                  ),
                  TextSpan(
                    text: closePanna,
                    style: const TextStyle(color: Colors.black),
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
