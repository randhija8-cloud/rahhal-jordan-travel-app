import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/packing_item.dart';

abstract class PackingRepository {
  List<PackingItem> all();
  void toggle(String id);
  PackingItem add(String group, String label);
  void remove(String id);
  void reset();
}

/// Singleton packing list. It is saved on the device after every change.
class PackingRepositoryImpl implements PackingRepository {
  PackingRepositoryImpl._internal() {
    _restore();
  }
  static final PackingRepositoryImpl _instance = PackingRepositoryImpl._internal();
  factory PackingRepositoryImpl() => _instance;

  static const _key = 'packing.v1';

  final List<PackingItem> _items = [];
  int _counter = 0;

  /// Group names are stored in English and translated by the views.
  static const Map<String, List<String>> _defaults = {
    'Documents': ['Passport', 'Visa or entry documents', 'Travel insurance', 'Booking confirmations'],
    'Clothing': ['Light layers', 'Warm jacket for evenings', 'Modest outfits for towns', 'Swimsuit', 'Comfortable walking shoes'],
    'Health and sun': ['Sunscreen', 'Hat and sunglasses', 'Reusable water bottle', 'Basic first-aid kit'],
    'Tech': ['Phone charger', 'Power adapter', 'Power bank', 'Offline maps'],
    'Extras': ['Small cash in JD', 'Daypack', 'Camera'],
  };

  void _restore() {
    final saved = PrefsStore().getJson(_key);
    if (saved is List) {
      for (final raw in saved) {
        if (raw is Map<String, dynamic>) _items.add(PackingItem.fromJson(raw));
      }
      for (final i in _items) {
        final n = int.tryParse(i.id.replaceFirst('p', '')) ?? 0;
        if (n >= _counter) _counter = n + 1;
      }
    }
    if (_items.isEmpty) {
      _defaults.forEach((group, labels) {
        for (final label in labels) {
          _items.add(PackingItem(id: 'p${_counter++}', group: group, label: label));
        }
      });
    }
  }

  void _persist() => PrefsStore().setJson(_key, [for (final i in _items) i.toJson()]);

  @override
  List<PackingItem> all() => List.unmodifiable(_items);

  @override
  void toggle(String id) {
    for (final i in _items) {
      if (i.id == id) i.checked = !i.checked;
    }
    _persist();
  }

  @override
  PackingItem add(String group, String label) {
    final item = PackingItem(id: 'p${_counter++}', group: group, label: label);
    _items.add(item);
    _persist();
    return item;
  }

  @override
  void remove(String id) {
    _items.removeWhere((i) => i.id == id);
    _persist();
  }

  @override
  void reset() {
    for (final i in _items) {
      i.checked = false;
    }
    _persist();
  }
}
