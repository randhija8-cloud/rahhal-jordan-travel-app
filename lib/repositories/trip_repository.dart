import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/models/trip_stop.dart';
import 'package:rahhal/repositories/destination_data_source.dart';

abstract class TripRepository {
  List<TripStop> getStops();
  bool contains(String id);
  bool add(Destination destination);
  void remove(String id);
  void move(int from, int to);
  void changeDays(String id, int delta);
  void clear();

  TripPlan getPlan();
  void savePlan(TripPlan plan);
}

/// Singleton that keeps the trip in memory and mirrors it to disk.
class TripRepositoryImpl implements TripRepository {
  TripRepositoryImpl._internal() {
    _restore();
  }
  static final TripRepositoryImpl _instance = TripRepositoryImpl._internal();
  factory TripRepositoryImpl() => _instance;

  static const _stopsKey = 'trip.stops.v1';
  static const _planKey = 'trip.plan.v1';

  final List<TripStop> _stops = [];
  TripPlan _plan = const TripPlan();

  void _restore() {
    final store = PrefsStore();
    final source = DestinationDataSource();
    for (final entry in store.getStringList(_stopsKey)) {
      final parts = entry.split(':');
      if (parts.length != 2) continue;
      final destination = source.findSync(parts[0]);
      final days = int.tryParse(parts[1]);
      if (destination != null && days != null) {
        _stops.add(TripStop(destination: destination, days: days));
      }
    }
    final savedPlan = store.getJson(_planKey);
    if (savedPlan is Map<String, dynamic>) {
      _plan = TripPlan.fromJson(savedPlan);
    }
  }

  void _persistStops() {
    PrefsStore().setStringList(
      _stopsKey,
      [for (final s in _stops) '${s.destination.id}:${s.days}'],
    );
  }

  @override
  List<TripStop> getStops() => List.unmodifiable(_stops);

  @override
  bool contains(String id) => _stops.any((s) => s.destination.id == id);

  @override
  bool add(Destination destination) {
    if (contains(destination.id)) return false;
    _stops.add(
      TripStop(destination: destination, days: destination.suggestedDays),
    );
    _persistStops();
    return true;
  }

  @override
  void remove(String id) {
    _stops.removeWhere((s) => s.destination.id == id);
    _persistStops();
  }

  @override
  void move(int from, int to) {
    final stop = _stops.removeAt(from);
    _stops.insert(to, stop);
    _persistStops();
  }

  @override
  void changeDays(String id, int delta) {
    for (final s in _stops) {
      if (s.destination.id == id) {
        s.days = (s.days + delta).clamp(1, 14).toInt();
      }
    }
    _persistStops();
  }

  @override
  void clear() {
    _stops.clear();
    _plan = const TripPlan();
    _persistStops();
    PrefsStore().setJson(_planKey, _plan.toJson());
  }

  @override
  TripPlan getPlan() => _plan;

  @override
  void savePlan(TripPlan plan) {
    _plan = plan;
    PrefsStore().setJson(_planKey, plan.toJson());
  }
}
