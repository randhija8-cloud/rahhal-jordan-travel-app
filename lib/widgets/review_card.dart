import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/review.dart';
import 'package:rahhal/widgets/rating_stars.dart';
import 'package:rahhal/widgets/surface_card.dart';

class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key, required this.review});

  final Review review;

  @override
  Widget build(BuildContext context) {
    final initial = review.author.isEmpty ? '?' : review.author[0].toUpperCase();
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 3.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 5.1.w,
                backgroundColor: AppColors.terracotta.withValues(alpha: 0.14),
                child: Text(
                  initial,
                  style: const TextStyle(
                    color: AppColors.terracotta,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              SizedBox(width: 3.1.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(review.author, style: context.title),
                    Text(
                      '${review.country} · ${Formatters.ago(review.date)}',
                      style: context.caption,
                    ),
                  ],
                ),
              ),
              RatingStars(value: review.rating, size: 4.1.w),
            ],
          ),
          SizedBox(height: 3.w),
          Text(review.text, style: context.body),
          SizedBox(height: 2.6.w),
          Row(
            children: [
              Icon(Icons.thumb_up_alt_outlined, size: 11.5.sp, color: context.textMuted),
              SizedBox(width: 1.5.w),
              Text('${review.helpful} found this helpful', style: context.caption),
            ],
          ),
        ],
      ),
    );
  }
}
