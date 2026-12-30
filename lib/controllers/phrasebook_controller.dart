import 'package:flutter/foundation.dart';
import 'package:rahhal/models/phrase.dart';
import 'package:rahhal/repositories/phrasebook_repository.dart';

class PhrasebookController extends ChangeNotifier {
  PhrasebookController(this._repository);

  final PhrasebookRepository _repository;

  PhraseCategory? _category;
  String _query = '';
  bool _savedOnly = false;

  PhraseCategory? get category => _category;
  String get query => _query;
  bool get savedOnly => _savedOnly;

  List<Phrase> get items {
    final q = _query.trim().toLowerCase();
    return _repository.all().where((p) {
      if (_category != null && p.category != _category) return false;
      if (_savedOnly && !_repository.isSaved(p.id)) return false;
      if (q.isEmpty) return true;
      return p.english.toLowerCase().contains(q) ||
          p.transliteration.toLowerCase().contains(q) ||
          p.arabic.contains(q);
    }).toList();
  }

  bool isSaved(String id) => _repository.isSaved(id);

  void selectCategory(PhraseCategory? category) {
    _category = category;
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void toggleSavedOnly() {
    _savedOnly = !_savedOnly;
    notifyListeners();
  }

  void toggleSaved(String id) {
    _repository.toggleSaved(id);
    notifyListeners();
  }
}
