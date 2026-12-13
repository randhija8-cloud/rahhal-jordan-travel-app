import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/favorite_button.dart';
import 'package:rahhal/widgets/rating_badge.dart';
import 'package:rahhal/widgets/trip_toggle_button.dart';

/// Horizontal list row: photo, name, region, rating, suggested days, a save
/// button and an add-to-trip button.
class DestinationTile extends StatelessWidget {
  const DestinationTile({
    super.key,
    required this.destination,
    required this.onTap,
  });

  final Destination destination;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(2.6.w),
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          border: Border.all(color: context.hairline),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 26.7.w,
              height: 28.8.w,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DestinationImage(
                    destination: destination,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  PositionedDirectional(
                    top: 1.5.w,
                    start: 1.5.w,
                    child: FavoriteButton(destination: destination, size: 7.7.w),
                  ),
                ],
              ),
            ),
            SizedBox(width: 3.1.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(destination.category.icon, size: 10.sp, color: destination.category.color),
                      SizedBox(width: 1.w),
                      Flexible(
                        child: Text(
                          destination.category.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 9.2.sp,
                            fontWeight: FontWeight.w700,
                            color: destination.category.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 0.8.w),
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.title,
                  ),
                  Text(
                    destination.region,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.caption,
                  ),
                  SizedBox(height: 2.1.w),
                  Row(
                    children: [
                      RatingBadge(rating: destination.rating),
                      SizedBox(width: 2.1.w),
                      Icon(Icons.schedule_rounded, size: 10.8.sp, color: context.textMuted),
                      SizedBox(width: 0.77.w),
                      Flexible(
                        child: Text(
                          '${destination.suggestedDays} days',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.caption,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 1.w),
                  Text(
                    '${Formatters.jd(destination.pricePerDay)} ${'/ day'}',
                    style: context.caption,
                  ),
                ],
              ),
            ),
            TripToggleButton(destination: destination, size: 9.7.w, onDark: false),
          ],
        ),
      ),
    );
  }
}
