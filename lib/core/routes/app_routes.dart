import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/views/booking_done_view.dart';
import 'package:rahhal/views/booking_view.dart';
import 'package:rahhal/views/bookings_view.dart';
import 'package:rahhal/views/budget_view.dart';
import 'package:rahhal/views/compare_view.dart';
import 'package:rahhal/views/currency_view.dart';
import 'package:rahhal/views/details_view.dart';
import 'package:rahhal/views/edit_profile_view.dart';
import 'package:rahhal/views/experiences_view.dart';
import 'package:rahhal/views/guide_view.dart';
import 'package:rahhal/views/help_view.dart';
import 'package:rahhal/views/dashboard_screen.dart';
import 'package:rahhal/views/notifications_view.dart';
import 'package:rahhal/views/onboarding_view.dart';
import 'package:rahhal/views/packing_view.dart';
import 'package:rahhal/views/passport_view.dart';
import 'package:rahhal/views/phrasebook_view.dart';
import 'package:rahhal/views/quiz_result_view.dart';
import 'package:rahhal/views/quiz_view.dart';
import 'package:rahhal/views/reviews_view.dart';
import 'package:rahhal/views/saved_view.dart';
import 'package:rahhal/views/schedule_view.dart';
import 'package:rahhal/views/seasons_view.dart';
import 'package:rahhal/views/settings_view.dart';
import 'package:rahhal/views/sign_in_view.dart';
import 'package:rahhal/views/sign_up_view.dart';
import 'package:rahhal/views/splash_view.dart';
import 'package:rahhal/views/toolkit_view.dart';
import 'package:rahhal/views/weather_view.dart';
import 'package:rahhal/views/write_review_view.dart';

/// Every route name and every page lives here, in one place.
///
/// Splash, onboarding, sign in/up and the dashboard are normal GetX routes.
/// Every other page opens inside the dashboard's own Navigator (see
/// [onGenerate] and AppNav), so the bottom navigation bar stays on screen.
class AppRoutes {
  AppRoutes._();

  // Core: Splash -> Onboarding (new users) -> Sign in / Sign up -> Main (4 tabs)
  /// Id of the dashboard's nested Navigator (GetX nested key). Every page that
  /// opens inside the dashboard is called with `id: AppRoutes.navId`.
  static const int navId = 1;

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String main = '/main';
  static const String details = '/details';
  static const String saved = '/saved';

  // Travel toolkit
  static const String toolkit = '/toolkit';
  static const String weather = '/weather';
  static const String currency = '/currency';
  static const String phrasebook = '/phrasebook';
  static const String guide = '/guide';
  static const String packing = '/packing';
  static const String seasons = '/seasons';
  static const String compare = '/compare';
  static const String quiz = '/quiz';
  static const String quizResult = '/quiz/result';

  // Community and booking
  static const String reviews = '/reviews';
  static const String writeReview = '/reviews/write';
  static const String experiences = '/experiences';
  static const String booking = '/booking';
  static const String bookingDone = '/booking/done';
  static const String bookings = '/bookings';

  // Trip planning
  static const String schedule = '/schedule';
  static const String budget = '/budget';

  // Account
  static const String passport = '/passport';
  static const String notifications = '/notifications';
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String editProfile = '/profile/edit';
  static const String settings = '/settings';
  static const String help = '/help';

  static const Duration _fast = Duration(milliseconds: 350);

  /// Pages outside the dashboard (they cover the whole screen).
  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => const SplashView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingView(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 700),
    ),
    GetPage(
      name: main,
      page: () => const DashboardScreen(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 700),
    ),
    GetPage(name: signIn, page: () => const SignInView(), transition: Transition.fadeIn, transitionDuration: _fast),
    GetPage(name: signUp, page: () => const SignUpView(), transition: Transition.fadeIn, transitionDuration: _fast),
  ];

  /// Pages that open inside the dashboard, below the bottom navigation bar.
  /// The arguments come from `settings.arguments`.
  static Route<dynamic>? onGenerate(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case details:
        return _route(settings, () => DetailsView(destination: args as Destination), transition: Transition.fadeIn, duration: const Duration(milliseconds: 450));
      case saved:
        return _route(settings, () => const SavedView());

      // Travel toolkit
      case toolkit:
        return _route(settings, () => const ToolkitView());
      case weather:
        return _route(settings, () => const WeatherView());
      case currency:
        return _route(settings, () => const CurrencyView());
      case phrasebook:
        return _route(settings, () => const PhrasebookView());
      case guide:
        return _route(settings, () => const GuideView());
      case packing:
        return _route(settings, () => const PackingView());
      case seasons:
        return _route(settings, () => const SeasonsView());
      case compare:
        return _route(settings, () => const CompareView());
      case quiz:
        return _route(settings, () => const QuizView(), transition: Transition.downToUp);
      case quizResult:
        return _route(settings, () => const QuizResultView(), transition: Transition.fadeIn, duration: const Duration(milliseconds: 500));

      // Community and booking
      case reviews:
        return _route(settings, () => ReviewsView(destination: args as Destination));
      case writeReview:
        return _route(settings, () => WriteReviewView(destination: args as Destination), transition: Transition.downToUp);
      case experiences:
        return _route(settings, () => ExperiencesView(initial: args as Destination?));
      case booking:
        return _route(settings, () => BookingView(args: args as BookingArgs));
      case bookingDone:
        return _route(settings, () => BookingDoneView(booking: args as Booking), transition: Transition.fadeIn, duration: const Duration(milliseconds: 500));
      case bookings:
        return _route(settings, () => const BookingsView());

      // Trip planning
      case schedule:
        return _route(settings, () => const ScheduleView());
      case budget:
        return _route(settings, () => const BudgetView());

      // Account
      case passport:
        return _route(settings, () => const PassportView());
      case notifications:
        return _route(settings, () => const NotificationsView());
      case editProfile:
        return _route(settings, () => const EditProfileView());
      case AppRoutes.settings:
        return _route(settings, () => const SettingsView());
      case help:
        return _route(settings, () => const HelpView());
    }
    return null;
  }

  static GetPageRoute<dynamic> _route(
    RouteSettings settings,
    Widget Function() page, {
    Transition transition = Transition.rightToLeftWithFade,
    Duration duration = _fast,
  }) {
    return GetPageRoute<dynamic>(
      settings: settings,
      page: page,
      transition: transition,
      transitionDuration: duration,
    );
  }
}
