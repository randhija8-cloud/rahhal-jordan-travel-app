import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';

class CategoryChip extends StatelessWidget {
  const CategoryChip({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
  });

  final DestCategory category;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        padding: EdgeInsets.symmetric(horizontal: 4.1.w),
        decoration: BoxDecoration(
          color: selected ? category.color : context.cardSurface,
          borderRadius: BorderRadius.circular(7.7.w),
          border: Border.all(
            color: selected ? category.color : context.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              category.icon,
              size: 13.1.sp,
              color: selected ? Colors.white : category.color,
            ),
            SizedBox(width: 1.8.w),
            Text(
              category.label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : context.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
