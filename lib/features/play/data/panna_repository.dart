enum PannaType { single, double, triple }

class PannaRepository {
  const PannaRepository._();

  /// ==========================================================
  /// MASTER PANNA LIST
  /// ==========================================================

  static const List<String> masterPannas = [
    "111",
    "112",
    "113",
    "114",
    "115",
    "116",
    "117",
    "118",
    "119",
    "110",
    "122",
    "123",
    "124",
    "125",
    "126",
    "127",
    "128",
    "129",
    "120",
    "133",
    "134",
    "135",
    "136",
    "137",
    "138",
    "139",
    "130",
    "144",
    "145",
    "146",
    "147",
    "148",
    "149",
    "140",
    "155",
    "156",
    "157",
    "158",
    "159",
    "150",
    "166",
    "167",
    "168",
    "169",
    "160",
    "177",
    "178",
    "179",
    "170",
    "188",
    "189",
    "180",
    "199",
    "190",
    "100",

    "222",
    "223",
    "224",
    "225",
    "226",
    "227",
    "228",
    "229",
    "220",
    "233",
    "234",
    "235",
    "236",
    "237",
    "238",
    "239",
    "230",
    "244",
    "245",
    "246",
    "247",
    "248",
    "249",
    "240",
    "255",
    "256",
    "257",
    "258",
    "259",
    "250",
    "266",
    "267",
    "268",
    "269",
    "260",
    "277",
    "278",
    "279",
    "270",
    "288",
    "289",
    "280",
    "299",
    "290",
    "200",

    "333",
    "334",
    "335",
    "336",
    "337",
    "338",
    "339",
    "330",
    "344",
    "345",
    "346",
    "347",
    "348",
    "349",
    "340",
    "355",
    "356",
    "357",
    "358",
    "359",
    "350",
    "366",
    "367",
    "368",
    "369",
    "360",
    "377",
    "378",
    "379",
    "370",
    "388",
    "389",
    "380",
    "399",
    "390",
    "300",

    "444",
    "445",
    "446",
    "447",
    "448",
    "449",
    "440",
    "455",
    "456",
    "457",
    "458",
    "459",
    "450",
    "466",
    "467",
    "468",
    "469",
    "460",
    "477",
    "478",
    "479",
    "470",
    "488",
    "489",
    "480",
    "499",
    "490",
    "400",

    "555",
    "556",
    "557",
    "558",
    "559",
    "550",
    "566",
    "567",
    "568",
    "569",
    "560",
    "577",
    "578",
    "579",
    "570",
    "588",
    "589",
    "580",
    "599",
    "590",
    "500",

    "666",
    "667",
    "668",
    "669",
    "660",
    "677",
    "678",
    "679",
    "670",
    "688",
    "689",
    "680",
    "699",
    "690",
    "600",

    "777",
    "778",
    "779",
    "770",
    "788",
    "789",
    "780",
    "799",
    "790",
    "700",

    "888",
    "889",
    "880",
    "899",
    "890",
    "800",

    "999",
    "990",
    "900",

    "000",
  ];

  /// ==========================================================
  /// BASIC VALIDATION
  /// ==========================================================

  static bool isValid(String panna) {
    return masterPannas.contains(panna);
  }

  static PannaType? getType(String panna) {
    if (!isValid(panna)) return null;

    final uniqueDigits = panna.split('').toSet().length;

    switch (uniqueDigits) {
      case 1:
        return PannaType.triple;

      case 2:
        return PannaType.double;

      case 3:
        return PannaType.single;

      default:
        return null;
    }
  }

  static bool isSingle(String panna) => getType(panna) == PannaType.single;

  static bool isDouble(String panna) => getType(panna) == PannaType.double;

  static bool isTriple(String panna) => getType(panna) == PannaType.triple;

  /// ==========================================================
  /// PANNA LISTS
  /// ==========================================================

  static List<String> getSingles() {
    return masterPannas.where(isSingle).toList();
  }

  static List<String> getDoubles() {
    return masterPannas.where(isDouble).toList();
  }

  static List<String> getTriples() {
    return masterPannas.where(isTriple).toList();
  }

  /// ==========================================================
  /// FILTERS
  /// ==========================================================

  /// Used by SP CP / DP CP
  ///
  /// Example:
  /// Input = 24
  ///
  /// Returns:
  /// 124
  /// 234
  /// 240
  /// 245
  /// ...
  static List<String> containsAllDigits(
    List<String> pannas,
    List<String> requiredDigits,
  ) {
    return pannas.where((panna) {
      return requiredDigits.every((digit) => panna.contains(digit));
    }).toList();
  }

  /// Used by SP Motor / DP Motor
  ///
  /// Example:
  /// Input = 123456
  ///
  /// Returns every panna made ONLY
  /// from these digits.
  static List<String> madeFromDigits(
    List<String> pannas,
    List<String> allowedDigits,
  ) {
    return pannas.where((panna) {
      return panna.split('').every((digit) => allowedDigits.contains(digit));
    }).toList();
  }
}
