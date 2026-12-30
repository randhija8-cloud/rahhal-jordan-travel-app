import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_data_source.dart';

abstract class FavoritesRepository {
  List<Destination> getAll();
  bool contains(String id);

  /// Returns true when the destination is now a favourite.
  bool toggle(Destination destination);
}

class FavoritesRepositoryImpl implements FavoritesRepository {
  FavoritesRepositoryImpl._internal() {
    for (final id in PrefsStore().getStringList(_key)) {
      final d = DestinationDataSource().findSync(id);
      if (d != null) _items[id] = d;
    }
  }
  static final FavoritesRepositoryImpl _instance =
      FavoritesRepositoryImpl._internal();
  factory FavoritesRepositoryImpl() => _instance;

  static const _key = 'favorites.v1';

  final Map<String, Destination> _items = {};

  void _persist() => PrefsStore().setStringList(_key, _items.keys.toList());

  @override
  List<Destination> getAll() => _items.values.toList();

  @override
  bool contains(String id) => _items.containsKey(id);

  @override
  bool toggle(Destination destination) {
    final removed = _items.remove(destination.id) != null;
    if (!removed) _items[destination.id] = destination;
    _persist();
    return !removed;
  }
}
