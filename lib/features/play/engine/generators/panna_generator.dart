import 'package:d_matka/features/play/data/panna_repository.dart';
import 'package:d_matka/features/play/models/game_type.dart';

class PannaGenerator {
  const PannaGenerator._();

  static List<String> generate({
    required GameType gameType,
    required String input,
  }) {
    input = input.replaceAll(' ', '');

    switch (gameType) {
      case GameType.spMotor:
        return _generateSpMotor(input);

      case GameType.dpMotor:
        return _generateDpMotor(input);

      case GameType.spCp:
        return _generateSpCp(input);

      case GameType.dpCp:
        return _generateDpCp(input);

      default:
        return [];
    }
  }

  static List<String> _generateSpMotor(String input) {
    final allowedDigits = input.split('');

    return PannaRepository.madeFromDigits(
      PannaRepository.getSingles(),
      allowedDigits,
    );
  }

  static List<String> _generateDpMotor(String input) {
    final allowedDigits = input.split('');

    return PannaRepository.madeFromDigits(
      PannaRepository.getDoubles(),
      allowedDigits,
    );
  }

  static List<String> _generateSpCp(String input) {
    final requiredDigits = input.split('');

    return PannaRepository.containsAllDigits(
      PannaRepository.getSingles(),
      requiredDigits,
    );
  }

  static List<String> _generateDpCp(String input) {
    final requiredDigits = input.split('');

    return PannaRepository.containsAllDigits(
      PannaRepository.getDoubles(),
      requiredDigits,
    );
  }
}
