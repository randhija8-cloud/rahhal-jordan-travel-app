import 'package:flutter/material.dart';
import 'package:rahhal/models/currency.dart';
import 'package:rahhal/repositories/currency_repository.dart';

class CurrencyController extends ChangeNotifier {
  CurrencyController(this._repository);

  final CurrencyRepository _repository;

  double _amount = 10;
  String _from = 'JOD';
  String _to = 'USD';

  /// Text field of the amount box.
  late final TextEditingController amountController =
      TextEditingController(text: _amount.round().toString());

  double get amount => _amount;
  String get from => _from;
  String get to => _to;
  List<Currency> get currencies => _repository.all();
  Currency get fromCurrency => _repository.byCode(_from);
  Currency get toCurrency => _repository.byCode(_to);

  double get result => _repository.convert(_amount, _from, _to);

  /// How much one unit of the "from" currency is worth in the "to" currency.
  double get rate => _repository.convert(1, _from, _to);

  void setAmount(double value) {
    _amount = value < 0 ? 0 : value;
    notifyListeners();
  }

  void setFrom(String code) {
    _from = code;
    notifyListeners();
  }

  void setTo(String code) {
    _to = code;
    notifyListeners();
  }

  void swap() {
    final t = _from;
    _from = _to;
    _to = t;
    notifyListeners();
  }

  /// Quick helper: price in JD converted to the "to" currency.
  double fromJod(double jd) => _repository.convert(jd, 'JOD', _to);

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}
