import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/surface_card.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';

class BookingDoneView extends StatelessWidget {
  const BookingDoneView({super.key, required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(6.2.w),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 28.7.w,
                height: 28.7.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.teal.withValues(alpha: 0.14),
                ),
                child: Icon(Icons.check_rounded, size: 49.2.sp, color: AppColors.teal),
              ),
              SizedBox(height: 6.1.w),
              Text('You are all set!', style: context.h1),
              SizedBox(height: 2.1.w),
              Text(
                'Your booking is confirmed (demo).',
                style: context.body,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 6.1.w),
              SurfaceCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booking.experience.title, style: context.title),
                    SizedBox(height: 1.5.w),
                    Text(
                      '${booking.destination.name} · ${Formatters.full(booking.date)}',
                      style: context.body,
                    ),
                    SizedBox(height: 1.5.w),
                    Text(
                      '${booking.guests} ${booking.guests == 1 ? 'guest' : 'guests'} · ${Formatters.jd(booking.total)}',
                      style: context.body,
                    ),
                    SizedBox(height: 3.w),
                    Text('Booking code', style: context.caption),
                    Text(
                      booking.code,
                      style: TextStyle(
                        fontSize: 16.9.sp,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                        color: AppColors.terracotta,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              PrimaryActionButton(
                label: 'View my bookings',
                icon: Icons.confirmation_number_rounded,
                onPressed: () => Get.offNamed(AppRoutes.bookings, id: AppRoutes.navId),
              ),
              SizedBox(height: 2.6.w),
              TextButton(
                onPressed: () => AppNav.openTab(context, NavController.home),
                child: const Text('Back to home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
