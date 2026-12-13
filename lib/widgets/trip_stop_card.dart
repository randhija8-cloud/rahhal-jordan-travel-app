import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/trip_stop.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/destination_image.dart';

/// One draggable stop in the itinerary with a days stepper.
class TripStopCard extends StatelessWidget {
  const TripStopCard({
    super.key,
    required this.stop,
    required this.index,
    required this.onDaysChanged,
    required this.onTap,
  });

  final TripStop stop;
  final int index;
  final ValueChanged<int> onDaysChanged;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final d = stop.destination;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsetsDirectional.fromSTEB(1.5.w, 2.6.w, 3.6.w, 2.6.w),
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(6.2.w),
          border: Border.all(color: context.hairline),
        ),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 1.5.w, vertical: 4.1.w),
                child: Icon(
                  Icons.drag_indicator_rounded,
                  color: context.textMuted,
                ),
              ),
            ),
            Stack(
              clipBehavior: Clip.none,
              children: [
                SizedBox(
                  width: 17.4.w,
                  height: 17.4.w,
                  child: DestinationImage(
                    destination: d,
                    borderRadius: BorderRadius.circular(4.6.w),
                  ),
                ),
                PositionedDirectional(
                  top: -1.5.w,
                  start: -1.5.w,
                  child: Container(
                    width: 6.2.w,
                    height: 6.2.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.terracotta,
                      shape: BoxShape.circle,
                      border: Border.all(color: context.cardSurface, width: 0.51.w),
                    ),
                    child: Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 8.5.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(width: 3.6.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.name, style: context.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  SizedBox(height: 0.5.w),
                  Text('About ${Formatters.jd(stop.cost)}', style: context.caption),
                ],
              ),
            ),
            _DaysStepper(days: stop.days, onChanged: onDaysChanged),
          ],
        ),
      ),
    );
  }
}

class _DaysStepper extends StatelessWidget {
  const _DaysStepper({required this.days, required this.onChanged});

  final int days;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget button(IconData icon, int delta) => GestureDetector(
          onTap: () => onChanged(delta),
          child: Container(
            width: 7.2.w,
            height: 7.2.w,
            decoration: BoxDecoration(
              color: AppColors.terracotta.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 12.3.sp, color: AppColors.terracotta),
          ),
        );

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            button(Icons.remove_rounded, -1),
            SizedBox(
              width: 7.7.w,
              child: Text(
                '$days',
                textAlign: TextAlign.center,
                style: context.title,
              ),
            ),
            button(Icons.add_rounded, 1),
          ],
        ),
        SizedBox(height: 1.w),
        Text(days == 1 ? 'day' : 'days', style: context.caption),
      ],
    );
  }
}
