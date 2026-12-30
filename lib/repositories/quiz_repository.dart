import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/quiz.dart';

abstract class QuizRepository {
  List<QuizQuestion> questions();
  List<QuizResult> evaluate(List<QuizOption> chosen, List<Destination> all);
}

class QuizRepositoryImpl implements QuizRepository {
  QuizRepositoryImpl._internal();
  static final QuizRepositoryImpl _instance = QuizRepositoryImpl._internal();
  factory QuizRepositoryImpl() => _instance;

  static const List<QuizQuestion> _questions = [
    QuizQuestion('What does your perfect morning look like?', [
      QuizOption('Sunrise hike', Icons.hiking_rounded, {'petra': 3, 'wadi-rum': 2, 'ajloun': 2}),
      QuizOption('Slow coffee in a cafe', Icons.coffee_rounded, {'amman': 3, 'jerash': 1}),
      QuizOption('Swim in the sea', Icons.pool_rounded, {'aqaba': 3, 'dead-sea': 2}),
      QuizOption('Wander ancient streets', Icons.account_balance_rounded, {'jerash': 3, 'petra': 1, 'amman': 1}),
    ]),
    QuizQuestion('Pick a landscape', [
      QuizOption('Golden desert', Icons.landscape_rounded, {'wadi-rum': 3, 'petra': 1}),
      QuizOption('Green hills', Icons.park_rounded, {'ajloun': 3, 'jerash': 1}),
      QuizOption('Blue water', Icons.water_rounded, {'aqaba': 3, 'dead-sea': 3}),
      QuizOption('Busy city lights', Icons.location_city_rounded, {'amman': 3}),
    ]),
    QuizQuestion('How do you like to travel?', [
      QuizOption('Adventure first', Icons.directions_run_rounded, {'wadi-rum': 3, 'petra': 2, 'aqaba': 1}),
      QuizOption('Relax and recharge', Icons.spa_rounded, {'dead-sea': 3, 'aqaba': 2}),
      QuizOption('Culture and history', Icons.museum_rounded, {'jerash': 3, 'petra': 2, 'amman': 2}),
      QuizOption('Meet local people', Icons.people_rounded, {'amman': 3, 'ajloun': 1}),
    ]),
    QuizQuestion('Pick your evening', [
      QuizOption('Stars by a campfire', Icons.nights_stay_rounded, {'wadi-rum': 3}),
      QuizOption('A quiet viewpoint', Icons.terrain_rounded, {'amman': 2, 'aqaba': 2, 'ajloun': 1}),
      QuizOption('Sunset by the water', Icons.wb_twilight_rounded, {'dead-sea': 3, 'aqaba': 2}),
      QuizOption('Early night, early start', Icons.bedtime_rounded, {'petra': 3, 'jerash': 1}),
    ]),
    QuizQuestion('How much time do you have?', [
      QuizOption('One day', Icons.today_rounded, {'jerash': 2, 'amman': 2, 'ajloun': 2, 'dead-sea': 1}),
      QuizOption('A weekend', Icons.weekend_rounded, {'petra': 2, 'dead-sea': 2, 'aqaba': 1}),
      QuizOption('About a week', Icons.date_range_rounded, {'petra': 2, 'wadi-rum': 2, 'aqaba': 2}),
      QuizOption('As long as it takes', Icons.all_inclusive_rounded, {'wadi-rum': 2, 'petra': 2, 'amman': 1}),
    ]),
  ];

  @override
  List<QuizQuestion> questions() => _questions;

  @override
  List<QuizResult> evaluate(List<QuizOption> chosen, List<Destination> all) {
    final totals = <String, int>{for (final d in all) d.id: 0};
    for (final option in chosen) {
      option.scores.forEach((id, points) {
        if (totals.containsKey(id)) totals[id] = totals[id]! + points;
      });
    }

    // Best possible score a destination could reach across the quiz.
    final maxScore = _questions.fold<int>(0, (sum, q) {
      var best = 0;
      for (final o in q.options) {
        for (final v in o.scores.values) {
          if (v > best) best = v;
        }
      }
      return sum + best;
    });

    final results = all
        .map((d) => QuizResult(
              d,
              maxScore == 0 ? 0 : ((totals[d.id] ?? 0) * 100 / maxScore).round().clamp(0, 100).toInt(),
            ))
        .toList();
    results.sort((a, b) => b.percent.compareTo(a.percent));
    return results;
  }
}
