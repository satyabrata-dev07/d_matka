import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:d_matka/core/constants/app_colors.dart';

class AppInputField extends StatelessWidget {
  final TextEditingController controller;

  final String label;

  final String? hintText;

  final String? errorText;

  final bool enabled;

  final bool readOnly;

  final int? maxLength;

  final TextInputType keyboardType;

  final TextAlign textAlign;

  final ValueChanged<String>? onChanged;

  const AppInputField({
    super.key,
    required this.controller,
    required this.label,
    this.hintText,
    this.errorText,
    this.enabled = true,
    this.readOnly = false,
    this.maxLength,
    this.keyboardType = TextInputType.number,
    this.textAlign = TextAlign.center,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final bool calculated = readOnly && enabled;

    return TextField(
      controller: controller,
      enabled: enabled,
      readOnly: readOnly,
      maxLength: maxLength,
      keyboardType: keyboardType,
      textAlign: textAlign,

      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
      ],

      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w600,
        color: calculated ? Colors.green.shade700 : Colors.black87,
      ),

      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        errorText: errorText,
        counterText: "",

        floatingLabelBehavior: FloatingLabelBehavior.never,

        filled: true,

        fillColor: !enabled
            ? Colors.grey.shade200
            : calculated
            ? const Color(0xFFE8F5E9)
            : Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 14,
        ),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: calculated ? Colors.green : AppColors.primary,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: calculated ? Colors.green : AppColors.primary,
            width: 2,
          ),
        ),

        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),

      onChanged: onChanged,
    );
  }
}
