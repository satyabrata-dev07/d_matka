import 'game_type.dart';

/// Represents exactly what the player entered.
///
/// This is used ONLY for UI.
///
/// Example:
/// 7       100
/// 26      200
/// 123456  100
class BetEntry {
  final GameType gameType;

  /// Raw input entered by user.
  final String input;

  /// Points entered by user.
  final int points;

  /// Number of bets generated internally.
  ///
  /// Examples:
  /// Single Ank = 1
  /// Jodi = 1
  /// SP CP = 8
  /// SP Motor = 20
  final int generatedBetCount;

  const BetEntry({
    required this.gameType,
    required this.input,
    required this.points,
    required this.generatedBetCount,
  });

  BetEntry copyWith({
    GameType? gameType,
    String? input,
    int? points,
    int? generatedBetCount,
  }) {
    return BetEntry(
      gameType: gameType ?? this.gameType,
      input: input ?? this.input,
      points: points ?? this.points,
      generatedBetCount: generatedBetCount ?? this.generatedBetCount,
    );
  }
}
