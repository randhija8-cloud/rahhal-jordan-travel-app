import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';

class Experience {
  const Experience({
    required this.id,
    required this.destinationId,
    required this.title,
    required this.description,
    required this.hours,
    required this.priceJd,
    required this.icon,
    required this.tag,
  });

  final String id;
  final String destinationId;
  final String title;
  final String description;
  final int hours;

  /// Price per person in Jordanian dinar (sample value).
  final int priceJd;
  final IconData icon;
  final String tag;

  /// Duration text ('Overnight' or '3 h').
  String get duration => hours >= 12 ? 'Overnight' : '$hours h';
}

enum BookingStatus { confirmed, cancelled }

class Booking {
  Booking({
    required this.id,
    required this.code,
    required this.experience,
    required this.destination,
    required this.date,
    required this.guests,
    required this.total,
    this.status = BookingStatus.confirmed,
  });

  final String id;
  final String code;
  final Experience experience;
  final Destination destination;
  final DateTime date;
  final int guests;
  final int total;
  BookingStatus status;
}

/// Route arguments for the booking page.
class BookingArgs {
  const BookingArgs(this.experience, this.destination);

  final Experience experience;
  final Destination destination;
}
