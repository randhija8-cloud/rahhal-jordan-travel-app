import 'package:flutter/foundation.dart';
import 'package:rahhal/models/review.dart';
import 'package:rahhal/repositories/review_repository.dart';

class ReviewController extends ChangeNotifier {
  ReviewController(this._repository);

  final ReviewRepository _repository;

  /// Reviews written by the user (saved on the device).
  int get myCount => _repository.mineCount();

  List<Review> forDestination(String id) => _repository.forDestination(id);

  double average(String id) {
    final list = _repository.forDestination(id);
    if (list.isEmpty) return 0;
    final sum = list.fold<double>(0, (a, r) => a + r.rating);
    return sum / list.length;
  }

  /// Number of reviews per star value (index 0 = 1 star ... index 4 = 5 stars).
  List<int> distribution(String id) {
    final counts = List<int>.filled(5, 0);
    for (final r in _repository.forDestination(id)) {
      final i = r.rating.round().clamp(1, 5).toInt() - 1;
      counts[i] += 1;
    }
    return counts;
  }

  void add({
    required String destinationId,
    required String author,
    required double rating,
    required String text,
  }) {
    _repository.add(
      Review(
        id: _repository.nextId(),
        destinationId: destinationId,
        author: author,
        country: 'Jordan',
        rating: rating,
        text: text,
        date: DateTime.now(),
      ),
    );
    notifyListeners();
  }
}
