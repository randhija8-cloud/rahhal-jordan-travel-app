import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_repository.dart';

enum ExploreSort { topRated, priceLow, name }

extension ExploreSortX on ExploreSort {
  String get label => switch (this) {
        ExploreSort.topRated => 'Top rated',
        ExploreSort.priceLow => 'Lowest price',
        ExploreSort.name => 'A to Z',
      };
}

class ExploreController extends ChangeNotifier {
  ExploreController(this._repository);

  final DestinationRepository _repository;

  String _query = '';
  DestCategory _category = DestCategory.all;
  ExploreSort _sort = ExploreSort.topRated;
  List<Destination> _results = [];
  bool _loading = true;
  bool _showMap = false;
  Destination? _selected;
  double _minRating = 0;
  int? _maxPrice;

  /// Text field of the Explore search box.
  final TextEditingController searchController = TextEditingController();

  /// Pin selected on the map.
  Destination? get selected => _selected;

  String get query => _query;
  DestCategory get category => _category;
  ExploreSort get sort => _sort;
  List<Destination> get results => _results;
  bool get loading => _loading;
  bool get showMap => _showMap;
  double get minRating => _minRating;
  int? get maxPrice => _maxPrice;

  /// True when a rating or budget filter is active (the sort is not a filter).
  bool get hasFilters => _minRating > 0 || _maxPrice != null;

  /// Number of active filters, shown on the filter button.
  int get filterCount => (_minRating > 0 ? 1 : 0) + (_maxPrice != null ? 1 : 0);

  /// Destinations worth suggesting: the best rated ones, ignoring filters.
  List<Destination> get suggested => _suggested;
  List<Destination> _suggested = [];

  Future<void> refresh() async {
    final found = await _repository.search(_query, category: _category);
    switch (_sort) {
      case ExploreSort.topRated:
        found.sort((a, b) => b.rating.compareTo(a.rating));
      case ExploreSort.priceLow:
        found.sort((a, b) => a.pricePerDay.compareTo(b.pricePerDay));
      case ExploreSort.name:
        found.sort((a, b) => a.name.compareTo(b.name));
    }
    final all = await _repository.fetchAll();
    _suggested = ([...all]..sort((a, b) => b.rating.compareTo(a.rating))).take(4).toList();
    _results = found
        .where((d) => d.rating >= _minRating)
        .where((d) => _maxPrice == null || d.pricePerDay <= _maxPrice!)
        .toList();
    _loading = false;
    notifyListeners();
  }

  void setQuery(String value) {
    _query = value;
    refresh();
  }

  void setCategory(DestCategory value) {
    _category = value;
    refresh();
  }

  void select(Destination? value) {
    _selected = value;
    notifyListeners();
  }

  void setView({required bool map}) {
    if (_showMap == map) return;
    _showMap = map;
    notifyListeners();
  }

  void setFilters({double? minRating, int? maxPrice, bool clearPrice = false}) {
    if (minRating != null) _minRating = minRating;
    if (clearPrice) {
      _maxPrice = null;
    } else if (maxPrice != null) {
      _maxPrice = maxPrice;
    }
    refresh();
  }

  /// Applies sort and filters together with a single refresh.
  Future<void> apply({required ExploreSort sort, required double minRating, int? maxPrice}) {
    _sort = sort;
    _minRating = minRating;
    _maxPrice = maxPrice;
    return refresh();
  }

  void clearAll() {
    searchController.clear();
    _query = '';
    _category = DestCategory.all;
    _minRating = 0;
    _maxPrice = null;
    refresh();
  }

  void setSort(ExploreSort value) {
    _sort = value;
    refresh();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
