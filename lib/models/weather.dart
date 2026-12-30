import 'package:flutter/material.dart';

enum WeatherCondition { sunny, partlyCloudy, cloudy, rain, windy, hot }

extension WeatherConditionX on WeatherCondition {
  String get label => switch (this) {
        WeatherCondition.sunny => 'Sunny',
        WeatherCondition.partlyCloudy => 'Partly cloudy',
        WeatherCondition.cloudy => 'Cloudy',
        WeatherCondition.rain => 'Showers',
        WeatherCondition.windy => 'Windy',
        WeatherCondition.hot => 'Very hot',
      };

  IconData get icon => switch (this) {
        WeatherCondition.sunny => Icons.wb_sunny_rounded,
        WeatherCondition.partlyCloudy => Icons.cloud_queue_rounded,
        WeatherCondition.cloudy => Icons.cloud_rounded,
        WeatherCondition.rain => Icons.grain_rounded,
        WeatherCondition.windy => Icons.air_rounded,
        WeatherCondition.hot => Icons.local_fire_department_rounded,
      };

  List<Color> get gradient => switch (this) {
        WeatherCondition.sunny => const [Color(0xFFFFB35C), Color(0xFFE0703A)],
        WeatherCondition.partlyCloudy => const [Color(0xFF6FA8DC), Color(0xFF3D6FB0)],
        WeatherCondition.cloudy => const [Color(0xFF8E9AAF), Color(0xFF5A667D)],
        WeatherCondition.rain => const [Color(0xFF5B7DB1), Color(0xFF2E4A7D)],
        WeatherCondition.windy => const [Color(0xFF59B7C4), Color(0xFF2A7F94)],
        WeatherCondition.hot => const [Color(0xFFFF8A5C), Color(0xFFC8402B)],
      };
}

class WeatherNow {
  const WeatherNow({
    required this.tempC,
    required this.feelsC,
    required this.humidity,
    required this.windKmh,
    required this.uv,
    required this.condition,
  });

  final int tempC;
  final int feelsC;
  final int humidity;
  final int windKmh;
  final int uv;
  final WeatherCondition condition;
}

class WeatherDay {
  const WeatherDay({
    required this.date,
    required this.highC,
    required this.lowC,
    required this.rainPct,
    required this.condition,
  });

  final DateTime date;
  final int highC;
  final int lowC;
  final int rainPct;
  final WeatherCondition condition;
}
