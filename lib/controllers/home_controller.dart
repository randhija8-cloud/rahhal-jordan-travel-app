import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_repository.dart';

enum LoadState { loading, loaded, error }

class HomeController extends ChangeNotifier {
  HomeController(this._repository);

  final DestinationRepository _repository;

  LoadState _state = LoadState.loading;
  List<Destination> _all = [];
  DestCategory _category = DestCategory.all;

  LoadState get state => _state;
  DestCategory get category => _category;
  List<Destination> get all => _all;

  /// Destinations filtered by the selected category chip.
  List<Destination> get items => _category == DestCategory.all
      ? _all
      : _all.where((d) => d.category == _category).toList();

  List<Destination> get topRated {
    final list = [..._all]..sort((a, b) => b.rating.compareTo(a.rating));
    return list.take(4).toList();
  }

  Future<void> load() async {
    _state = LoadState.loading;
    notifyListeners();
    try {
      _all = await _repository.fetchAll();
      _state = LoadState.loaded;
    } catch (_) {
      _state = LoadState.error;
    }
    notifyListeners();
  }

  void selectCategory(DestCategory category) {
    if (category == _category) return;
    _category = category;
    notifyListeners();
  }
}
