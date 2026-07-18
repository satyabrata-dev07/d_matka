import 'package:flutter/material.dart';

import 'number_input.dart';
import 'points_input.dart';

class InputCard extends StatelessWidget {
  final TextEditingController numberController;
  final TextEditingController pointsController;

  final String label;
  final String? errorText;

  final ValueChanged<String> onNumberChanged;
  final ValueChanged<String> onPointsChanged;

  const InputCard({
    super.key,
    required this.numberController,
    required this.pointsController,
    required this.label,
    required this.errorText,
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
        border: Border.all(color: Color(0xFFD4AF37)),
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
          Row(
            children: [
              Expanded(
                child: NumberInput(
                  controller: numberController,
                  label: "Number",
                  errorText: errorText,
                  onChanged: onNumberChanged,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: PointsInput(
                  controller: pointsController,
                  onChanged: onPointsChanged,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
