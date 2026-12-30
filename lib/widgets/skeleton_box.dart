import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// Grey placeholder shown while data loads.
class SkeletonBox extends StatelessWidget {
  const SkeletonBox({
    super.key,
    this.width,
    required this.height,
    this.radius,
  });

  final double? width;
  final double height;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    final base = context.isDark ? Colors.white : Colors.black;
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: base.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(radius ?? 5.1.w),
      ),
    );
  }
}
