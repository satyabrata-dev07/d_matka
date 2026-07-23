import 'package:d_matka/features/play/engine/generators/panna_generator.dart';
import 'package:d_matka/features/play/models/bet.dart';
import 'package:d_matka/features/play/models/game_type.dart';

class BetGenerator {
  const BetGenerator._();

  static List<Bet> generate({
    required GameType gameType,
    required String input,
    required int points,
  }) {
    switch (gameType) {
      //==========================================================
      // SINGLE BET GAMES
      //==========================================================

      case GameType.singleAnk:
      case GameType.jodi:
      case GameType.singlePanna:
      case GameType.doublePanna:
      case GameType.triplePanna:
        return [
          Bet(
            gameType: gameType,
            values: {gameType.valueKey: input},
            points: points,
          ),
        ];

      //==========================================================
      // GENERATED BET GAMES
      //==========================================================

      case GameType.spMotor:
      case GameType.dpMotor:
      case GameType.spCp:
      case GameType.dpCp:
        final pannas = PannaGenerator.generate(
          gameType: gameType,
          input: input,
        );

        return pannas
            .map(
              (panna) => Bet(
                gameType: gameType,
                values: {gameType.valueKey: panna},
                points: points,
              ),
            )
            .toList();

      //==========================================================
      // SANGAM
      //==========================================================

      case GameType.halfSangam:
        final parts = input.split('-');

        return [
          Bet(
            gameType: gameType,
            values: {"open": parts[0], "close": parts[1]},
            points: points,
          ),
        ];

      case GameType.fullSangam:
        final parts = input.split('-');

        return [
          Bet(
            gameType: gameType,
            values: {"open": parts[0], "close": parts[1]},
            points: points,
          ),
        ];
    }
  }

  static int calculateTotalPoints(List<Bet> bets) {
    return bets.fold(0, (sum, bet) => sum + bet.points);
  }
}
