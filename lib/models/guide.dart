import 'package:flutter/material.dart';

class GuideTip {
  const GuideTip(this.title, this.body);

  final String title;
  final String body;
}

class GuideSection {
  const GuideSection({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.tips,
  });

  final String id;
  final String title;
  final IconData icon;
  final Color color;
  final List<GuideTip> tips;
}

class FaqItem {
  const FaqItem(this.question, this.answer);

  final String question;
  final String answer;
}
