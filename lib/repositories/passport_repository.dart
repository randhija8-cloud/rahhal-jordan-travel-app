import 'package:rahhal/core/storage/prefs_store.dart';

abstract class PassportRepository {
  Set<String> visited();
  bool isVisited(String id);

  /// Returns true when the destination is now marked as visited.
  bool toggle(String id);
}

class PassportRepositoryImpl implements PassportRepository {
  PassportRepositoryImpl._internal() {
    _visited.addAll(PrefsStore().getStringList(_key));
  }
  static const _key = 'passport.v1';
  static final PassportRepositoryImpl _instance = PassportRepositoryImpl._internal();
  factory PassportRepositoryImpl() => _instance;

  final Set<String> _visited = {};

  @override
  Set<String> visited() => Set.unmodifiable(_visited);

  @override
  bool isVisited(String id) => _visited.contains(id);

  @override
  bool toggle(String id) {
    final removed = _visited.remove(id);
    if (!removed) _visited.add(id);
    PrefsStore().setStringList(_key, _visited.toList());
    return !removed;
  }
}
