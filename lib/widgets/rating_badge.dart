import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';

class RatingBadge extends StatelessWidget {
  const RatingBadge({super.key, required this.rating, this.onDark = false});

  final double rating;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.3.w, vertical: 1.3.w),
      decoration: BoxDecoration(
        color: onDark
            ? Colors.white.withValues(alpha: 0.2)
            : AppColors.gold.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(5.1.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 11.5.sp, color: AppColors.gold),
          SizedBox(width: 0.77.w),
          Text(
            rating.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 9.6.sp,
              fontWeight: FontWeight.w800,
              color: onDark ? Colors.white : const Color(0xFF9A6A1F),
            ),
          ),
        ],
      ),
    );
  }
}
