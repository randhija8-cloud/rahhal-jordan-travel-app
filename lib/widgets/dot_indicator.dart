import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class DotIndicator extends StatelessWidget {
  const DotIndicator({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          margin: EdgeInsetsDirectional.only(end: 1.5.w),
          width: active ? 28 : 8,
          height: 2.1.w,
          decoration: BoxDecoration(
            color: active ? AppColors.terracotta : context.hairline,
            borderRadius: BorderRadius.circular(2.1.w),
          ),
        );
      }),
    );
  }
}
