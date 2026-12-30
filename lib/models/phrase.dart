import 'package:flutter/material.dart';

enum PhraseCategory { greetings, transport, shopping, emergency }

extension PhraseCategoryX on PhraseCategory {
  String get label => switch (this) {
        PhraseCategory.greetings => 'Greetings',
        PhraseCategory.transport => 'Transport',
        PhraseCategory.shopping => 'Shopping',
        PhraseCategory.emergency => 'Emergency',
      };

  IconData get icon => switch (this) {
        PhraseCategory.greetings => Icons.waving_hand_rounded,
        PhraseCategory.transport => Icons.directions_bus_rounded,
        PhraseCategory.shopping => Icons.shopping_bag_rounded,
        PhraseCategory.emergency => Icons.health_and_safety_rounded,
      };
}

class Phrase {
  const Phrase(
    this.id,
    this.category,
    this.english,
    this.arabic,
    this.transliteration,
  );

  final String id;
  final PhraseCategory category;
  final String english;
  final String arabic;
  final String transliteration;
}
