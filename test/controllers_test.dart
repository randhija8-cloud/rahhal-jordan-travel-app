import 'package:flutter_test/flutter_test.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_repository.dart';
import 'package:rahhal/repositories/favorites_repository.dart';
import 'package:rahhal/repositories/trip_repository.dart';

void main() {
  group('Singletons', () {
    test('repositories return the same instance', () {
      expect(
        identical(DestinationRepositoryImpl(), DestinationRepositoryImpl()),
        isTrue,
      );
      expect(identical(TripRepositoryImpl(), TripRepositoryImpl()), isTrue);
    });
  });

  group('DestinationRepository', () {
    test('fetchAll returns seven destinations', () async {
      final all = await DestinationRepositoryImpl().fetchAll();
      expect(all.length, 7);
    });

    test('search filters by query and category', () async {
      final repo = DestinationRepositoryImpl();
      final byName = await repo.search('petra');
      expect(byName.single.id, 'petra');

      final heritage =
          await repo.search('', category: DestCategory.heritage);
      expect(heritage.every((d) => d.category == DestCategory.heritage), isTrue);
    });

    test('fetchById returns null for unknown id', () async {
      expect(await DestinationRepositoryImpl().fetchById('nope'), isNull);
    });
  });

  group('TripController', () {
    late TripController trip;
    late Destination petra;
    late Destination rum;

    setUp(() async {
      TripRepositoryImpl().clear();
      trip = TripController(TripRepositoryImpl());
      final all = await DestinationRepositoryImpl().fetchAll();
      petra = all.firstWhere((d) => d.id == 'petra');
      rum = all.firstWhere((d) => d.id == 'wadi-rum');
    });

    test('adds a destination once', () {
      expect(trip.add(petra), isTrue);
      expect(trip.add(petra), isFalse);
      expect(trip.stops.length, 1);
    });

    test('computes total days and cost', () {
      trip.add(petra);
      trip.add(rum);
      expect(trip.totalDays, petra.suggestedDays + rum.suggestedDays);
      expect(
        trip.totalCost,
        petra.suggestedDays * petra.pricePerDay +
            rum.suggestedDays * rum.pricePerDay,
      );
    });

    test('reorder follows ReorderableListView semantics', () {
      trip.add(petra);
      trip.add(rum);
      trip.reorder(0, 2);
      expect(trip.stops.first.destination.id, 'wadi-rum');
    });

    test('days are clamped between 1 and 14', () {
      trip.add(petra);
      for (var i = 0; i < 30; i++) {
        trip.changeDays('petra', -1);
      }
      expect(trip.stops.first.days, 1);
      for (var i = 0; i < 30; i++) {
        trip.changeDays('petra', 1);
      }
      expect(trip.stops.first.days, 14);
    });
  });

  group('FavoritesController', () {
    test('toggle adds and removes', () async {
      final favorites = FavoritesController(FavoritesRepositoryImpl());
      final all = await DestinationRepositoryImpl().fetchAll();
      final jerash = all.firstWhere((d) => d.id == 'jerash');

      expect(favorites.toggle(jerash), isTrue);
      expect(favorites.isFavorite('jerash'), isTrue);
      expect(favorites.toggle(jerash), isFalse);
      expect(favorites.count, 0);
    });
  });

  group('ExploreController', () {
    test('sorts by price ascending', () async {
      final explore = ExploreController(DestinationRepositoryImpl());
      explore.setSort(ExploreSort.priceLow);
      await explore.refresh();
      final prices = explore.results.map((d) => d.pricePerDay).toList();
      final sorted = [...prices]..sort();
      expect(prices, sorted);
    });
  });
}
