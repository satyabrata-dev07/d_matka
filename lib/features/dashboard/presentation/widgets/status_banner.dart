import 'package:flutter/material.dart';

import 'package:d_matka/core/theme/app_design.dart';

enum BannerType { success, warning, error, info }

class StatusBanner extends StatelessWidget {
  final String message;
  final BannerType type;

  const StatusBanner({
    super.key,
    required this.message,
    this.type = BannerType.success,
  });

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color borderColor;
    Color textColor;
    IconData icon;

    switch (type) {
      case BannerType.success:
        backgroundColor = const Color(0xFFEAF8EC);
        borderColor = const Color(0xFF4CAF50);
        textColor = const Color(0xFF2E7D32);
        icon = Icons.check_circle_rounded;
        break;

      case BannerType.warning:
        backgroundColor = const Color(0xFFFFF8E1);
        borderColor = const Color(0xFFFFB300);
        textColor = const Color(0xFFF57C00);
        icon = Icons.warning_rounded;
        break;

      case BannerType.error:
        backgroundColor = const Color(0xFFFFEBEE);
        borderColor = const Color(0xFFE53935);
        textColor = const Color(0xFFC62828);
        icon = Icons.error_rounded;
        break;

      case BannerType.info:
        backgroundColor = const Color(0xFFE3F2FD);
        borderColor = const Color(0xFF2196F3);
        textColor = const Color(0xFF1565C0);
        icon = Icons.info_rounded;
        break;
    }

    return Container(
      width: double.infinity,
      padding: AppDesign.cardPadding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDesign.cardRadius),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
