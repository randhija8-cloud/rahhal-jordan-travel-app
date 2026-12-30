import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/models/trip_stop.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/surface_card.dart';

/// Day-by-day plan built from the central trip (stops, days and start date).
class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  Future<void> _pick(BuildContext context) async {
    final trip = context.read<TripController>();
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: trip.startDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2, now.month, now.day),
    );
    if (picked != null) trip.setStartDate(picked);
  }

  @override
  Widget build(BuildContext context) {
    final trip = context.watch<TripController>();
    final bookings = context
        .watch<BookingController>()
        .bookings
        .where((b) => b.status == BookingStatus.confirmed)
        .toList();
    final entries = trip.schedule;
    final end = trip.endDate;

    return AppPageScaffold(
      title: 'Schedule',
      children: [
        if (trip.stops.isEmpty)
          EmptyState(
            icon: Icons.event_busy_rounded,
            title: 'No stops yet',
            message: 'Add places to your trip and they will appear here on a calendar.',
            actionLabel: 'Explore places',
            onAction: () => AppNav.openTab(context, NavController.explore),
          )
        else ...[
          SurfaceCard(
            onTap: () => _pick(context),
            child: Row(
              children: [
                const Icon(Icons.flight_takeoff_rounded, color: AppColors.terracotta),
                SizedBox(width: 3.6.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Trip start', style: context.caption),
                      Text(
                        trip.startDate == null
                            ? 'Choose a date'
                            : Formatters.full(trip.startDate!),
                        style: context.title,
                      ),
                    ],
                  ),
                ),
                if (end != null)
                  Text(
                    'Ends ${Formatters.dayMonth(end)}',
                    style: context.caption,
                  ),
                SizedBox(width: 1.5.w),
                Icon(Icons.edit_calendar_rounded, color: context.textMuted),
              ],
            ),
          ),
          SizedBox(height: 5.6.w),
          if (entries.isEmpty)
            EmptyState(
              icon: Icons.event_rounded,
              title: 'No dates yet',
              message: 'Pick a start date to see your day-by-day plan.',
              actionLabel: 'Choose a date',
              onAction: () => _pick(context),
            )
          else
            for (var i = 0; i < entries.length; i++)
              _TimelineRow(
                index: i + 1,
                last: i == entries.length - 1,
                entry: entries[i],
                bookings: bookings
                    .where((b) => b.destination.id == entries[i].stop.destination.id)
                    .toList(),
                onTap: () => Get.toNamed(
                  AppRoutes.details,
                  arguments: entries[i].stop.destination,
                  id: AppRoutes.navId,
                ),
              ),
        ],
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.index,
    required this.last,
    required this.entry,
    required this.bookings,
    required this.onTap,
  });

  final int index;
  final bool last;
  final ScheduleEntry entry;
  final List<Booking> bookings;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = entry.stop.destination;
    final days = entry.stop.days;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 10.3.w,
            child: Column(
              children: [
                Container(
                  width: 8.2.w,
                  height: 8.2.w,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.terracotta,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$index',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
                  ),
                ),
                if (!last) Expanded(child: Container(width: 0.51.w, color: context.hairline)),
              ],
            ),
          ),
          Expanded(
            child: SurfaceCard(
              onTap: onTap,
              margin: EdgeInsetsDirectional.only(bottom: 3.7.w),
              padding: EdgeInsets.all(3.6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 14.4.w,
                        height: 14.4.w,
                        child: DestinationImage(
                          destination: d,
                          borderRadius: BorderRadius.circular(AppRadius.sm + 0.5.w),
                        ),
                      ),
                      SizedBox(width: 3.1.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d.name, style: context.title),
                            SizedBox(height: 1.w),
                            Text(
                              '${Formatters.range(entry.start, entry.end)} · $days ${days == 1 ? 'day' : 'days'}',
                              style: context.body,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  for (final b in bookings) ...[
                    SizedBox(height: 2.6.w),
                    Row(
                      children: [
                        Icon(b.experience.icon, size: 12.3.sp, color: AppColors.teal),
                        SizedBox(width: 2.1.w),
                        Expanded(
                          child: Text(
                            '${b.experience.title} · ${Formatters.dayMonth(b.date)}',
                            style: context.caption,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
