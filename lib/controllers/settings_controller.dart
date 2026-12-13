import 'package:flutter/foundation.dart';
import 'package:rahhal/models/app_settings.dart';
import 'package:rahhal/repositories/settings_repository.dart';

class SettingsController extends ChangeNotifier {
  SettingsController(this._repository);

  final SettingsRepository _repository;

  /// Always read from the repository, because the theme and language
  /// controllers also write to it.
  AppSettings get settings => _repository.load();

  bool get onboardingDone => settings.onboardingDone;

  void _update(AppSettings Function(AppSettings current) change) {
    _repository.save(change(_repository.load()));
    notifyListeners();
  }

  void setCelsius(bool value) =>
      _update((s) => s.copyWith(useCelsius: value));
  void setCurrency(String code) =>
      _update((s) => s.copyWith(currencyCode: code));
  void setNotifications(bool value) =>
      _update((s) => s.copyWith(notificationsOn: value));
  void setTips(bool value) => _update((s) => s.copyWith(tipsOn: value));
  void setOffers(bool value) => _update((s) => s.copyWith(offersOn: value));
  void completeOnboarding() =>
      _update((s) => s.copyWith(onboardingDone: true));

  /// Formats a Celsius value using the chosen unit.
  String temp(int celsius) => settings.useCelsius
      ? '$celsius°C'
      : '${(celsius * 9 / 5 + 32).round()}°F';
}
