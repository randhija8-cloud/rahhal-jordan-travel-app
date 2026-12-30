import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/widgets/skeleton_box.dart';

/// A ready-made list of skeleton rows for screens that are loading.
class LoadingSkeleton extends StatelessWidget {
  const LoadingSkeleton({
    super.key,
    this.count = 4,
    this.height,
    this.radius,
    this.padding,
  });

  final int count;
  final double? height;
  final double? radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final padding = this.padding ?? EdgeInsets.fromLTRB(6.2.w, 2.1.w, 6.2.w, 0);
    final radius = this.radius ?? 6.2.w;
    final height = this.height ?? 29.6.w;
    return Padding(
      padding: padding,
      child: Column(
        children: [
          for (var i = 0; i < count; i++) ...[
            SkeletonBox(height: height, radius: radius),
            if (i != count - 1) SizedBox(height: 3.w),
          ],
        ],
      ),
    );
  }
}
