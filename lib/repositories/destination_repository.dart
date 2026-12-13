import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_data_source.dart';

/// Contract the controllers depend on. Controllers never see the data source.
abstract class DestinationRepository {
  Future<List<Destination>> fetchAll();
  Future<Destination?> fetchById(String id);
  Future<List<Destination>> search(
    String query, {
    DestCategory category = DestCategory.all,
  });
}

/// Singleton implementation backed by [DestinationDataSource] with a cache.
class DestinationRepositoryImpl implements DestinationRepository {
  DestinationRepositoryImpl._internal();
  static final DestinationRepositoryImpl _instance =
      DestinationRepositoryImpl._internal();
  factory DestinationRepositoryImpl() => _instance;

  final DestinationDataSource _source = DestinationDataSource();
  List<Destination>? _cache;

  @override
  Future<List<Destination>> fetchAll() async {
    return _cache ??= await _source.loadAll();
  }

  @override
  Future<Destination?> fetchById(String id) async {
    final all = await fetchAll();
    for (final d in all) {
      if (d.id == id) return d;
    }
    return null;
  }

  @override
  Future<List<Destination>> search(
    String query, {
    DestCategory category = DestCategory.all,
  }) async {
    final all = await fetchAll();
    final q = query.trim().toLowerCase();
    return all.where((d) {
      final matchesCategory =
          category == DestCategory.all || d.category == category;
      final matchesQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.region.toLowerCase().contains(q) ||
          d.tagline.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }
}
