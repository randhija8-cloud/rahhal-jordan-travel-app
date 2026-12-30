import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/models/trip_stop.dart';
import 'package:rahhal/repositories/trip_repository.dart';

/// Single source of truth for the user's trip. The schedule, budget and
/// packing tools all read from here, so they can never drift apart.
class TripController extends ChangeNotifier {
  TripController(this._repository);

  final TripRepository _repository;

  // ----- stops ---------------------------------------------------------

  List<TripStop> get stops => _repository.getStops();
  bool get isEmpty => stops.isEmpty;
  int get totalDays => stops.fold(0, (sum, s) => sum + s.days);

  /// Cost per person at the "comfort" level, before style and group size.
  int get totalCost => stops.fold(0, (sum, s) => sum + s.cost);

  bool contains(String id) => _repository.contains(id);

  /// Returns false when the destination is already part of the trip.
  bool add(Destination destination) {
    final added = _repository.add(destination);
    if (added) notifyListeners();
    return added;
  }

  void remove(String id) {
    _repository.remove(id);
    notifyListeners();
  }

  /// Handles the index shift used by reorderable lists.
  void reorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex -= 1;
    _repository.move(oldIndex, newIndex);
    notifyListeners();
  }

  void changeDays(String id, int delta) {
    _repository.changeDays(id, delta);
    notifyListeners();
  }

  void clear() {
    _repository.clear();
    notifyListeners();
  }

  // ----- plan (name, dates, style, travelers) -------------------------

  TripPlan get plan => _repository.getPlan();
  String get name => plan.name;
  TravelStyle get style => plan.style;
  int get travelers => plan.travelers;
  DateTime? get startDate => plan.startDate;

  void _updatePlan(TripPlan next) {
    _repository.savePlan(next);
    notifyListeners();
  }

  void setName(String value) => _updatePlan(plan.copyWith(name: value.trim()));

  void setStartDate(DateTime? date) {
    if (date == null) {
      _updatePlan(plan.copyWith(clearStartDate: true));
    } else {
      _updatePlan(
        plan.copyWith(startDate: DateTime(date.year, date.month, date.day)),
      );
    }
  }

  void setStyle(TravelStyle value) => _updatePlan(plan.copyWith(style: value));

  void changeTravelers(int delta) {
    _updatePlan(
      plan.copyWith(travelers: (plan.travelers + delta).clamp(1, 12).toInt()),
    );
  }

  /// Applies several plan fields at once (used by the edit-trip sheet).
  void updatePlan({
    String? name,
    DateTime? startDate,
    bool clearStartDate = false,
    TravelStyle? style,
    int? travelers,
  }) {
    _updatePlan(
      plan.copyWith(
        name: name?.trim(),
        startDate: startDate == null
            ? null
            : DateTime(startDate.year, startDate.month, startDate.day),
        clearStartDate: clearStartDate,
        style: style,
        travelers: travelers,
      ),
    );
  }

  // ----- schedule ------------------------------------------------------

  /// Last day of the trip, or null until a start date is chosen.
  DateTime? get endDate {
    final start = startDate;
    if (start == null || stops.isEmpty) return null;
    return DateTime(start.year, start.month, start.day + totalDays - 1);
  }

  /// Places every stop on the calendar, one after the other.
  List<ScheduleEntry> get schedule {
    final start = startDate;
    if (start == null) return const [];
    final entries = <ScheduleEntry>[];
    var offset = 0;
    for (final stop in stops) {
      final from = DateTime(start.year, start.month, start.day + offset);
      final to =
          DateTime(start.year, start.month, start.day + offset + stop.days - 1);
      entries.add(ScheduleEntry(stop, from, to));
      offset += stop.days;
    }
    return entries;
  }

  // ----- budget --------------------------------------------------------

  /// Estimated total for the whole group, in JD.
  int get estimatedTotal =>
      (totalCost * style.factor * travelers).round();

  int get perPerson =>
      travelers == 0 ? 0 : (estimatedTotal / travelers).round();

  /// Cost of a single stop for the whole group, in JD.
  int stopCost(TripStop stop) =>
      (stop.cost * style.factor * travelers).round();

  List<BudgetLine> get breakdown {
    final t = estimatedTotal;
    const parts = [
      ('Stay', 0.50),
      ('Transport', 0.22),
      ('Activities', 0.28),
    ];
    return [
      for (final p in parts) BudgetLine(p.$1, p.$2, (t * p.$2).round()),
    ];
  }
}
