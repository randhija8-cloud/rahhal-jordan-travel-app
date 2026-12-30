import 'package:flutter/material.dart';

class Achievement {
  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.progress,
    required this.target,
  });

  final String id;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final int progress;
  final int target;

  bool get unlocked => progress >= target;

  double get ratio => target == 0 ? 0 : (progress / target).clamp(0.0, 1.0);
}
