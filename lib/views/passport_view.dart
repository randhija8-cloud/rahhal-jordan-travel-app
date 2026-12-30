import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/passport_controller.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/achievement_badge.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/surface_card.dart';

class PassportView extends StatelessWidget {
  const PassportView({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.watch<HomeController>().all;
    final passport = context.watch<PassportController>();
    final favorites = context.watch<FavoritesController>().count;
    final trip = context.watch<TripController>().stops.length;
    final bookings = context.watch<BookingController>().count;
    final reviews = context.watch<ReviewController>().myCount;

    final badges = passport.achievements(
      totalDestinations: all.length,
      favorites: favorites,
      tripStops: trip,
      bookings: bookings,
      reviews: reviews,
    );
    final unlocked = badges.where((b) => b.unlocked).length;

    return AppPageScaffold(
      title: 'Passport',
      children: [
        Container(
          padding: EdgeInsets.all(5.6.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7.2.w),
            gradient: const LinearGradient(
              colors: [AppColors.night, Color(0xFF3A2A4D)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'JORDAN PASSPORT',
                style: TextStyle(
                  color: AppColors.gold,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w800,
                  fontSize: 9.2.sp,
                ),
              ),
              SizedBox(height: 2.6.w),
              Text(
                '${passport.count} of ${all.length} stamps',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(height: 3.7.w),
              ProgressLine(
                value: all.isEmpty ? 0 : passport.count / all.length,
                color: AppColors.gold,
              ),
              SizedBox(height: 2.6.w),
              Text(
                '$unlocked of ${badges.length} badges unlocked',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        SectionHeader(
          title: 'Stamps',
          padding: EdgeInsetsDirectional.fromSTEB(0, 7.1.w, 0, 3.w),
        ),
        Wrap(
          spacing: 3.1.w,
          runSpacing: 3.1.w,
          children: [
            for (final d in all)
              _Stamp(
                label: d.name,
                collected: passport.isVisited(d.id),
                onTap: () => passport.toggle(d.id),
              ),
          ],
        ),
        SizedBox(height: 2.1.w),
        Text('Tap a stamp to mark a place as visited.', style: context.caption),
        SectionHeader(
          title: 'Badges',
          padding: EdgeInsetsDirectional.fromSTEB(0, 7.1.w, 0, 3.w),
        ),
        for (final b in badges) AchievementBadge(achievement: b),
        SizedBox(height: 2.1.w),
        SurfaceCard(
          onTap: () => Get.toNamed(AppRoutes.bookings, id: AppRoutes.navId),
          child: Row(
            children: [
              const Icon(Icons.confirmation_number_rounded, color: AppColors.terracotta),
              SizedBox(width: 3.1.w),
              Expanded(child: Text('My bookings', style: context.title)),
              Icon(Icons.chevron_right_rounded, color: context.textMuted),
            ],
          ),
        ),
      ],
    );
  }
}

class _Stamp extends StatelessWidget {
  const _Stamp({
    required this.label,
    required this.collected,
    required this.onTap,
  });

  final String label;
  final bool collected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = collected ? AppColors.terracotta : context.textMuted;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 24.6.w,
        height: 24.6.w,
        padding: EdgeInsets.all(2.1.w),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.08),
          border: Border.all(color: color.withValues(alpha: 0.7), width: 0.51.w),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              collected ? Icons.verified_rounded : Icons.lock_outline_rounded,
              color: color,
              size: 16.9.sp,
            ),
            SizedBox(height: 1.w),
            Text(
              label,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 8.5.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
