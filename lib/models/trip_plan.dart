import 'package:flutter/material.dart';

enum TravelStyle { budget, comfort, luxury }

extension TravelStyleX on TravelStyle {
  /// English label; translate with `style.label`.
  String get label => switch (this) {
        TravelStyle.budget => 'Budget',
        TravelStyle.comfort => 'Comfort',
        TravelStyle.luxury => 'Luxury',
      };

  double get factor => switch (this) {
        TravelStyle.budget => 0.7,
        TravelStyle.comfort => 1.0,
        TravelStyle.luxury => 1.8,
      };

  IconData get icon => switch (this) {
        TravelStyle.budget => Icons.savings_rounded,
        TravelStyle.comfort => Icons.hotel_rounded,
        TravelStyle.luxury => Icons.diamond_rounded,
      };
}

/// Trip-level settings that every tool (schedule, budget, packing) shares.
class TripPlan {
  const TripPlan({
    this.name = '',
    this.startDate,
    this.style = TravelStyle.comfort,
    this.travelers = 2,
  });

  /// Empty means "use the default name".
  final String name;
  final DateTime? startDate;
  final TravelStyle style;
  final int travelers;

  TripPlan copyWith({
    String? name,
    DateTime? startDate,
    bool clearStartDate = false,
    TravelStyle? style,
    int? travelers,
  }) {
    return TripPlan(
      name: name ?? this.name,
      startDate: clearStartDate ? null : (startDate ?? this.startDate),
      style: style ?? this.style,
      travelers: travelers ?? this.travelers,
    );
  }

  Map<String, Object?> toJson() => {
        'name': name,
        'startDate': startDate?.toIso8601String(),
        'style': style.name,
        'travelers': travelers,
      };

  factory TripPlan.fromJson(Map<String, dynamic> json) {
    final rawStart = json['startDate'] as String?;
    final styleName = json['style'] as String?;
    return TripPlan(
      name: json['name'] as String? ?? '',
      startDate: rawStart == null ? null : DateTime.tryParse(rawStart),
      style: TravelStyle.values.firstWhere(
        (s) => s.name == styleName,
        orElse: () => TravelStyle.comfort,
      ),
      travelers: json['travelers'] as int? ?? 2,
    );
  }
}

/// One row of the budget breakdown.
class BudgetLine {
  const BudgetLine(this.label, this.share, this.amount);

  /// English label; translate with `line.label`.
  final String label;
  final double share;
  final int amount;
}
