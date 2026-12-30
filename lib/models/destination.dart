import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';

enum DestCategory { all, heritage, nature, adventure, relax, city }

extension DestCategoryX on DestCategory {
  String get label => switch (this) {
        DestCategory.all => 'All',
        DestCategory.heritage => 'Heritage',
        DestCategory.nature => 'Nature',
        DestCategory.adventure => 'Adventure',
        DestCategory.relax => 'Relax',
        DestCategory.city => 'City',
      };

  IconData get icon => switch (this) {
        DestCategory.all => Icons.apps_rounded,
        DestCategory.heritage => Icons.account_balance_rounded,
        DestCategory.nature => Icons.park_rounded,
        DestCategory.adventure => Icons.terrain_rounded,
        DestCategory.relax => Icons.spa_rounded,
        DestCategory.city => Icons.location_city_rounded,
      };

  Color get color => switch (this) {
        DestCategory.all => AppColors.terracotta,
        DestCategory.heritage => AppColors.terracotta,
        DestCategory.nature => const Color(0xFF3C9D6B),
        DestCategory.adventure => const Color(0xFFD98324),
        DestCategory.relax => AppColors.teal,
        DestCategory.city => const Color(0xFF7C6BD6),
      };
}

/// Which hand-drawn landscape a destination uses (see SceneArt).
enum SceneType { petra, desert, deadSea, jerash, castle, city, coast }

class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.region,
    required this.tagline,
    required this.description,
    required this.category,
    required this.scene,
    required this.rating,
    required this.reviews,
    required this.pricePerDay,
    required this.suggestedDays,
    required this.bestSeason,
    required this.bestMonths,
    required this.highlights,
    required this.lat,
    required this.lon,
  });

  final String id;
  final String name;
  final String region;
  final String tagline;
  final String description;
  final DestCategory category;
  final SceneType scene;
  final double rating;
  final int reviews;

  /// Estimated daily budget in Jordanian dinar.
  final int pricePerDay;
  final int suggestedDays;
  final String bestSeason;

  /// Months (1-12) that are ideal for visiting.
  final List<int> bestMonths;
  final List<String> highlights;
  final double lat;
  final double lon;
}
