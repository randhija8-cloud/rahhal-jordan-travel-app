import 'package:flutter/material.dart';
import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/experience.dart';

abstract class BookingRepository {
  List<Experience> experiencesFor(String destinationId);
  List<Booking> bookings();
  Booking create({
    required Experience experience,
    required Destination destination,
    required DateTime date,
    required int guests,
  });
  void cancel(String id);
}

/// Singleton with sample experiences and an in-memory list of bookings.
class BookingRepositoryImpl implements BookingRepository {
  BookingRepositoryImpl._internal() {
    _restore();
  }
  static const _key = 'bookings.v1';
  static final BookingRepositoryImpl _instance = BookingRepositoryImpl._internal();
  factory BookingRepositoryImpl() => _instance;

  final List<Booking> _bookings = [];
  int _counter = 41200;

  static const Map<String, List<Experience>> _experiences = {
    'petra': [
      Experience(id: 'petra-1', destinationId: 'petra', title: 'Guided Siq and Treasury walk', description: 'Walk the canyon with a local guide and learn the Nabataean story.', hours: 3, priceJd: 35, icon: Icons.hiking_rounded, tag: 'Guided'),
      Experience(id: 'petra-2', destinationId: 'petra', title: 'Petra by night', description: 'The Siq lit by candles, ending with music in front of the Treasury.', hours: 2, priceJd: 30, icon: Icons.nightlight_round, tag: 'Evening'),
      Experience(id: 'petra-3', destinationId: 'petra', title: 'Monastery sunrise hike', description: 'Climb the 800 steps early and have the view almost to yourself.', hours: 5, priceJd: 45, icon: Icons.terrain_rounded, tag: 'Adventure'),
    ],
    'wadi-rum': [
      Experience(id: 'rum-1', destinationId: 'wadi-rum', title: 'Jeep tour at sunset', description: 'Visit the main canyons and dunes, then watch the sun go down.', hours: 3, priceJd: 40, icon: Icons.directions_car_rounded, tag: 'Adventure'),
      Experience(id: 'rum-2', destinationId: 'wadi-rum', title: 'Overnight Bedouin camp', description: 'Dinner, tea by the fire and a night under the stars.', hours: 18, priceJd: 85, icon: Icons.cabin_rounded, tag: 'Stay'),
      Experience(id: 'rum-3', destinationId: 'wadi-rum', title: 'Sunset camel ride', description: 'A slow ride across the sand with a Bedouin guide.', hours: 2, priceJd: 30, icon: Icons.pets_rounded, tag: 'Local'),
    ],
    'dead-sea': [
      Experience(id: 'dead-1', destinationId: 'dead-sea', title: 'Float and mud spa day', description: 'Beach access, mud treatment and a relaxing float.', hours: 5, priceJd: 60, icon: Icons.spa_rounded, tag: 'Relax'),
      Experience(id: 'dead-2', destinationId: 'dead-sea', title: 'Sunset float', description: 'A short and quiet float with the hills turning gold.', hours: 2, priceJd: 35, icon: Icons.wb_twilight_rounded, tag: 'Evening'),
      Experience(id: 'dead-3', destinationId: 'dead-sea', title: 'Wellness spa package', description: 'Massage and mineral pool at a seaside resort.', hours: 3, priceJd: 70, icon: Icons.self_improvement_rounded, tag: 'Relax'),
    ],
    'jerash': [
      Experience(id: 'jer-1', destinationId: 'jerash', title: 'Roman city guided tour', description: 'The colonnaded street, theatres and temples with a guide.', hours: 2, priceJd: 25, icon: Icons.account_balance_rounded, tag: 'Guided'),
      Experience(id: 'jer-2', destinationId: 'jerash', title: 'Chariot and gladiator show', description: 'A lively re-enactment inside the old hippodrome.', hours: 1, priceJd: 15, icon: Icons.theater_comedy_rounded, tag: 'Show'),
      Experience(id: 'jer-3', destinationId: 'jerash', title: 'Photography walk', description: 'Golden hour among the columns with tips from a local photographer.', hours: 2, priceJd: 20, icon: Icons.photo_camera_rounded, tag: 'Creative'),
    ],
    'ajloun': [
      Experience(id: 'ajl-1', destinationId: 'ajloun', title: 'Castle and forest hike', description: 'A guided loop through the pines to the hilltop castle.', hours: 4, priceJd: 30, icon: Icons.hiking_rounded, tag: 'Nature'),
      Experience(id: 'ajl-2', destinationId: 'ajloun', title: 'Soap and olive workshop', description: 'Make traditional olive-oil soap with a local cooperative.', hours: 2, priceJd: 20, icon: Icons.soap_rounded, tag: 'Local'),
    ],
    'amman': [
      Experience(id: 'amm-2', destinationId: 'amman', title: 'Citadel and theatre tour', description: 'Two ancient landmarks with stories from a local guide.', hours: 3, priceJd: 30, icon: Icons.account_balance_rounded, tag: 'Guided'),
      Experience(id: 'amm-3', destinationId: 'amman', title: 'Street art and cafes walk', description: 'Murals, bookshops and cafes around Jabal Amman.', hours: 2, priceJd: 25, icon: Icons.palette_rounded, tag: 'Creative'),
    ],
    'umm-qais': [
      Experience(id: 'umq-1', destinationId: 'umm-qais', title: 'Gadara guided tour', description: 'Walk the theatre and colonnaded street with a local guide.', hours: 2, priceJd: 15, icon: Icons.museum_rounded, tag: 'Culture'),
    ],
    'main-springs': [
      Experience(id: 'mai-1', destinationId: 'main-springs', title: 'Hot springs day pass', description: 'Entry to the thermal pools and waterfalls.', hours: 4, priceJd: 35, icon: Icons.spa_rounded, tag: 'Relax'),
    ],
    'aqaba': [
      Experience(id: 'aqa-1', destinationId: 'aqaba', title: 'Snorkeling trip', description: 'Boat ride to the reef with gear and a guide included.', hours: 3, priceJd: 40, icon: Icons.scuba_diving_rounded, tag: 'Water'),
      Experience(id: 'aqa-2', destinationId: 'aqaba', title: 'Intro to diving', description: 'A supervised first dive in calm shallow water.', hours: 4, priceJd: 75, icon: Icons.waves_rounded, tag: 'Adventure'),
      Experience(id: 'aqa-3', destinationId: 'aqaba', title: 'Glass-bottom boat', description: 'See the coral without getting wet.', hours: 1, priceJd: 20, icon: Icons.directions_boat_rounded, tag: 'Family'),
    ],
  };

  Experience? _findExperience(String id) {
    for (final list in _experiences.values) {
      for (final e in list) {
        if (e.id == id) return e;
      }
    }
    return null;
  }

  void _restore() {
    final saved = PrefsStore().getJson(_key);
    if (saved is! List) return;
    for (final raw in saved) {
      if (raw is! Map<String, dynamic>) continue;
      final experience = _findExperience(raw['experienceId'] as String? ?? '');
      final destination =
          DestinationDataSource().findSync(raw['destinationId'] as String? ?? '');
      final date = DateTime.tryParse(raw['date'] as String? ?? '');
      if (experience == null || destination == null || date == null) continue;
      final id = raw['id'] as String;
      _bookings.add(Booking(
        id: id,
        code: raw['code'] as String,
        experience: experience,
        destination: destination,
        date: date,
        guests: raw['guests'] as int,
        total: raw['total'] as int,
        status: raw['status'] == 'cancelled'
            ? BookingStatus.cancelled
            : BookingStatus.confirmed,
      ));
      final n = int.tryParse(id) ?? 0;
      if (n >= _counter) _counter = n + 1;
    }
  }

  void _persist() {
    PrefsStore().setJson(_key, [
      for (final b in _bookings)
        {
          'id': b.id,
          'code': b.code,
          'experienceId': b.experience.id,
          'destinationId': b.destination.id,
          'date': b.date.toIso8601String(),
          'guests': b.guests,
          'total': b.total,
          'status': b.status.name,
        },
    ]);
  }

  @override
  List<Experience> experiencesFor(String destinationId) =>
      _experiences[destinationId] ?? const [];

  @override
  List<Booking> bookings() => List.unmodifiable(_bookings.reversed);

  @override
  Booking create({
    required Experience experience,
    required Destination destination,
    required DateTime date,
    required int guests,
  }) {
    final id = '${_counter++}';
    final booking = Booking(
      id: id,
      code: 'RHL-$id',
      experience: experience,
      destination: destination,
      date: date,
      guests: guests,
      total: experience.priceJd * guests,
    );
    _bookings.add(booking);
    _persist();
    return booking;
  }

  @override
  void cancel(String id) {
    for (final b in _bookings) {
      if (b.id == id) b.status = BookingStatus.cancelled;
    }
    _persist();
  }
}
