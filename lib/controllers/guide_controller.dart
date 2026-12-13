import 'package:flutter/foundation.dart';
import 'package:rahhal/models/guide.dart';
import 'package:rahhal/repositories/guide_repository.dart';

class GuideController extends ChangeNotifier {
  GuideController(this._repository);

  final GuideRepository _repository;

  String _faqQuery = '';

  List<GuideSection> get sections => _repository.sections();
  String get faqQuery => _faqQuery;

  List<FaqItem> get faqs {
    final q = _faqQuery.trim().toLowerCase();
    final all = _repository.faqs();
    if (q.isEmpty) return all;
    return all
        .where((f) =>
            f.question.toLowerCase().contains(q) ||
            f.answer.toLowerCase().contains(q))
        .toList();
  }

  void searchFaq(String value) {
    _faqQuery = value;
    notifyListeners();
  }
}
