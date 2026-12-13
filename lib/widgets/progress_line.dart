import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class ProgressLine extends StatelessWidget {
  const ProgressLine({
    super.key,
    required this.value,
    required this.color,
    this.height,
  });

  /// Between 0 and 1.
  final double value;
  final Color color;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final height = this.height ?? 2.1.w;
    final v = value.clamp(0.0, 1.0).toDouble();
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: Container(
        height: height,
        color: context.hairline,
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: v,
          child: Container(color: color),
        ),
      ),
    );
  }
}
