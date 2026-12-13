import 'package:sizer/sizer.dart';
import 'dart:ui';

import 'package:flutter/material.dart';

/// Frosted-glass panel for overlays on top of landscapes.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding,
    this.radius,
    this.opacity = 0.18,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final radius = this.radius ?? 5.6.w;
    final padding = this.padding ?? EdgeInsets.all(4.1.w);
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: opacity),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
          ),
          child: child,
        ),
      ),
    );
  }
}
