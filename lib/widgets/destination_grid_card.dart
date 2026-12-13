import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/favorite_button.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/rating_badge.dart';

/// Square-ish card for the saved grid.
class DestinationGridCard extends StatelessWidget {
  const DestinationGridCard({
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
        decoration: BoxDecoration(
          color: context.cardSurface,
          borderRadius: BorderRadius.circular(6.7.w),
          border: Border.all(color: context.hairline),
        ),
        padding: EdgeInsets.all(2.1.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DestinationImage(
                    destination: destination,
                    borderRadius: BorderRadius.circular(5.1.w),
                  ),
                  PositionedDirectional(
                    top: 2.1.w,
                    end: 2.1.w,
                    child: FavoriteButton(destination: destination, size: 8.7.w),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(1.5.w, 2.6.w, 1.5.w, 1.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destination.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.title,
                  ),
                  SizedBox(height: 0.5.w),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          destination.region,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.caption,
                        ),
                      ),
                      RatingBadge(rating: destination.rating),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
