import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// Twelve small cells that highlight the best months to visit.
class MonthStrip extends StatelessWidget {
  const MonthStrip({super.key, required this.bestMonths});

  final List<int> bestMonths;

  static const _letters = [
    'J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D',
  ];


  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(12, (i) {
        final good = bestMonths.contains(i + 1);
        return Expanded(
          child: Container(
            height: 11.9.w,
            margin: EdgeInsetsDirectional.only(end: i == 11 ? 0 : 5),
            decoration: BoxDecoration(
              color: good ? AppColors.terracotta : context.cardSurface,
              borderRadius: BorderRadius.circular(3.1.w),
              border: Border.all(
                color: good ? AppColors.terracotta : context.hairline,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              _letters[i],
              style: TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 10.sp,
                color: good ? Colors.white : context.textMuted,
              ),
            ),
          ),
        );
      }),
    );
  }
}
