import 'dart:async';

import 'package:flutter/material.dart';

import 'app_alert.dart';

class AppAlertService {
  static void showError(BuildContext context, String message) {
    _show(
      context: context,
      message: message,
      icon: Icons.error_outline_rounded,
      borderColor: Colors.red,
      textColor: Colors.red,
    );
  }

  static void showSuccess(BuildContext context, String message) {
    _show(
      context: context,
      message: message,
      icon: Icons.check_circle_outline_rounded,
      borderColor: Colors.green,
      textColor: Colors.green,
    );
  }

  static void _show({
    required BuildContext context,
    required String message,
    required IconData icon,
    required Color borderColor,
    required Color textColor,
  }) {
    final overlay = Overlay.of(context);

    late OverlayEntry entry;

    entry = OverlayEntry(
      builder: (context) {
        return SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.only(top: 24, left: 16, right: 16),
              child: AppAlert(
                message: message,
                borderColor: borderColor,
                textColor: textColor,
                icon: icon,
              ),
            ),
          ),
        );
      },
    );

    overlay.insert(entry);

    Timer(const Duration(seconds: 2), () {
      entry.remove();
    });
  }
}
