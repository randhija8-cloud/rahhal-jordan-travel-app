import 'dart:math' as math;

import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/weather.dart';

abstract class WeatherRepository {
  Future<WeatherNow> current(Destination destination);
  Future<List<WeatherDay>> forecast(Destination destination, {int days = 5});
}

/// Singleton that fakes a forecast from a simple yearly climate model, so the
/// UI can be built and tested before a real weather API is connected.
class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl._internal();
  static final WeatherRepositoryImpl _instance =
      WeatherRepositoryImpl._internal();
  factory WeatherRepositoryImpl() => _instance;

  /// (average high, yearly swing) in degrees Celsius.
  static const Map<String, (double, double)> _climate = {
    'petra': (22.0, 9.0),
    'wadi-rum': (27.0, 10.0),
    'dead-sea': (29.0, 9.0),
    'jerash': (22.0, 9.0),
    'ajloun': (20.0, 8.0),
    'amman': (24.0, 9.0),
    'aqaba': (29.0, 8.0),
    'umm-qais': (24.0, 9.0),
    'salt': (22.0, 9.0),
    'main-springs': (29.0, 9.0),
  };

  static const Set<String> _wetter = {'petra', 'jerash', 'ajloun', 'amman', 'umm-qais', 'salt'};

  @override
  Future<WeatherNow> current(Destination destination) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final now = DateTime.now();
    final today = _day(destination, now);
    final rnd = math.Random(_seed(destination, now) + 99);
    final hot = today.condition == WeatherCondition.hot;
    return WeatherNow(
      tempC: today.highC - 3,
      feelsC: today.highC - 2 + (hot ? 2 : 0),
      humidity: 25 + rnd.nextInt(40),
      windKmh: 8 + rnd.nextInt(18),
      uv: (3 + (today.highC / 5)).round().clamp(1, 11).toInt(),
      condition: today.condition,
    );
  }

  @override
  Future<List<WeatherDay>> forecast(
    Destination destination, {
    int days = 5,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final start = DateTime.now();
    return List.generate(days, (i) {
      final date = DateTime(start.year, start.month, start.day + i);
      return _day(destination, date);
    });
  }

  int _seed(Destination d, DateTime date) {
    final base = d.id.codeUnits.fold<int>(7, (a, b) => (a * 31 + b) & 0x7fffffff);
    return base + date.year * 400 + date.month * 31 + date.day;
  }

  WeatherDay _day(Destination d, DateTime date) {
    final (mean, amp) = _climate[d.id] ?? (24.0, 9.0);
    final t = (date.month - 1) + (date.day - 1) / 30.0;
    final phase = (t - 6.5) / 12 * 2 * math.pi;
    final rnd = math.Random(_seed(d, date));
    final high = (mean + amp * math.cos(phase) + rnd.nextInt(3) - 1).round();
    final spread = d.scene == SceneType.desert || d.scene == SceneType.deadSea
        ? 14
        : 11;

    final winter = date.month >= 11 || date.month <= 3;
    final base = _wetter.contains(d.id) ? (winter ? 35 : 3) : (winter ? 8 : 1);
    final int rain = (base + rnd.nextInt(16)).clamp(0, 90).toInt();

    WeatherCondition condition;
    if (rain >= 45) {
      condition = WeatherCondition.rain;
    } else if (high >= 35) {
      condition = WeatherCondition.hot;
    } else {
      final r = rnd.nextInt(10);
      condition = r < 5
          ? WeatherCondition.sunny
          : r < 7
              ? WeatherCondition.partlyCloudy
              : r < 8
                  ? WeatherCondition.cloudy
                  : WeatherCondition.windy;
    }

    return WeatherDay(
      date: date,
      highC: high,
      lowC: high - spread,
      rainPct: rain,
      condition: condition,
    );
  }
}
