import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class SortChip extends StatelessWidget {
  const SortChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: EdgeInsets.symmetric(horizontal: 3.6.w, vertical: 2.1.w),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.terracotta.withValues(alpha: 0.14)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(5.1.w),
          border: Border.all(
            color: selected ? AppColors.terracotta : context.hairline,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 9.6.sp,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.terracotta : context.textMuted,
          ),
        ),
      ),
    );
  }
}
