enum GameType {
  singleAnk,
  jodi,
  singlePanna,
  doublePanna,
  triplePanna,
  dpMotor,
  spMotor,
  spCp,
  dpCp,
  halfSangam,
  fullSangam,
}

extension GameTypeExtension on GameType {
  String get title {
    switch (this) {
      case GameType.singleAnk:
        return "Single Ank";

      case GameType.jodi:
        return "Jodi";

      case GameType.singlePanna:
        return "Single Panna";

      case GameType.doublePanna:
        return "Double Panna";

      case GameType.triplePanna:
        return "Triple Panna";

      case GameType.dpMotor:
        return "DP Motor";

      case GameType.spMotor:
        return "SP Motor";

      case GameType.spCp:
        return "SP CP";

      case GameType.dpCp:
        return "DP CP";

      case GameType.halfSangam:
        return "Half Sangam";

      case GameType.fullSangam:
        return "Full Sangam";
    }
  }

  /// Used while creating Bet objects.
  ///
  /// Example:
  /// Single Ank  -> digit
  /// Jodi        -> jodi
  /// Panna Games -> panna
  String get valueKey {
    switch (this) {
      case GameType.singleAnk:
        return "digit";

      case GameType.jodi:
        return "jodi";

      case GameType.singlePanna:
      case GameType.doublePanna:
      case GameType.triplePanna:
      case GameType.spMotor:
      case GameType.dpMotor:
      case GameType.spCp:
      case GameType.dpCp:
        return "panna";

      case GameType.halfSangam:
      case GameType.fullSangam:
        return "";
    }
  }
}
