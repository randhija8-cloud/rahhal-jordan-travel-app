import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/onboarding_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/dot_indicator.dart';
import 'package:rahhal/widgets/glass_container.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/scene_art.dart';

class _OnboardingPage {
  const _OnboardingPage(this.imageId, this.title, this.body);
  final String imageId;
  final String title;
  final String body;
}

const _pages = [
  _OnboardingPage(
    'petra',
    'Wonders carved\nin stone',
    'Explore Petra, Jerash and castles that have watched over Jordan for thousands of years.',
  ),
  _OnboardingPage(
    'wadi-rum',
    'Sleep under a\nmillion stars',
    'Cross Wadi Rum by jeep, share tea with Bedouin hosts and wake up inside a painting.',
  ),
  _OnboardingPage(
    'aqaba',
    'Plan it\nyour way',
    'Save favourites, drag stops into order and see your trip budget at a glance.',
  ),
];

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Marks onboarding as seen, then goes to Login (Skip does the same).
  void _finish() {
    context.read<SettingsController>().completeOnboarding();
    Get.offAllNamed(AppRoutes.signIn);
  }

  void _next(OnboardingController onboarding) {
    if (onboarding.isLast) {
      _finish();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    }
  }

  Widget _photo(String id) {
    final d = DestinationDataSource().findSync(id);
    final radius = BorderRadius.vertical(bottom: Radius.circular(12.3.w));
    if (d == null) {
      return SceneArt(
          type: SceneType.petra, animate: true, borderRadius: radius);
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        DestinationImage(destination: d, borderRadius: radius),
        ClipRRect(
          borderRadius: radius,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x66120F1E),
                  Color(0x00120F1E),
                  Color(0x55120F1E)
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<OnboardingController>(
        builder: (context, onboarding, _) {
          return Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: onboarding.onPageChanged,
                      itemCount: _pages.length,
                      itemBuilder: (context, i) {
                        final page = _pages[i];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 11,
                              child: SizedBox(
                                width: double.infinity,
                                child: _photo(page.imageId),
                              ),
                            ),
                            Expanded(
                              flex: 7,
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    7.2.w, 7.1.w, 7.2.w, 0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(page.title, style: context.h1),
                                    SizedBox(height: 3.w),
                                    Text(page.body, style: context.body),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          7.2.w, 2.1.w, 7.2.w, 5.2.w),
                      child: Row(
                        children: [
                          DotIndicator(
                            count: OnboardingController.pageCount,
                            index: onboarding.page,
                          ),
                          const Spacer(),
                          SizedBox(
                            width: 43.1.w,
                            child: PrimaryActionButton(
                              label: onboarding.isLast ? 'Get started' : 'Next',
                              icon: onboarding.isLast
                                  ? Icons.flight_takeoff_rounded
                                  : Icons.arrow_forward_rounded,
                              onPressed: () => _next(onboarding),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              PositionedDirectional(
                top: MediaQuery.of(context).padding.top + 3.w,
                end: 5.1.w,
                child: GestureDetector(
                  onTap: _finish,
                  child: GlassContainer(
                    padding: EdgeInsets.symmetric(
                        horizontal: 4.1.w, vertical: 2.4.w),
                    radius: 5.1.w,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
