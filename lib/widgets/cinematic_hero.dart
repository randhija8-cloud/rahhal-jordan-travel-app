import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/primary_action_button.dart';

/// Full-width cinematic banner: a destination photo under a dark gradient with
/// an eyebrow line, a headline and one clear call to action.
class CinematicHero extends StatelessWidget {
  const CinematicHero({
    super.key,
    required this.destination,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onCta,
    this.onTap,
    this.height,
  });

  final Destination destination;
  final String eyebrow;
  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onCta;
  final VoidCallback? onTap;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final height = this.height ?? 92.4.w;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: AppShadows.soft(context.isDark),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Stack(
            fit: StackFit.expand,
            children: [
              DestinationImage(destination: destination),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.2, 0.62, 1],
                    colors: [Color(0x00120F1E), Color(0x66120F1E), Color(0xEE120F1E)],
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.6.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 3.1.w, vertical: 1.5.w),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(5.1.w),
                      ),
                      child: Text(
                        eyebrow,
                        style: TextStyle(
                          color: AppColors.night,
                          fontSize: 9.2.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    SizedBox(height: 3.w),
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24.6.sp,
                        height: 1.15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    SizedBox(height: 1.5.w),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white70, fontSize: 10.8.sp, height: 1.5),
                    ),
                    SizedBox(height: 4.5.w),
                    PrimaryActionButton(
                      label: ctaLabel,
                      icon: Icons.arrow_forward_rounded,
                      height: 13.4.w,
                      onPressed: onCta,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
