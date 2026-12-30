import 'package:rahhal/models/destination.dart';

/// One stop in the user's itinerary.
class TripStop {
  TripStop({required this.destination, this.days = 1});

  final Destination destination;
  int days;

  int get cost => days * destination.pricePerDay;
}

/// A stop placed on the calendar once the trip start date is known.
class ScheduleEntry {
  const ScheduleEntry(this.stop, this.start, this.end);

  final TripStop stop;
  final DateTime start;
  final DateTime end;
}
