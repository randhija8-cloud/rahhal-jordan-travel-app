class AppSettings {
  const AppSettings({
    this.useCelsius = true,
    this.currencyCode = 'USD',
    this.notificationsOn = true,
    this.tipsOn = true,
    this.offersOn = false,
    this.darkMode = false,
    this.languageCode = 'en',
    this.onboardingDone = false,
  });

  final bool useCelsius;
  final String currencyCode;
  final bool notificationsOn;
  final bool tipsOn;
  final bool offersOn;
  final bool darkMode;
  final String languageCode;
  final bool onboardingDone;

  AppSettings copyWith({
    bool? useCelsius,
    String? currencyCode,
    bool? notificationsOn,
    bool? tipsOn,
    bool? offersOn,
    bool? darkMode,
    String? languageCode,
    bool? onboardingDone,
  }) {
    return AppSettings(
      useCelsius: useCelsius ?? this.useCelsius,
      currencyCode: currencyCode ?? this.currencyCode,
      notificationsOn: notificationsOn ?? this.notificationsOn,
      tipsOn: tipsOn ?? this.tipsOn,
      offersOn: offersOn ?? this.offersOn,
      darkMode: darkMode ?? this.darkMode,
      languageCode: languageCode ?? this.languageCode,
      onboardingDone: onboardingDone ?? this.onboardingDone,
    );
  }

  Map<String, Object> toJson() => {
        'useCelsius': useCelsius,
        'currencyCode': currencyCode,
        'notificationsOn': notificationsOn,
        'tipsOn': tipsOn,
        'offersOn': offersOn,
        'darkMode': darkMode,
        'languageCode': languageCode,
        'onboardingDone': onboardingDone,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) {
    const d = AppSettings();
    return AppSettings(
      useCelsius: json['useCelsius'] as bool? ?? d.useCelsius,
      currencyCode: json['currencyCode'] as String? ?? d.currencyCode,
      notificationsOn: json['notificationsOn'] as bool? ?? d.notificationsOn,
      tipsOn: json['tipsOn'] as bool? ?? d.tipsOn,
      offersOn: json['offersOn'] as bool? ?? d.offersOn,
      darkMode: json['darkMode'] as bool? ?? d.darkMode,
      languageCode: json['languageCode'] as String? ?? d.languageCode,
      onboardingDone: json['onboardingDone'] as bool? ?? d.onboardingDone,
    );
  }
}
