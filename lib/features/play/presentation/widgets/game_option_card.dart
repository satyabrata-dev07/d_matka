import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/core/theme/app_design.dart';

class GameOptionCard extends StatefulWidget {
  final String title;
  final VoidCallback onTap;

  const GameOptionCard({super.key, required this.title, required this.onTap});

  @override
  State<GameOptionCard> createState() => _GameOptionCardState();
}

class _GameOptionCardState extends State<GameOptionCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      duration: const Duration(milliseconds: 120),
      scale: _pressed ? 0.97 : 1.0,
      curve: Curves.easeOut,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppDesign.cardRadius),
          border: Border.all(
            color: _pressed ? const Color(0xFFC79A00) : AppColors.primary,
            width: 0.8,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: _pressed ? 0.14 : 0.08),
              blurRadius: _pressed ? 14 : 8,
              offset: Offset(0, _pressed ? 6 : 3),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(AppDesign.cardRadius),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppDesign.cardRadius),

            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,

            onHighlightChanged: (value) {
              setState(() {
                _pressed = value;
              });
            },

            onTap: widget.onTap,

            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Text(
                  widget.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
