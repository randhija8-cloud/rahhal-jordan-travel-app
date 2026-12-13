import 'package:flutter/foundation.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/favorites_repository.dart';

class FavoritesController extends ChangeNotifier {
  FavoritesController(this._repository);

  final FavoritesRepository _repository;

  List<Destination> get items => _repository.getAll();
  int get count => _repository.getAll().length;

  bool isFavorite(String id) => _repository.contains(id);

  /// Returns true when the destination was added.
  bool toggle(Destination destination) {
    final added = _repository.toggle(destination);
    notifyListeners();
    return added;
  }
}
