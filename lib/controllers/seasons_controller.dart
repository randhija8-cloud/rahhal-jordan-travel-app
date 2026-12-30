import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';

class SeasonsController extends ChangeNotifier {
  int _month = DateTime.now().month;

  int get month => _month;

  void select(int month) {
    if (month < 1 || month > 12) return;
    _month = month;
    notifyListeners();
  }

  /// Destinations whose best months include the selected one.
  List<Destination> bestFor(List<Destination> all) =>
      all.where((d) => d.bestMonths.contains(_month)).toList();

  /// Number of destinations at their best for a given month (for the bar chart).
  int countFor(List<Destination> all, int month) =>
      all.where((d) => d.bestMonths.contains(month)).length;
}
