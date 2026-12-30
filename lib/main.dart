import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/compare_controller.dart';
import 'package:rahhal/controllers/currency_controller.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/controllers/guide_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/notifications_controller.dart';
import 'package:rahhal/controllers/onboarding_controller.dart';
import 'package:rahhal/controllers/packing_controller.dart';
import 'package:rahhal/controllers/passport_controller.dart';
import 'package:rahhal/controllers/phrasebook_controller.dart';
import 'package:rahhal/controllers/quiz_controller.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/controllers/seasons_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/controllers/theme_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/controllers/weather_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/storage/prefs_store.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/repositories/auth_repository.dart';
import 'package:rahhal/repositories/booking_repository.dart';
import 'package:rahhal/repositories/currency_repository.dart';
import 'package:rahhal/repositories/destination_repository.dart';
import 'package:rahhal/repositories/favorites_repository.dart';
import 'package:rahhal/repositories/guide_repository.dart';
import 'package:rahhal/repositories/notification_repository.dart';
import 'package:rahhal/repositories/packing_repository.dart';
import 'package:rahhal/repositories/passport_repository.dart';
import 'package:rahhal/repositories/phrasebook_repository.dart';
import 'package:rahhal/repositories/quiz_repository.dart';
import 'package:rahhal/repositories/review_repository.dart';
import 'package:rahhal/repositories/settings_repository.dart';
import 'package:rahhal/repositories/trip_repository.dart';
import 'package:rahhal/repositories/weather_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsStore().init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );
  runApp(const RahhalApp());
}

class RahhalApp extends StatelessWidget {
  const RahhalApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Repositories are singletons; controllers receive them by constructor.
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ThemeController(SettingsRepositoryImpl()),
        ),
        ChangeNotifierProvider(create: (_) => NavController()),
        ChangeNotifierProvider(create: (_) => OnboardingController()),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => HomeController(DestinationRepositoryImpl())..load(),
        ),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) =>
              ExploreController(DestinationRepositoryImpl())..refresh(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritesController(FavoritesRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => TripController(TripRepositoryImpl()),
        ),
        ChangeNotifierProvider(create: (_) => AuthController(AuthRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => BookingController(BookingRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => CurrencyController(CurrencyRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => GuideController(GuideRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => NotificationsController(NotificationRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => PackingController(PackingRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => PassportController(PassportRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => PhrasebookController(PhrasebookRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => QuizController(QuizRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => ReviewController(ReviewRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => SettingsController(SettingsRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => WeatherController(WeatherRepositoryImpl())),
        ChangeNotifierProvider(create: (_) => CompareController()),
        ChangeNotifierProvider(create: (_) => SeasonsController()),
      ],
      // Sizer provides responsive units (.w, .h, .sp) for the whole app.
      child: Sizer(
        builder: (context, orientation, deviceType) =>
            Consumer<ThemeController>(
        builder: (context, theme, _) {
          return GetMaterialApp(
            title: 'Rahhal',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: theme.mode,
            locale: const Locale('en'),
            supportedLocales: const [Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            initialRoute: AppRoutes.splash,
            getPages: AppRoutes.routes,
          );
        },
      ),
      ),
    );
  }
}
