import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/confirmation_sheet.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/quick_action.dart';
import 'package:rahhal/widgets/scene_art.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/trip_edit_sheet.dart';
import 'package:rahhal/widgets/trip_stop_card.dart';
import 'package:rahhal/widgets/trip_summary_card.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/trip_plan.dart';

/// My Trip: the hub for everything about the user's trip. Schedule, Budget,
/// Packing and Bookings all read the same trip data.
class TripView extends StatelessWidget {
  const TripView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Consumer<TripController>(
        builder: (context, trip, _) =>
            trip.stops.isEmpty ? _empty(context) : _filled(context, trip),
      ),
    );
  }

  Widget _empty(BuildContext context) {
    Widget step(IconData icon, String text) => Padding(
          padding: EdgeInsets.only(bottom: 3.7.w),
          child: Row(
            children: [
              Container(
                width: 10.8.w,
                height: 10.8.w,
                decoration: BoxDecoration(
                  color: AppColors.terracotta.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(3.6.w),
                ),
                child: Icon(icon, color: AppColors.terracotta, size: 16.9.sp),
              ),
              SizedBox(width: 3.6.w),
              Expanded(child: Text(text, style: context.title)),
            ],
          ),
        );

    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(6.2.w, 4.1.w, 6.2.w, 6.5.w),
      children: [
        Text('My Trip', style: context.h1),
        SizedBox(height: 1.w),
        Text('Plan the route, set the days', style: context.body),
        SizedBox(height: 5.6.w),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: SizedBox(
            height: 48.7.w,
            child: const SceneArt(type: SceneType.desert),
          ),
        ),
        SizedBox(height: 6.1.w),
        Text('Start your first trip', style: context.h2),
        SizedBox(height: 1.5.w),
        Text(
          'Add destinations from their page and arrange them here.',
          style: context.body,
        ),
        SizedBox(height: 5.2.w),
        step(Icons.explore_rounded, 'Pick places you like in Explore'),
        step(Icons.drag_indicator_rounded, 'Drag them into the order you want'),
        step(Icons.payments_rounded,
            'See your schedule, budget and packing list'),
        SizedBox(height: 2.6.w),
        PrimaryActionButton(
          label: 'Start Planning',
          icon: Icons.arrow_forward_rounded,
          onPressed: () =>
              context.read<NavController>().setIndex(NavController.explore),
        ),
        SizedBox(height: 2.6.w),
        Center(
          child: TextButton.icon(
            onPressed: () => TripEditSheet.show(context),
            icon: Icon(Icons.tune_rounded, size: 13.8.sp),
            label: const Text('Set trip style first (optional)'),
          ),
        ),
      ],
    );
  }

  Widget _filled(BuildContext context, TripController trip) {
    final stops = trip.stops;
    final ids = stops.map((s) => s.destination.id).toSet();
    final bookings = context
        .watch<BookingController>()
        .bookings
        .where((b) =>
            b.status == BookingStatus.confirmed &&
            ids.contains(b.destination.id))
        .length;

    return ReorderableListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(6.2.w, 0, 6.2.w, 6.5.w),
      buildDefaultDragHandles: false,
      header: Padding(
        padding: EdgeInsets.only(bottom: 4.5.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 4.1.w, bottom: 4.1.w),
              child: Row(
                children: [
                  Expanded(child: Text('My Trip', style: context.h1)),
                  IconButton(
                    tooltip: 'Edit trip',
                    onPressed: () => TripEditSheet.show(context),
                    icon: const Icon(Icons.edit_rounded,
                        color: AppColors.terracotta),
                  ),
                  IconButton(
                    tooltip: 'Clear',
                    onPressed: () async {
                      final ok = await ConfirmationSheet.show(
                        context,
                        title: 'Clear this trip?',
                        message:
                            'All stops will be removed. Your saved places and bookings stay.',
                        confirmLabel: 'Clear trip',
                        icon: Icons.delete_outline_rounded,
                        destructive: true,
                      );
                      if (ok && context.mounted) trip.clear();
                    },
                    icon: const Icon(Icons.delete_outline_rounded,
                        color: AppColors.heart),
                  ),
                ],
              ),
            ),
            TripSummaryCard(onTap: () => TripEditSheet.show(context)),
            SizedBox(height: 2.6.w),
            Wrap(
              spacing: 2.1.w,
              children: [
                Chip(
                  avatar: Icon(trip.style.icon,
                      size: 12.3.sp, color: AppColors.terracotta),
                  label: Text(trip.style.label),
                ),
                Chip(
                  avatar: Icon(Icons.group_rounded,
                      size: 12.3.sp, color: AppColors.teal),
                  label: Text('${trip.travelers} travelers'),
                ),
              ],
            ),
            SectionHeader(
              title: 'Trip tools',
              padding: EdgeInsets.fromLTRB(0, 3.7.w, 0, 3.w),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                QuickAction(
                  width: 19.5.w,
                  icon: Icons.event_note_rounded,
                  label: 'Schedule',
                  color: const Color(0xFF7C6BD6),
                  onTap: () =>
                      Get.toNamed(AppRoutes.schedule, id: AppRoutes.navId),
                ),
                QuickAction(
                  width: 19.5.w,
                  icon: Icons.payments_rounded,
                  label: 'Budget',
                  color: AppColors.teal,
                  onTap: () =>
                      Get.toNamed(AppRoutes.budget, id: AppRoutes.navId),
                ),
                QuickAction(
                  width: 19.5.w,
                  icon: Icons.backpack_rounded,
                  label: 'Packing',
                  color: AppColors.gold,
                  onTap: () =>
                      Get.toNamed(AppRoutes.packing, id: AppRoutes.navId),
                ),
                Badge(
                  isLabelVisible: bookings > 0,
                  label: Text('$bookings'),
                  backgroundColor: AppColors.terracotta,
                  child: QuickAction(
                    width: 19.5.w,
                    icon: Icons.confirmation_number_rounded,
                    label: 'Bookings',
                    color: const Color(0xFFD98324),
                    onTap: () =>
                        Get.toNamed(AppRoutes.bookings, id: AppRoutes.navId),
                  ),
                ),
              ],
            ),
            SectionHeader(
              title: 'Itinerary',
              actionLabel: 'Add a stop',
              onAction: () =>
                  context.read<NavController>().setIndex(NavController.explore),
              padding: EdgeInsets.fromLTRB(0, 5.6.w, 0, 1.w),
            ),
            Text('Hold and drag to reorder', style: context.caption),
          ],
        ),
      ),
      itemCount: stops.length,
      onReorder: trip.reorder,
      itemBuilder: (context, i) {
        final stop = stops[i];
        return Dismissible(
          key: ValueKey(stop.destination.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            trip.remove(stop.destination.id);
            AppSnack.show(
              context,
              '${stop.destination.name} removed',
              icon: Icons.delete_outline_rounded,
            );
          },
          background: Container(
            margin: EdgeInsets.only(bottom: 3.w),
            alignment: AlignmentDirectional.centerEnd,
            padding: EdgeInsetsDirectional.only(end: 6.7.w),
            decoration: BoxDecoration(
              color: AppColors.heart,
              borderRadius: BorderRadius.circular(6.2.w),
            ),
            child: const Icon(Icons.delete_rounded, color: Colors.white),
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: 3.w),
            child: TripStopCard(
              stop: stop,
              index: i,
              onDaysChanged: (delta) =>
                  trip.changeDays(stop.destination.id, delta),
              onTap: () => Get.toNamed(AppRoutes.details,
                  arguments: stop.destination, id: AppRoutes.navId),
            ),
          ),
        );
      },
    );
  }
}
