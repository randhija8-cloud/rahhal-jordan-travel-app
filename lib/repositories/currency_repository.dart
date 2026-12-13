import 'package:rahhal/models/currency.dart';

abstract class CurrencyRepository {
  List<Currency> all();
  Currency byCode(String code);
  double convert(double amount, String from, String to);
}

/// Singleton with sample exchange rates. The JOD/USD, USD/SAR and USD/AED
/// links are pegged; EUR and GBP are indicative only.
class CurrencyRepositoryImpl implements CurrencyRepository {
  CurrencyRepositoryImpl._internal();
  static final CurrencyRepositoryImpl _instance =
      CurrencyRepositoryImpl._internal();
  factory CurrencyRepositoryImpl() => _instance;

  static const List<Currency> _currencies = [
    Currency('JOD', 'Jordanian dinar', 'JD', 1.0),
    Currency('USD', 'US dollar', r'$', 1.41),
    Currency('EUR', 'Euro', '€', 1.30),
    Currency('GBP', 'British pound', '£', 1.11),
    Currency('SAR', 'Saudi riyal', 'SR', 5.29),
    Currency('AED', 'UAE dirham', 'AED', 5.18),
  ];

  @override
  List<Currency> all() => _currencies;

  @override
  Currency byCode(String code) =>
      _currencies.firstWhere((c) => c.code == code, orElse: () => _currencies.first);

  @override
  double convert(double amount, String from, String to) {
    final inJod = amount / byCode(from).perJod;
    return inJod * byCode(to).perJod;
  }
}
