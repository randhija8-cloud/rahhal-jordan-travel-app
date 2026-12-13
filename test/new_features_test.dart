import 'package:flutter_test/flutter_test.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/currency_controller.dart';
import 'package:rahhal/controllers/notifications_controller.dart';
import 'package:rahhal/controllers/packing_controller.dart';
import 'package:rahhal/controllers/passport_controller.dart';
import 'package:rahhal/controllers/phrasebook_controller.dart';
import 'package:rahhal/controllers/quiz_controller.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/controllers/seasons_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/controllers/weather_controller.dart';
import 'package:rahhal/core/utils/validators.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/phrase.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/repositories/auth_repository.dart';
import 'package:rahhal/repositories/booking_repository.dart';
import 'package:rahhal/repositories/currency_repository.dart';
import 'package:rahhal/repositories/destination_repository.dart';
import 'package:rahhal/repositories/notification_repository.dart';
import 'package:rahhal/repositories/packing_repository.dart';
import 'package:rahhal/repositories/passport_repository.dart';
import 'package:rahhal/repositories/phrasebook_repository.dart';
import 'package:rahhal/repositories/quiz_repository.dart';
import 'package:rahhal/repositories/review_repository.dart';
import 'package:rahhal/repositories/settings_repository.dart';
import 'package:rahhal/repositories/trip_repository.dart';
import 'package:rahhal/repositories/weather_repository.dart';

void main() {
  late List<Destination> all;

  setUpAll(() async {
    all = await DestinationRepositoryImpl().fetchAll();
  });

  group('Validators', () {
    test('email', () {
      expect(Validators.email('a@b.co'), isNull);
      expect(Validators.email('nope'), isNotNull);
      expect(Validators.email(''), isNotNull);
    });

    test('password needs six characters', () {
      expect(Validators.password('12345'), isNotNull);
      expect(Validators.password('123456'), isNull);
    });
  });

  group('Currency', () {
    test('JOD to USD and back', () {
      final c = CurrencyController(CurrencyRepositoryImpl());
      c.setAmount(10);
      c.setFrom('JOD');
      c.setTo('USD');
      expect(c.result, closeTo(14.1, 0.001));
      c.swap();
      c.setAmount(c.result);
      expect(c.result, closeTo(10, 0.001));
    });
  });

  group('Weather', () {
    test('forecast has the requested number of days', () async {
      final days = await WeatherRepositoryImpl().forecast(all.first, days: 5);
      expect(days.length, 5);
      for (final d in days) {
        expect(d.highC, greaterThan(d.lowC));
        expect(d.rainPct, inInclusiveRange(0, 100));
      }
    });

    test('controller loads', () async {
      final c = WeatherController(WeatherRepositoryImpl());
      await c.load(all.first);
      expect(c.state, WeatherLoad.loaded);
      expect(c.forecast.length, 7);
      expect(c.now, isNotNull);
    });
  });

  group('Phrasebook', () {
    test('filters by category and query', () {
      final c = PhrasebookController(PhrasebookRepositoryImpl());
      c.selectCategory(PhraseCategory.emergency);
      expect(c.items.every((p) => p.category == PhraseCategory.emergency), isTrue);
      c.selectCategory(null);
      c.setQuery('thank');
      expect(c.items.single.english, 'Thank you');
    });

    test('saved only', () {
      final c = PhrasebookController(PhrasebookRepositoryImpl());
      c.setQuery('');
      c.toggleSaved('g1');
      c.toggleSavedOnly();
      expect(c.items.map((p) => p.id), contains('g1'));
      c.toggleSavedOnly();
      c.toggleSaved('g1');
    });
  });

  group('Reviews', () {
    test('adding a review updates the average and count', () {
      final c = ReviewController(ReviewRepositoryImpl());
      final before = c.forDestination('petra').length;
      c.add(destinationId: 'petra', author: 'Tester', rating: 1, text: 'ok');
      expect(c.forDestination('petra').length, before + 1);
      expect(c.myCount, 1);
      expect(c.distribution('petra')[0], greaterThanOrEqualTo(1));
    });
  });

  group('Bookings', () {
    test('create and cancel', () {
      final c = BookingController(BookingRepositoryImpl());
      final dest = all.firstWhere((d) => d.id == 'petra');
      final exp = c.experiencesFor('petra').first;
      final before = c.count;
      final booking = c.book(
        experience: exp,
        destination: dest,
        date: DateTime(2030, 1, 1),
        guests: 3,
      );
      expect(booking.total, exp.priceJd * 3);
      expect(c.count, before + 1);
      c.cancel(booking.id);
      expect(c.count, before);
    });

    test('every destination has experiences', () {
      final repo = BookingRepositoryImpl();
      for (final d in all) {
        expect(repo.experiencesFor(d.id), isNotEmpty);
      }
    });
  });

  group('Notifications', () {
    test('mark all read', () {
      final c = NotificationsController(NotificationRepositoryImpl());
      c.markAllRead();
      expect(c.unread, 0);
    });
  });

  group('Packing', () {
    test('progress follows toggles', () {
      final c = PackingController(PackingRepositoryImpl());
      c.reset();
      expect(c.progress, 0);
      c.toggle(c.items.first.id);
      expect(c.done, 1);
      c.add('Extras', 'Hat');
      expect(c.total, greaterThan(c.done));
      c.reset();
    });
  });

  group('Quiz', () {
    test('answering all questions gives sorted results', () {
      final c = QuizController(QuizRepositoryImpl());
      c.restart();
      while (!c.isDone) {
        c.choose(c.current!.options.first);
      }
      final results = c.results(all);
      expect(results.length, all.length);
      for (var i = 1; i < results.length; i++) {
        expect(results[i - 1].percent, greaterThanOrEqualTo(results[i].percent));
      }
      c.back();
      expect(c.isDone, isFalse);
    });
  });

  group('Trip schedule and budget', () {
    test('schedule places stops back to back', () {
      final trip = TripController(TripRepositoryImpl());
      trip.clear();
      trip.add(all[0]);
      trip.add(all[1]);
      trip.setStartDate(DateTime(2030, 3, 30));
      final s = trip.schedule;
      expect(s.length, 2);
      expect(s[0].start, DateTime(2030, 3, 30));
      expect(
        s[1].start,
        DateTime(2030, 3, 30 + trip.stops[0].days),
      );
      expect(trip.endDate, DateTime(2030, 3, 30 + trip.totalDays - 1));
      trip.clear();
    });

    test('budget scales with style and travelers', () {
      final trip = TripController(TripRepositoryImpl());
      trip.clear();
      trip.add(all[0]);
      trip.setStyle(TravelStyle.comfort);
      trip.changeTravelers(-(trip.travelers - 1));
      expect(trip.travelers, 1);
      final base = trip.estimatedTotal;
      expect(base, trip.totalCost);
      trip.setStyle(TravelStyle.luxury);
      expect(trip.estimatedTotal, greaterThan(base));
      final parts = trip.breakdown;
      expect(parts.fold<double>(0, (a, l) => a + l.share), closeTo(1.0, 0.001));
      trip.clear();
    });
  });

  group('Passport', () {
    test('toggle and achievements', () {
      final c = PassportController(PassportRepositoryImpl());
      final before = c.count;
      expect(c.toggle('petra'), isTrue);
      expect(c.count, before + 1);
      final badges = c.achievements(
        totalDestinations: all.length,
        favorites: 0,
        tripStops: 0,
        bookings: 0,
        reviews: 0,
      );
      expect(badges.firstWhere((b) => b.id == 'first-stamp').unlocked, isTrue);
      expect(c.toggle('petra'), isFalse);
    });
  });

  group('Seasons', () {
    test('selecting a month filters destinations', () {
      final c = SeasonsController();
      c.select(4);
      final best = c.bestFor(all);
      expect(best.every((d) => d.bestMonths.contains(4)), isTrue);
      c.select(13);
      expect(c.month, 4);
    });
  });

  group('Settings and auth', () {
    test('temperature unit', () {
      final c = SettingsController(SettingsRepositoryImpl());
      c.setCelsius(true);
      expect(c.temp(20), '20°C');
      c.setCelsius(false);
      expect(c.temp(20), '68°F');
      c.setCelsius(true);
    });

    test('sign in and out', () async {
      final c = AuthController(AuthRepositoryImpl());
      await c.signIn('sara@example.com', 'secret1');
      expect(c.signedIn, isTrue);
      expect(c.profile.name, 'sara');
      c.updateProfile(country: 'Jordan');
      expect(c.profile.country, 'Jordan');
      c.signOut();
      expect(c.signedIn, isFalse);
    });
  });
}
