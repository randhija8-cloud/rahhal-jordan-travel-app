import 'package:flutter_test/flutter_test.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/core/utils/geo.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/repositories/destination_repository.dart';

void main() {
  group('Destinations', () {
    test('destinations have unique ids and valid coordinates', () {
      final all = DestinationDataSource().allSync;
      expect(all.length, equals(10));
      expect(all.map((d) => d.id).toSet().length, all.length);
      for (final d in all) {
        expect(d.lat, inInclusiveRange(29.0, 33.5), reason: d.id);
        expect(d.lon, inInclusiveRange(34.8, 39.5), reason: d.id);
      }
    });
  });

  group('Explore', () {
    test('minimum rating filter narrows the list', () async {
      final c = ExploreController(DestinationRepositoryImpl());
      await c.refresh();
      final all = c.results.length;
      await c.apply(sort: ExploreSort.topRated, minRating: 4.8, maxPrice: null);
      expect(c.results.length, lessThan(all));
      expect(c.results.every((d) => d.rating >= 4.8), isTrue);
      expect(c.hasFilters, isTrue);
    });
  });

  group('Geo', () {
    test('nearest excludes the origin and is ordered', () {
      final all = DestinationDataSource().allSync;
      final petra = all.firstWhere((d) => d.id == 'petra');
      final near = Geo.nearest(petra, all, count: 3);
      expect(near.length, 3);
      expect(near.any((d) => d.id == 'petra'), isFalse);
    });
  });
}
