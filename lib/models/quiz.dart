import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';

class QuizOption {
  const QuizOption(this.label, this.icon, this.scores);

  final String label;
  final IconData icon;

  /// Points added to each destination id when this option is chosen.
  final Map<String, int> scores;
}

class QuizQuestion {
  const QuizQuestion(this.text, this.options);

  final String text;
  final List<QuizOption> options;
}

class QuizResult {
  const QuizResult(this.destination, this.percent);

  final Destination destination;
  final int percent;
}
