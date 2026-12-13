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
class AppRoutes {
  AppRoutes._();

  // Core: Splash -> Onboarding (new users) -> Sign in / Sign up -> Main (4 tabs)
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

  static List<GetPage> routes = [
    // Core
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
    GetPage(
      name: details,
      page: () => DetailsView(destination: Get.arguments as Destination),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 450),
    ),
    GetPage(name: saved, page: () => const SavedView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),

    // Travel toolkit
    GetPage(name: toolkit, page: () => const ToolkitView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: weather, page: () => WeatherView(initial: Get.arguments as Destination?), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: currency, page: () => const CurrencyView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: phrasebook, page: () => const PhrasebookView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: guide, page: () => const GuideView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: packing, page: () => const PackingView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: seasons, page: () => const SeasonsView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: compare, page: () => const CompareView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: quiz, page: () => const QuizView(), transition: Transition.downToUp, transitionDuration: _fast),
    GetPage(name: quizResult, page: () => const QuizResultView(), transition: Transition.fadeIn, transitionDuration: const Duration(milliseconds: 500)),

    // Community and booking
    GetPage(name: reviews, page: () => ReviewsView(destination: Get.arguments as Destination), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: writeReview, page: () => WriteReviewView(destination: Get.arguments as Destination), transition: Transition.downToUp, transitionDuration: _fast),
    GetPage(name: experiences, page: () => ExperiencesView(initial: Get.arguments as Destination?), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: booking, page: () => BookingView(args: Get.arguments as BookingArgs), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: bookingDone, page: () => BookingDoneView(booking: Get.arguments as Booking), transition: Transition.fadeIn, transitionDuration: const Duration(milliseconds: 500)),
    GetPage(name: bookings, page: () => const BookingsView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),

    // Trip planning
    GetPage(name: schedule, page: () => const ScheduleView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: budget, page: () => const BudgetView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),

    // Account
    GetPage(name: passport, page: () => const PassportView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: notifications, page: () => const NotificationsView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: signIn, page: () => const SignInView(), transition: Transition.fadeIn, transitionDuration: _fast),
    GetPage(name: signUp, page: () => const SignUpView(), transition: Transition.fadeIn, transitionDuration: _fast),
    GetPage(name: editProfile, page: () => const EditProfileView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: settings, page: () => const SettingsView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
    GetPage(name: help, page: () => const HelpView(), transition: Transition.rightToLeftWithFade, transitionDuration: _fast),
  ];
}
