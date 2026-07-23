import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';

enum HalfSangamMode { openHalf, closeHalf }

class HalfSangamToggle extends StatelessWidget {
  final HalfSangamMode mode;

  final ValueChanged<HalfSangamMode> onChanged;

  const HalfSangamToggle({
    super.key,
    required this.mode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(HalfSangamMode.openHalf),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: mode == HalfSangamMode.openHalf
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  "Open Half",
                  style: TextStyle(
                    color: mode == HalfSangamMode.openHalf
                        ? Colors.white
                        : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),

          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(HalfSangamMode.closeHalf),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: mode == HalfSangamMode.closeHalf
                      ? AppColors.primary
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  "Close Half",
                  style: TextStyle(
                    color: mode == HalfSangamMode.closeHalf
                        ? Colors.white
                        : Colors.black87,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
