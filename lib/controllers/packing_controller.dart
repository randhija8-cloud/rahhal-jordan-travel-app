import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/packing_item.dart';
import 'package:rahhal/repositories/packing_repository.dart';

class PackingController extends ChangeNotifier {
  PackingController(this._repository);

  final PackingRepository _repository;

  List<PackingItem> get items => _repository.all();
  int get total => items.length;
  int get done => items.where((i) => i.checked).length;
  double get progress => total == 0 ? 0 : done / total;

  /// Group names in the order they first appear.
  List<String> get groups {
    final seen = <String>[];
    for (final i in items) {
      if (!seen.contains(i.group)) seen.add(i.group);
    }
    return seen;
  }

  List<PackingItem> inGroup(String group) =>
      items.where((i) => i.group == group).toList();

  void toggle(String id) {
    _repository.toggle(id);
    notifyListeners();
  }

  void add(String group, String label) {
    final clean = label.trim();
    if (clean.isEmpty) return;
    _repository.add(group, clean);
    notifyListeners();
  }

  void remove(String id) {
    _repository.remove(id);
    notifyListeners();
  }

  void reset() {
    _repository.reset();
    notifyListeners();
  }

  /// Group used for items suggested from the user's trip.
  static const tripGroup = 'For your trip';

  /// Extra items worth packing for the given destinations. Labels are in
  /// English and translated by the views.
  static List<String> suggestionsFor(List<Destination> destinations) {
    final ids = destinations.map((d) => d.id).toSet();
    final out = <String>[];
    void add(String label) {
      if (!out.contains(label)) out.add(label);
    }

    if (ids.contains('petra')) {
      add('Closed hiking shoes');
      add('Light scarf for sun and dust');
    }
    if (ids.contains('wadi-rum')) {
      add('Headlamp or torch');
      add('Warm layer for desert nights');
      add('Scarf or shemagh');
    }
    if (ids.contains('dead-sea')) {
      add('Old swimwear (salt can stain)');
      add('Flip flops');
    }
    if (ids.contains('aqaba')) {
      add('Reef-safe sunscreen');
      add('Snorkel mask');
    }
    if (ids.contains('jerash') || ids.contains('amman')) {
      add('Light rain jacket for winter');
    }
    if (ids.contains('ajloun')) {
      add('Insect repellent');
    }
    return out;
  }

  /// Adds the suggestions that are not already on the list.
  /// Returns how many items were added.
  int addSuggestions(List<Destination> destinations) {
    final existing = items.map((i) => i.label).toSet();
    var added = 0;
    for (final label in suggestionsFor(destinations)) {
      if (existing.contains(label)) continue;
      _repository.add(tripGroup, label);
      added += 1;
    }
    if (added > 0) notifyListeners();
    return added;
  }
}
