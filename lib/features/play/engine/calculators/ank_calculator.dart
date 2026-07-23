class AnkCalculator {
  const AnkCalculator._();

  /// Calculates Ank from a 3-digit Panna.
  ///
  /// Example:
  /// 128
  ///
  /// 1+2+8 = 11
  ///
  /// Ank = 1
  static int fromPanna(String panna) {
    if (panna.length != 3) return 0;

    final sum = panna.split('').map(int.parse).reduce((a, b) => a + b);

    return sum % 10;
  }
}
