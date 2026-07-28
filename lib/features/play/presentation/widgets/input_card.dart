import 'package:flutter/material.dart';

import 'package:d_matka/shared/widgets/app_input_field.dart';

class InputCard extends StatelessWidget {
  final TextEditingController numberController;
  final TextEditingController pointsController;

  final String label;
  final String? errorText;

  final int maxLength;

  final ValueChanged<String> onNumberChanged;
  final ValueChanged<String> onPointsChanged;

  const InputCard({
    super.key,
    required this.numberController,
    required this.pointsController,
    required this.label,
    required this.errorText,
    required this.maxLength,
    required this.onNumberChanged,
    required this.onPointsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD4AF37)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: AppInputField(
              controller: numberController,
              label: label,
              hintText: "Enter Number",
              errorText: errorText,
              maxLength: maxLength,
              onChanged: onNumberChanged,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: AppInputField(
              controller: pointsController,
              label: "Points",
              hintText: "Enter Points",
              maxLength: 6,
              onChanged: onPointsChanged,
            ),
          ),
        ],
      ),
    );
  }
}
