import 'package:flutter/material.dart';
import 'package:rahhal/repositories/settings_repository.dart';

class ThemeController extends ChangeNotifier {
  ThemeController(this._repository)
      : _mode =
            _repository.load().darkMode ? ThemeMode.dark : ThemeMode.light;

  final SettingsRepository _repository;
  ThemeMode _mode;

  ThemeMode get mode => _mode;
  bool get isDark => _mode == ThemeMode.dark;

  void setDark(bool value) {
    _mode = value ? ThemeMode.dark : ThemeMode.light;
    _repository.save(_repository.load().copyWith(darkMode: value));
    notifyListeners();
  }
}
