import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// Small icon + label tile used for shortcuts to other pages.
class QuickAction extends StatelessWidget {
  const QuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
    this.active = false,
    this.width,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  /// Fills the tile with [color] (used for toggled-on states).
  final bool active;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final width = this.width ?? 21.5.w;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(vertical: 3.7.w, horizontal: 1.5.w),
        decoration: BoxDecoration(
          color: active ? color : context.cardSurface,
          borderRadius: BorderRadius.circular(5.1.w),
          border: Border.all(color: active ? color : context.hairline),
        ),
        child: Column(
          children: [
            Icon(icon, color: active ? Colors.white : color, size: 18.5.sp),
            SizedBox(height: 2.1.w),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 9.2.sp,
                fontWeight: FontWeight.w700,
                color: active ? Colors.white : context.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
