import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/review.dart';

abstract class ReviewRepository {
  List<Review> forDestination(String destinationId);
  void add(Review review);
  String nextId();

  /// Number of reviews written by this user (saved on the device).
  int mineCount();
}

/// Singleton with a few sample reviews per destination.
class ReviewRepositoryImpl implements ReviewRepository {
  ReviewRepositoryImpl._internal() {
    _seed();
    final saved = PrefsStore().getJson(_mineKey);
    if (saved is List) {
      for (final raw in saved) {
        if (raw is Map<String, dynamic>) _mine.add(Review.fromJson(raw));
      }
      _reviews.addAll(_mine);
      _counter += _mine.length;
    }
  }
  static const _mineKey = 'reviews.mine.v1';
  final List<Review> _mine = [];
  static final ReviewRepositoryImpl _instance = ReviewRepositoryImpl._internal();
  factory ReviewRepositoryImpl() => _instance;

  final List<Review> _reviews = [];
  int _counter = 100;

  void _seed() {
    final now = DateTime.now();
    DateTime ago(int days) => now.subtract(Duration(days: days));
    Review r(String id, String dest, String author, String country,
            double rating, String text, int days, int helpful) =>
        Review(
          id: id,
          destinationId: dest,
          author: author,
          country: country,
          rating: rating,
          text: text,
          date: ago(days),
          helpful: helpful,
        );

    _reviews.addAll([
      r('r1', 'petra', 'Lena', 'Germany', 5, 'Walking through the Siq at sunrise was unforgettable. Go early and bring plenty of water.', 6, 24),
      r('r2', 'petra', 'Omar', 'Jordan', 5, 'Climb to the Monastery if you can. Worth every step.', 19, 17),
      r('r3', 'petra', 'Chloe', 'France', 4, 'Stunning but busy at midday. Plan two days to see it properly.', 40, 9),
      r('r4', 'wadi-rum', 'Sam', 'United Kingdom', 5, 'The Bedouin camp and the stars were the highlight of our trip.', 11, 31),
      r('r5', 'wadi-rum', 'Noor', 'Jordan', 5, 'Sunset from the dunes is pure magic. Our guide was fantastic.', 28, 14),
      r('r6', 'wadi-rum', 'Marco', 'Italy', 4, 'Bring layers: nights get cold. The jeep tour was great fun.', 63, 6),
      r('r7', 'dead-sea', 'Aisha', 'UAE', 4, 'Floating is a strange and wonderful feeling. Skip shaving beforehand!', 9, 12),
      r('r8', 'dead-sea', 'Tom', 'Canada', 5, 'The mud treatment left my skin so soft. Very relaxing day.', 30, 8),
      r('r9', 'dead-sea', 'Elena', 'Spain', 4, 'Beautiful at sunset. Keep water out of your eyes.', 58, 5),
      r('r10', 'jerash', 'Yusuf', 'Jordan', 5, 'One of the best preserved Roman cities I have seen.', 14, 10),
      r('r11', 'jerash', 'Hannah', 'USA', 4, 'Allow a few hours. The Oval Plaza is impressive.', 37, 7),
      r('r12', 'ajloun', 'Rami', 'Jordan', 5, 'Green, quiet and the castle view is great.', 21, 6),
      r('r13', 'ajloun', 'Sofia', 'Portugal', 4, 'Lovely hiking in the forest. A calm change from the desert.', 49, 4),
      r('r14', 'amman', 'Dina', 'Jordan', 5, 'Great food, friendly people and the Citadel at sunset.', 8, 15),
      r('r15', 'amman', 'Jack', 'Australia', 4, 'Try knafeh downtown. Hilly but very walkable in the evening.', 33, 9),
      r('r16', 'aqaba', 'Mia', 'Netherlands', 5, 'The reef is full of life. Perfect for snorkeling.', 12, 18),
      r('r17', 'aqaba', 'Khaled', 'Jordan', 4, 'Relaxed city with warm water and good seafood.', 44, 7),
    ]);
  }

  @override
  List<Review> forDestination(String destinationId) {
    final list = _reviews.where((r) => r.destinationId == destinationId).toList();
    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }

  @override
  void add(Review review) {
    _reviews.add(review);
    _mine.add(review);
    PrefsStore().setJson(_mineKey, [for (final r in _mine) r.toJson()]);
  }

  @override
  int mineCount() => _mine.length;

  @override
  String nextId() => 'r${_counter++}';
}
