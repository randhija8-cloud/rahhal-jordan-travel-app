import 'package:rahhal/models/destination.dart';
import 'package:sizer/sizer.dart';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/scene_art.dart';

/// Logo animation. The page is a StatelessWidget: a TweenAnimationBuilder
/// drives the animation and, when it ends, moves on to the next page.
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  static const _duration = Duration(milliseconds: 2800);

  void _next(BuildContext context) {
    final signedIn = context.read<AuthController>().signedIn;
    final seen = context.read<SettingsController>().onboardingDone;
    Get.offAllNamed(signedIn
        ? AppRoutes.main
        : (seen ? AppRoutes.signIn : AppRoutes.onboarding));
  }

  @override
  Widget build(BuildContext context) {
    final bg = DestinationDataSource().findSync('wadi-rum');
    return Scaffold(
      backgroundColor: AppColors.night,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (bg != null)
            DestinationImage(destination: bg)
          else
            const SceneArt(type: SceneType.desert),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x55120F1E), Color(0x99120F1E)],
              ),
            ),
          ),
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: _duration,
              onEnd: () => _next(context),
              builder: (context, t, child) {
                final fade = const Interval(0.0, 0.39, curve: Curves.easeOut)
                    .transform(t);
                final scale =
                    const Interval(0.0, 0.64, curve: Curves.easeOutBack)
                        .transform(t);
                final tagline =
                    const Interval(0.32, 0.64, curve: Curves.easeOut)
                        .transform(t);
                return Opacity(
                  opacity: fade,
                  child: Transform.scale(
                    scale: 0.85 + 0.15 * scale,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 22.6.w,
                          height: 22.6.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withValues(alpha: 0.16),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.4),
                              width: 0.38.w,
                            ),
                          ),
                          child: Icon(
                            Icons.explore_rounded,
                            color: Colors.white,
                            size: 35.4.sp,
                          ),
                        ),
                        SizedBox(height: 5.6.w),
                        Text(
                          'Rahhal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 35.4.sp,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -1.5,
                          ),
                        ),
                        SizedBox(height: 3.7.w),
                        Opacity(
                          opacity: tagline,
                          child: Text(
                            'Discover the soul of Jordan',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5.sp,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
