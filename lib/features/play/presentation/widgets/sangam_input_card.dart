import 'package:flutter/material.dart';

import 'package:d_matka/core/constants/app_colors.dart';
import 'package:d_matka/features/play/engine/calculators/ank_calculator.dart';
import 'half_sangam_toggle.dart';
import 'package:d_matka/features/play/engine/validators/game_validator.dart';

class SangamInputCard extends StatefulWidget {
  final bool isHalfSangam;

  final TextEditingController openPannaController;
  final TextEditingController openAnkController;
  final TextEditingController closeAnkController;
  final TextEditingController closePannaController;
  final TextEditingController pointsController;

  final String? openPannaError;
  final String? closePannaError;

  final VoidCallback onChanged;

  const SangamInputCard({
    super.key,
    required this.isHalfSangam,
    required this.openPannaController,
    required this.openAnkController,
    required this.closeAnkController,
    required this.closePannaController,
    required this.pointsController,

    this.openPannaError,
    this.closePannaError,

    required this.onChanged,
  });

  @override
  State<SangamInputCard> createState() => _SangamInputCardState();
}

class _SangamInputCardState extends State<SangamInputCard> {
  HalfSangamMode _mode = HalfSangamMode.openHalf;
  String? _openPannaError;
  String? _closePannaError;
  bool get _openHalf =>
      !widget.isHalfSangam || _mode == HalfSangamMode.openHalf;

  bool get _closeHalf =>
      widget.isHalfSangam && _mode == HalfSangamMode.closeHalf;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary),
      ),
      child: Column(
        children: [
          //--------------------------------------------------
          // HALF SANGAM TOGGLE
          //--------------------------------------------------
          if (widget.isHalfSangam) ...[
            HalfSangamToggle(
              mode: _mode,
              onChanged: (mode) {
                setState(() {
                  _mode = mode;

                  widget.openPannaController.clear();
                  widget.openAnkController.clear();
                  widget.closeAnkController.clear();
                  widget.closePannaController.clear();
                });

                widget.onChanged();
              },
            ),

            const SizedBox(height: 6),
          ],

          //--------------------------------------------------
          // INPUT ROW
          //--------------------------------------------------
          Row(
            children: [
              Expanded(
                flex: 3,
                child: _buildInput(
                  controller: widget.openPannaController,
                  errorText: _openPannaError,
                  label: "Open Panna",
                  enabled: _openHalf,
                  maxLength: 3,
                  onChanged: _openPannaChanged,
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: _openHalf
                    ? _buildCalculatedBox(widget.openAnkController.text)
                    : _buildInput(
                        controller: widget.openAnkController,
                        label: "",
                        enabled: true,
                        maxLength: 1,
                        onChanged: (_) => widget.onChanged(),
                      ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: widget.isHalfSangam
                    ? (_openHalf
                          ? _buildInput(
                              controller: widget.closeAnkController,
                              enabled: true,
                              label: "",
                              maxLength: 1,
                              onChanged: (_) => widget.onChanged(),
                            )
                          : _buildCalculatedBox(widget.closeAnkController.text))
                    : _buildCalculatedBox(widget.closeAnkController.text),
              ),

              const SizedBox(width: 8),

              Expanded(
                flex: 3,
                child: _buildInput(
                  controller: widget.closePannaController,
                  enabled: !widget.isHalfSangam || _closeHalf,
                  label: "Close Panna",
                  errorText: _closePannaError,
                  maxLength: 3,
                  onChanged: _closePannaChanged,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          TextField(
            controller: widget.pointsController,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            decoration: InputDecoration(
              labelText: "Points",
              floatingLabelBehavior: FloatingLabelBehavior.never,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onChanged: (_) => widget.onChanged(),
          ),
        ],
      ),
    );
  }
  //--------------------------------------------------
  // OPEN PANNA CHANGED
  //--------------------------------------------------

  void _openPannaChanged(String value) {
    setState(() {
      _openPannaError = null;

      if (value.length == 3) {
        final validation = GameValidator.validatePanna(value);

        if (validation.isValid) {
          widget.openAnkController.text = AnkCalculator.fromPanna(
            value,
          ).toString();
        } else {
          widget.openAnkController.clear();
          _openPannaError = validation.message;
        }
      } else {
        widget.openAnkController.clear();
      }
    });

    widget.onChanged();
  }

  //--------------------------------------------------
  // CLOSE PANNA CHANGED
  //--------------------------------------------------

  void _closePannaChanged(String value) {
    setState(() {
      _closePannaError = null;

      if (value.length == 3) {
        final validation = GameValidator.validatePanna(value);

        if (validation.isValid) {
          widget.closeAnkController.text = AnkCalculator.fromPanna(
            value,
          ).toString();
        } else {
          widget.closeAnkController.clear();
          _closePannaError = validation.message;
        }
      } else {
        widget.closeAnkController.clear();
      }
    });

    widget.onChanged();
  }

  //--------------------------------------------------
  // INPUT FIELD
  //--------------------------------------------------

  Widget _buildInput({
    required TextEditingController controller,
    required String label,
    required bool enabled,
    required int maxLength,
    required ValueChanged<String> onChanged,

    String? errorText,
  }) {
    return TextField(
      controller: controller,
      enabled: enabled,
      maxLength: maxLength,
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      decoration: InputDecoration(
        hintText: label,
        errorText: errorText,
        floatingLabelBehavior: FloatingLabelBehavior.never,

        counterText: "",
        filled: true,
        fillColor: enabled ? Colors.white : Colors.grey.shade200,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: enabled ? AppColors.primary : Colors.grey.shade400,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
      ),
      onChanged: onChanged,
    );
  }

  //--------------------------------------------------
  // CALCULATED BOX
  //--------------------------------------------------

  Widget _buildCalculatedBox(String value) {
    return Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.green,
        ),
      ),
    );
  }
}
