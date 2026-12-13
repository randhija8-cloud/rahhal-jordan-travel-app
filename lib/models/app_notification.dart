import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';

enum NotificationType { trip, tip, offer, system }

extension NotificationTypeX on NotificationType {
  IconData get icon => switch (this) {
        NotificationType.trip => Icons.luggage_rounded,
        NotificationType.tip => Icons.lightbulb_rounded,
        NotificationType.offer => Icons.local_activity_rounded,
        NotificationType.system => Icons.explore_rounded,
      };

  Color get color => switch (this) {
        NotificationType.trip => AppColors.terracotta,
        NotificationType.tip => AppColors.gold,
        NotificationType.offer => AppColors.teal,
        NotificationType.system => const Color(0xFF7C6BD6),
      };
}

class AppNotification {
  AppNotification({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.time,
    this.read = false,
  });

  final String id;
  final NotificationType type;
  final String title;
  final String body;
  final DateTime time;
  bool read;
}
