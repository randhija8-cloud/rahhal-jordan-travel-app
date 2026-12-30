import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/rating_stars.dart';
import 'package:rahhal/widgets/review_card.dart';
import 'package:rahhal/widgets/surface_card.dart';

class ReviewsView extends StatelessWidget {
  const ReviewsView({super.key, required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final c = context.watch<ReviewController>();
    final reviews = c.forDestination(destination.id);
    final dist = c.distribution(destination.id);
    final maxCount = dist.fold<int>(1, (m, v) => v > m ? v : m);

    return AppPageScaffold(
      title: 'Reviews',
      bottom: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 2.1.w, 6.2.w, 4.1.w),
        child: PrimaryActionButton(
          label: 'Write a review',
          icon: Icons.edit_rounded,
          onPressed: () => Get.toNamed(AppRoutes.writeReview, arguments: destination, id: AppRoutes.navId),
        ),
      ),
      children: [
        Text(destination.name, style: context.h1),
        SizedBox(height: 4.1.w),
        SurfaceCard(
          child: Row(
            children: [
              Column(
                children: [
                  Text(
                    reviews.isEmpty ? '-' : c.average(destination.id).toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 32.3.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.terracotta,
                    ),
                  ),
                  RatingStars(value: c.average(destination.id), size: 4.1.w),
                  SizedBox(height: 1.w),
                  Text('${reviews.length} reviews', style: context.caption),
                ],
              ),
              SizedBox(width: 6.2.w),
              Expanded(
                child: Column(
                  children: [
                    for (var star = 5; star >= 1; star--)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 0.8.w),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 3.6.w,
                              child: Text('$star', style: context.caption),
                            ),
                            SizedBox(width: 2.1.w),
                            Expanded(
                              child: ProgressLine(
                                value: dist[star - 1] / maxCount,
                                color: AppColors.gold,
                                height: 1.5.w,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 5.2.w),
        if (reviews.isEmpty)
          EmptyState(
            icon: Icons.rate_review_outlined,
            title: 'No reviews yet',
            message: 'Be the first to share your experience.',
            actionLabel: 'Write a review',
            onAction: () => Get.toNamed(AppRoutes.writeReview, arguments: destination, id: AppRoutes.navId),
          )
        else
          for (final r in reviews) ReviewCard(review: r),
      ],
    );
  }
}
