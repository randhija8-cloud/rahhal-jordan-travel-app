import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/repositories/booking_repository.dart';

class BookingController extends ChangeNotifier {
  BookingController(this._repository);

  final BookingRepository _repository;

  List<Booking> get bookings => _repository.bookings();
  int get count => bookings.where((b) => b.status == BookingStatus.confirmed).length;

  List<Experience> experiencesFor(String destinationId) =>
      _repository.experiencesFor(destinationId);

  Booking book({
    required Experience experience,
    required Destination destination,
    required DateTime date,
    required int guests,
  }) {
    final booking = _repository.create(
      experience: experience,
      destination: destination,
      date: date,
      guests: guests,
    );
    notifyListeners();
    return booking;
  }

  void cancel(String id) {
    _repository.cancel(id);
    notifyListeners();
  }
}
