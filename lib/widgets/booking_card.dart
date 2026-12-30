import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/surface_card.dart';

/// A booking with the destination photo, status badge and optional cancel link.
class BookingCard extends StatelessWidget {
  const BookingCard({super.key, required this.booking, this.onCancel});

  final Booking booking;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final cancelled = booking.status == BookingStatus.cancelled;
    final color = cancelled ? AppColors.heart : AppColors.teal;
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 3.7.w),
      padding: EdgeInsets.all(3.6.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 16.4.w,
                height: 16.4.w,
                child: DestinationImage(
                  destination: booking.destination,
                  borderRadius: BorderRadius.circular(AppRadius.sm + 4),
                ),
              ),
              SizedBox(width: 3.1.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booking.experience.title, style: context.title),
                    SizedBox(height: 1.w),
                    Text(
                      '${booking.destination.name} · ${Formatters.full(booking.date)}',
                      style: context.body,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.6.w, vertical: 1.3.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(2.6.w),
                ),
                child: Text(
                  cancelled ? 'Cancelled' : 'Confirmed',
                  style: TextStyle(
                    color: color,
                    fontSize: 9.2.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.6.w),
          Text(
            '${booking.guests} ${booking.guests == 1 ? 'guest' : 'guests'} · ${Formatters.jd(booking.total)} · ${booking.code}',
            style: context.caption,
          ),
          if (!cancelled && onCancel != null) ...[
            SizedBox(height: 2.6.w),
            GestureDetector(
              onTap: onCancel,
              child: Text(
                'Cancel booking',
                style: TextStyle(
                  color: AppColors.heart,
                  fontWeight: FontWeight.w700,
                  fontSize: 10.sp,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
