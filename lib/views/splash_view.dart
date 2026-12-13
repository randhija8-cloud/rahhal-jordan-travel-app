import 'package:sizer/sizer.dart';
import 'dart:async';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/scene_art.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..forward();

  late final Animation<double> _fade = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
  );
  late final Animation<double> _scale = Tween<double>(begin: 0.85, end: 1)
      .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));
  late final Animation<double> _tagline = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
  );

  Timer? _timer;
  final Destination? _bg = DestinationDataSource().findSync('wadi-rum');

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      final signedIn = context.read<AuthController>().signedIn;
      final seen = context.read<SettingsController>().onboardingDone;
      Get.offAllNamed(signedIn
          ? AppRoutes.main
          : (seen ? AppRoutes.signIn : AppRoutes.onboarding));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.night,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_bg != null)
            DestinationImage(destination: _bg)
          else
            const SceneArt(type: SceneType.desert, animate: true),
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
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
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
                    FadeTransition(
                      opacity: _tagline,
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
            ),
          ),
        ],
      ),
    );
  }
}
