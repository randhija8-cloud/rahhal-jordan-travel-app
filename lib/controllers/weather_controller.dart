import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/weather.dart';
import 'package:rahhal/repositories/weather_repository.dart';

enum WeatherLoad { idle, loading, loaded, error }

class WeatherController extends ChangeNotifier {
  WeatherController(this._repository);

  final WeatherRepository _repository;

  WeatherLoad _state = WeatherLoad.idle;
  Destination? _destination;
  WeatherNow? _now;
  List<WeatherDay> _forecast = const [];

  WeatherLoad get state => _state;
  Destination? get destination => _destination;
  WeatherNow? get now => _now;
  List<WeatherDay> get forecast => _forecast;

  Future<void> load(Destination destination) async {
    _destination = destination;
    _state = WeatherLoad.loading;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repository.current(destination),
        _repository.forecast(destination, days: 7),
      ]);
      // Ignore stale answers if the user switched destination meanwhile.
      if (_destination?.id != destination.id) return;
      _now = results[0] as WeatherNow;
      _forecast = results[1] as List<WeatherDay>;
      _state = WeatherLoad.loaded;
    } catch (_) {
      _state = WeatherLoad.error;
    }
    notifyListeners();
  }
}
