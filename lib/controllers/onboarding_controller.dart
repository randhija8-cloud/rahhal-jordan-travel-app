import 'package:flutter/foundation.dart';

class OnboardingController extends ChangeNotifier {
  static const pageCount = 3;

  int _page = 0;
  int get page => _page;
  bool get isLast => _page == pageCount - 1;

  void onPageChanged(int value) {
    _page = value;
    notifyListeners();
  }
}
