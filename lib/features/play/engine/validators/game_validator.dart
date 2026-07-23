import 'package:d_matka/features/play/data/panna_repository.dart';
import 'package:d_matka/features/play/models/game_type.dart';
import 'package:d_matka/features/play/models/validation_result.dart';

class GameValidator {
  const GameValidator._();

  static ValidationResult validate({
    required GameType gameType,
    required String input,
  }) {
    input = input.trim().replaceAll(' ', '');

    switch (gameType) {
      case GameType.singleAnk:
        return _validateSingleAnk(input);

      case GameType.jodi:
        return _validateJodi(input);

      case GameType.singlePanna:
        return _validateSinglePanna(input);

      case GameType.doublePanna:
        return _validateDoublePanna(input);

      case GameType.triplePanna:
        return _validateTriplePanna(input);

      case GameType.spMotor:
        return _validateMotor(input);

      case GameType.dpMotor:
        return _validateMotor(input);

      case GameType.spCp:
        return _validateCp(input);

      case GameType.dpCp:
        return _validateCp(input);

      case GameType.halfSangam:
        return _validateHalfSangam(input);

      case GameType.fullSangam:
        return _validateFullSangam(input);
    }
  }

  //==========================================================
  // SINGLE ANK
  //==========================================================

  static ValidationResult _validateSingleAnk(String value) {
    if (!RegExp(r'^\d$').hasMatch(value)) {
      return const ValidationResult.invalid("Enter a valid Ank (0-9)");
    }

    return const ValidationResult.valid();
  }

  //==========================================================
  // JODI
  //==========================================================

  static ValidationResult _validateJodi(String value) {
    if (!RegExp(r'^\d{2}$').hasMatch(value)) {
      return const ValidationResult.invalid("Enter a valid Jodi");
    }

    return const ValidationResult.valid();
  }

  //==========================================================
  // SINGLE PANNA
  //==========================================================

  static ValidationResult _validateSinglePanna(String value) {
    if (!PannaRepository.isSingle(value)) {
      return const ValidationResult.invalid("Invalid Single Panna");
    }

    return const ValidationResult.valid();
  }

  //==========================================================
  // DOUBLE PANNA
  //==========================================================

  static ValidationResult _validateDoublePanna(String value) {
    if (!PannaRepository.isDouble(value)) {
      return const ValidationResult.invalid("Invalid Double Panna");
    }

    return const ValidationResult.valid();
  }

  //==========================================================
  // TRIPLE PANNA
  //==========================================================

  static ValidationResult _validateTriplePanna(String value) {
    if (!PannaRepository.isTriple(value)) {
      return const ValidationResult.invalid("Invalid Triple Panna");
    }

    return const ValidationResult.valid();
  }
  //==========================================================
  // ANY PANNA
  //==========================================================

  static ValidationResult validatePanna(String value) {
    if (!PannaRepository.isValid(value)) {
      return const ValidationResult.invalid("Invalid Panna");
    }

    return const ValidationResult.valid();
  }
  //==========================================================
  // MOTOR
  //==========================================================

  static ValidationResult _validateMotor(String value) {
    if (!RegExp(r'^\d{5,10}$').hasMatch(value)) {
      return const ValidationResult.invalid("Enter 5-10 digits");
    }

    final digits = value.split('');

    if (digits.toSet().length != digits.length) {
      return const ValidationResult.invalid("Duplicate digits are not allowed");
    }

    return const ValidationResult.valid();
  }

  //==========================================================
  // CP
  //==========================================================

  static ValidationResult _validateCp(String value) {
    if (!RegExp(r'^\d{2}$').hasMatch(value)) {
      return const ValidationResult.invalid("Enter a valid CP");
    }

    final a = int.parse(value[0]);
    final b = int.parse(value[1]);

    if (a >= b) {
      return const ValidationResult.invalid(
        "First digit must be smaller than second",
      );
    }

    return const ValidationResult.valid();
  } //==========================================================
  // HALF SANGAM
  //==========================================================

  static ValidationResult _validateHalfSangam(String value) {
    final parts = value.split('-');

    if (parts.length != 2) {
      return const ValidationResult.invalid("Format: 123-4 or 4-123");
    }

    final first = parts[0];
    final second = parts[1];

    final firstIsPanna = PannaRepository.isValid(first);
    final secondIsPanna = PannaRepository.isValid(second);

    final firstIsAnk = RegExp(r'^\d$').hasMatch(first);
    final secondIsAnk = RegExp(r'^\d$').hasMatch(second);

    // Open Panna - Close Ank
    if (firstIsPanna && secondIsAnk) {
      return const ValidationResult.valid();
    }

    // Open Ank - Close Panna
    if (firstIsAnk && secondIsPanna) {
      return const ValidationResult.valid();
    }

    return const ValidationResult.invalid("Use: 123-4 or 4-123");
  }

  //==========================================================
  // FULL SANGAM
  //==========================================================

  static ValidationResult _validateFullSangam(String value) {
    final parts = value.split('-');

    if (parts.length != 2) {
      return const ValidationResult.invalid("Format: 123-456");
    }

    if (!PannaRepository.isValid(parts[0])) {
      return const ValidationResult.invalid("Invalid Open Panna");
    }

    if (!PannaRepository.isValid(parts[1])) {
      return const ValidationResult.invalid("Invalid Close Panna");
    }

    return const ValidationResult.valid();
  }
}
