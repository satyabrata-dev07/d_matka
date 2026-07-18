import 'game_type.dart';

class Bet {
  final GameType gameType;

  /// Stores game-specific values.
  /// Examples:
  /// Single Ank  -> {"digit":"7"}
  /// Jodi        -> {"jodi":"25"}
  /// Half Sangam -> {"openPanna":"128","closeAnk":"7"}
  final Map<String, dynamic> values;

  final int points;

  const Bet({
    required this.gameType,
    required this.values,
    required this.points,
  });
}
