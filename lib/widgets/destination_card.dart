import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/favorite_button.dart';
import 'package:rahhal/widgets/rating_badge.dart';
import 'package:rahhal/widgets/trip_toggle_button.dart';

/// Large image card used in carousels. Shows the photo, name, region, rating,
/// a save button and an add-to-trip button.
class DestinationCard extends StatelessWidget {
  const DestinationCard({
    super.key,
    required this.destination,
    required this.onTap,
    this.heroTag,
    this.showTripButton = true,
  });

  final Destination destination;
  final VoidCallback onTap;

  /// Pass a tag only when the card should fly into the details page. A tag
  /// must be unique inside one page.
  final String? heroTag;
  final bool showTripButton;

  @override
  Widget build(BuildContext context) {
    Widget image = DestinationImage(destination: destination);
    if (heroTag != null) image = Hero(tag: heroTag!, child: image);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          boxShadow: AppShadows.soft(context.isDark),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: Stack(
            fit: StackFit.expand,
            children: [
              image,
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xD9120F1E)],
                  ),
                ),
              ),
              PositionedDirectional(
                top: 3.7.w,
                start: 3.6.w,
                end: 3.6.w,
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.8.w, vertical: 1.5.w),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.28),
                        borderRadius: BorderRadius.circular(5.1.w),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(destination.category.icon,
                              size: 10.8.sp, color: Colors.white),
                          SizedBox(width: 1.3.w),
                          Text(
                            destination.category.label,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9.2.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    FavoriteButton(destination: destination, size: 9.7.w),
                  ],
                ),
              ),
              PositionedDirectional(
                start: 4.6.w,
                end: 4.6.w,
                bottom: 4.5.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      destination.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 1.5.w),
                    Row(
                      children: [
                        Icon(Icons.place_rounded,
                            size: 11.5.sp, color: Colors.white70),
                        SizedBox(width: 1.w),
                        Expanded(
                          child: Text(
                            destination.region,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                color: Colors.white70, fontSize: 10.sp),
                          ),
                        ),
                        RatingBadge(rating: destination.rating, onDark: true),
                        if (showTripButton) ...[
                          SizedBox(width: 2.1.w),
                          TripToggleButton(
                              destination: destination, size: 8.7.w),
                        ],
                      ],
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
