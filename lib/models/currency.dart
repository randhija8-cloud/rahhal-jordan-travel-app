class Currency {
  const Currency(this.code, this.name, this.symbol, this.perJod);

  final String code;
  final String name;
  final String symbol;

  /// How many units of this currency equal one Jordanian dinar.
  final double perJod;
}
