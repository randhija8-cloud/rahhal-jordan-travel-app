import 'package:flutter/material.dart';

class OnboardingController extends ChangeNotifier {
  static const pageCount = 3;

  final PageController pageController = PageController();

  int _page = 0;
  int get page => _page;
  bool get isLast => _page == pageCount - 1;

  void onPageChanged(int value) {
    _page = value;
    notifyListeners();
  }

  void nextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }
}
