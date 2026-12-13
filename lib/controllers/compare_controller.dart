import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';

class CompareController extends ChangeNotifier {
  Destination? _a;
  Destination? _b;

  Destination? get a => _a;
  Destination? get b => _b;
  bool get ready => _a != null && _b != null;

  void setA(Destination d) {
    _a = d;
    notifyListeners();
  }

  void setB(Destination d) {
    _b = d;
    notifyListeners();
  }

  void swap() {
    final t = _a;
    _a = _b;
    _b = t;
    notifyListeners();
  }

  /// Seeds the first two destinations when the page opens empty.
  void seed(List<Destination> all) {
    if (_a != null || all.length < 2) return;
    _a = all[0];
    _b = all[1];
    notifyListeners();
  }
}
