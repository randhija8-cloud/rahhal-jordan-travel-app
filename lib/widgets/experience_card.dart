import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/surface_card.dart';

/// One bookable experience: icon, title, tag, duration, price and a Book button.
class ExperienceCard extends StatelessWidget {
  const ExperienceCard({
    super.key,
    required this.experience,
    required this.onBook,
  });

  final Experience experience;
  final VoidCallback onBook;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 3.7.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12.3.w,
                height: 12.3.w,
                decoration: BoxDecoration(
                  color: AppColors.terracotta.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.sm + 4),
                ),
                child: Icon(experience.icon, color: AppColors.terracotta),
              ),
              SizedBox(width: 3.6.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(experience.title, style: context.title),
                    SizedBox(height: 0.5.w),
                    Text(
                      '${experience.tag} · ${experience.duration}',
                      style: context.caption,
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 3.w),
          Text(experience.description, style: context.body),
          SizedBox(height: 3.7.w),
          Row(
            children: [
              Text(
                Formatters.jd(experience.priceJd),
                style: TextStyle(
                  fontSize: 13.8.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.terracotta,
                ),
              ),
              Text(' ${'/ person'}', style: context.caption),
              const Spacer(),
              FilledButton(
                onPressed: onBook,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.terracotta,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(3.6.w),
                  ),
                ),
                child: const Text('Book'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
