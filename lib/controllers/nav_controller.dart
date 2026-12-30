import 'package:flutter/foundation.dart';

/// Bottom navigation tabs of the main shell.
class NavController extends ChangeNotifier {
  static const home = 0;
  static const explore = 1;
  static const trip = 2;
  static const profile = 3;

  int _index = home;
  int get index => _index;

  void setIndex(int value) {
    if (value == _index) return;
    _index = value;
    notifyListeners();
  }
}
