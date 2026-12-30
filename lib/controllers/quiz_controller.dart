import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/quiz.dart';
import 'package:rahhal/repositories/quiz_repository.dart';

class QuizController extends ChangeNotifier {
  QuizController(this._repository);

  final QuizRepository _repository;

  final List<QuizOption> _answers = [];

  List<QuizQuestion> get questions => _repository.questions();
  int get step => _answers.length;
  int get total => questions.length;
  bool get isDone => step >= total;
  double get progress => total == 0 ? 0 : step / total;
  QuizQuestion? get current => isDone ? null : questions[step];

  void choose(QuizOption option) {
    if (isDone) return;
    _answers.add(option);
    notifyListeners();
  }

  void back() {
    if (_answers.isEmpty) return;
    _answers.removeLast();
    notifyListeners();
  }

  void restart() {
    _answers.clear();
    notifyListeners();
  }

  List<QuizResult> results(List<Destination> all) =>
      _repository.evaluate(_answers, all);
}
