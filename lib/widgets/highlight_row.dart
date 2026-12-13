import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class HighlightRow extends StatelessWidget {
  const HighlightRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.w),
      child: Row(
        children: [
          Container(
            width: 7.2.w,
            height: 7.2.w,
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.check_rounded,
              size: 13.1.sp,
              color: AppColors.teal,
            ),
          ),
          SizedBox(width: 3.1.w),
          Expanded(child: Text(text, style: context.title)),
        ],
      ),
    );
  }
}
