import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/models/app_settings.dart';

abstract class SettingsRepository {
  AppSettings load();
  void save(AppSettings settings);
}

/// Singleton that keeps the settings in memory and mirrors them to disk.
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl._internal() {
    final saved = PrefsStore().getJson(_key);
    if (saved is Map<String, dynamic>) {
      _settings = AppSettings.fromJson(saved);
    }
  }
  static final SettingsRepositoryImpl _instance =
      SettingsRepositoryImpl._internal();
  factory SettingsRepositoryImpl() => _instance;

  static const _key = 'settings.v1';

  AppSettings _settings = const AppSettings();

  @override
  AppSettings load() => _settings;

  @override
  void save(AppSettings settings) {
    _settings = settings;
    PrefsStore().setJson(_key, settings.toJson());
  }
}
