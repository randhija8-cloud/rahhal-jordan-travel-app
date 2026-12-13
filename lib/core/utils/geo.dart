import 'dart:math' as math;

import 'package:rahhal/models/destination.dart';

/// Distance helpers for the "nearby places" section.
class Geo {
  Geo._();

  /// Great-circle distance in kilometres.
  static double km(double lat1, double lon1, double lat2, double lon2) {
    const r = 6371.0;
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(lat2 - lat1);
    final dLon = rad(lon2 - lon1);
    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(lat1)) * math.cos(rad(lat2)) * math.pow(math.sin(dLon / 2), 2);
    return 2 * r * math.asin(math.sqrt(a));
  }

  /// The [count] closest destinations to [from], nearest first.
  static List<Destination> nearest(
    Destination from,
    List<Destination> all, {
    int count = 3,
  }) {
    final others = all.where((d) => d.id != from.id).toList()
      ..sort((a, b) => km(from.lat, from.lon, a.lat, a.lon)
          .compareTo(km(from.lat, from.lon, b.lat, b.lon)));
    return others.take(count).toList();
  }
}
