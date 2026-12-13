import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.6.w, vertical: 3.6.w),
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(5.6.w),
        border: Border.all(color: context.hairline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 9.2.w,
            height: 9.2.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(3.1.w),
            ),
            child: Icon(icon, size: 13.8.sp, color: color),
          ),
          SizedBox(height: 3.7.w),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.9.sp,
              fontWeight: FontWeight.w800,
              color: context.textPrimary,
            ),
          ),
          SizedBox(height: 0.5.w),
          Text(label, textAlign: TextAlign.center, style: context.caption),
        ],
      ),
    );
  }
}
