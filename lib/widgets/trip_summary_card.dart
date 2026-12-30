import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/destination_image.dart';

/// Shows the trip name, or a default title when it is empty.
extension TripNameX on BuildContext {
  String tripTitle(TripController trip) =>
      trip.name.isEmpty ? 'My Jordan Trip' : trip.name;
}

/// Summary of the user's trip: photo, name and the three key numbers.
/// With [onTap] it doubles as a "Continue your trip" entry point.
class TripSummaryCard extends StatelessWidget {
  const TripSummaryCard({super.key, this.onTap, this.caption});

  final VoidCallback? onTap;

  /// Small line above the title, e.g. "Continue your trip".
  final String? caption;

  Widget _stat(BuildContext context, IconData icon, String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, size: 15.4.sp, color: AppColors.gold),
          SizedBox(height: 1.5.w),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 12.3.sp,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.white70, fontSize: 9.2.sp),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = context.watch<TripController>();
    final first = trip.stops.isEmpty ? null : trip.stops.first.destination;
    final start = trip.startDate;
    final end = trip.endDate;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          color: AppColors.night,
          boxShadow: AppShadows.soft(context.isDark),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Stack(
            children: [
              if (first != null)
                Positioned.fill(child: DestinationImage(destination: first)),
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0x66120F1E), Color(0xE6120F1E)],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(5.1.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (caption != null)
                      Text(
                        caption!,
                        style: TextStyle(
                          color: AppColors.gold,
                          fontWeight: FontWeight.w800,
                          fontSize: 9.2.sp,
                        ),
                      ),
                    if (caption != null) SizedBox(height: 1.w),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            context.tripTitle(trip),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18.5.sp,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (onTap != null)
                          const Icon(Icons.arrow_forward_rounded, color: Colors.white),
                      ],
                    ),
                    SizedBox(height: 1.w),
                    Text(
                      start == null
                          ? 'Dates not set yet'
                          : (end == null
                              ? Formatters.full(start)
                              : Formatters.range(start, end)),
                      style: TextStyle(color: Colors.white70, fontSize: 10.sp),
                    ),
                    SizedBox(height: 4.5.w),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 3.7.w),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Row(
                        children: [
                          _stat(context, Icons.place_rounded, '${trip.stops.length}', 'Stops'),
                          _stat(context, Icons.calendar_today_rounded, '${trip.totalDays}', 'Days'),
                          _stat(context, Icons.payments_rounded, Formatters.jd(trip.estimatedTotal), 'Budget'),
                        ],
                      ),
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
