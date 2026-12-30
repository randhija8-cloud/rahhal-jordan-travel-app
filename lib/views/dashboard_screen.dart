import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/views/explore_view.dart';
import 'package:rahhal/views/home_view.dart';
import 'package:rahhal/views/profile_view.dart';
import 'package:rahhal/views/trip_view.dart';

/// Main screen after login. It holds the bottom navigation bar, and above it a
/// nested Navigator: the four tabs are its first page, and every other page
/// (details, toolkit, budget...) opens inside it. That is why the bar stays on
/// screen in the whole app.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    if (settings.name == Navigator.defaultRouteName) {
      return MaterialPageRoute<void>(settings: settings, builder: (_) => const _Tabs());
    }
    return AppRoutes.onGenerate(settings);
  }

  /// Android back button: close a page, then go to Home, then leave the app.
  void _onBack(BuildContext context) {
    final navigator = Get.nestedKey(AppRoutes.navId)?.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return;
    }
    final tabs = context.read<NavController>();
    if (tabs.index != NavController.home) {
      tabs.setIndex(NavController.home);
      return;
    }
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final tabs = context.watch<NavController>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _onBack(context);
      },
      child: Scaffold(
        body: Navigator(
          key: Get.nestedKey(AppRoutes.navId),
          onGenerateRoute: _onGenerateRoute,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: tabs.index,
          type: BottomNavigationBarType.fixed,
          backgroundColor: context.cardSurface,
          selectedItemColor: AppColors.terracotta,
          unselectedItemColor: context.textMuted,
          onTap: (index) => AppNav.openTab(context, index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: 'Explore'),
            BottomNavigationBarItem(icon: Icon(Icons.luggage_rounded), label: 'My Trip'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

/// The four tabs. Switching tab only changes the index, so every tab keeps its
/// scroll position and state.
class _Tabs extends StatelessWidget {
  const _Tabs();

  @override
  Widget build(BuildContext context) {
    return IndexedStack(
      index: context.watch<NavController>().index,
      children: const [
        HomeView(),
        ExploreView(),
        TripView(),
        ProfileView(),
      ],
    );
  }
}
