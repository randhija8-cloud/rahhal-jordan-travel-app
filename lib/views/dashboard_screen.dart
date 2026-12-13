import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/views/explore_view.dart';
import 'package:rahhal/views/home_view.dart';
import 'package:rahhal/views/profile_view.dart';
import 'package:rahhal/views/trip_view.dart';

/// Main screen after login. It holds the four tabs and the bottom navigation
/// bar; the tab pages themselves have no navigation bar of their own.
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    HomeView(),
    ExploreView(),
    TripView(),
    ProfileView(),
  ];

  late final NavController _nav;

  @override
  void initState() {
    super.initState();
    // Other pages can ask for a tab through AppNav.openTab (for example
    // "Explore" from an empty Budget page); follow those requests.
    _nav = context.read<NavController>();
    currentIndex = _nav.index;
    _nav.addListener(_onNavRequest);
  }

  void _onNavRequest() {
    if (_nav.index != currentIndex) {
      setState(() => currentIndex = _nav.index);
    }
  }

  @override
  void dispose() {
    _nav.removeListener(_onNavRequest);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: context.cardSurface,
        selectedItemColor: AppColors.terracotta,
        unselectedItemColor: context.textMuted,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
          _nav.setIndex(index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.explore_rounded), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.luggage_rounded), label: 'My Trip'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
