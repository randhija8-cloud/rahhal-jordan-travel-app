import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/achievement.dart';
import 'package:rahhal/repositories/passport_repository.dart';

class PassportController extends ChangeNotifier {
  PassportController(this._repository);

  final PassportRepository _repository;

  Set<String> get visited => _repository.visited();
  int get count => _repository.visited().length;
  bool isVisited(String id) => _repository.isVisited(id);

  /// Returns true when the destination is now marked as visited.
  bool toggle(String id) {
    final now = _repository.toggle(id);
    notifyListeners();
    return now;
  }

  /// Badges derived from the user's activity across the app.
  List<Achievement> achievements({
    required int totalDestinations,
    required int favorites,
    required int tripStops,
    required int bookings,
    required int reviews,
  }) {
    return [
      Achievement(
        id: 'first-stamp',
        title: 'First stamp',
        description: 'Mark your first destination as visited.',
        icon: Icons.verified_rounded,
        color: AppColors.terracotta,
        progress: count,
        target: 1,
      ),
      Achievement(
        id: 'explorer',
        title: 'Explorer',
        description: 'Visit 3 destinations.',
        icon: Icons.explore_rounded,
        color: AppColors.teal,
        progress: count,
        target: 3,
      ),
      Achievement(
        id: 'completionist',
        title: 'Jordan completed',
        description: 'Visit every destination in the app.',
        icon: Icons.emoji_events_rounded,
        color: AppColors.gold,
        progress: count,
        target: totalDestinations,
      ),
      Achievement(
        id: 'collector',
        title: 'Collector',
        description: 'Save 3 favourite places.',
        icon: Icons.favorite_rounded,
        color: AppColors.heart,
        progress: favorites,
        target: 3,
      ),
      Achievement(
        id: 'planner',
        title: 'Trip planner',
        description: 'Add 3 stops to your trip.',
        icon: Icons.route_rounded,
        color: const Color(0xFF7C6BD6),
        progress: tripStops,
        target: 3,
      ),
      Achievement(
        id: 'adventurer',
        title: 'Adventurer',
        description: 'Book your first experience.',
        icon: Icons.local_activity_rounded,
        color: const Color(0xFFD98324),
        progress: bookings,
        target: 1,
      ),
      Achievement(
        id: 'storyteller',
        title: 'Storyteller',
        description: 'Write your first review.',
        icon: Icons.rate_review_rounded,
        color: const Color(0xFF3C9D6B),
        progress: reviews,
        target: 1,
      ),
    ];
  }
}
