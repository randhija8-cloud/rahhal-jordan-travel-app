import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class NumberStepper extends StatelessWidget {
  const NumberStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 12,
  });

  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  Widget _button(BuildContext context, IconData icon, bool enabled, int next) {
    return GestureDetector(
      onTap: enabled ? () => onChanged(next) : null,
      child: Container(
        width: 9.7.w,
        height: 9.7.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: enabled
              ? AppColors.terracotta.withValues(alpha: 0.14)
              : context.hairline,
        ),
        child: Icon(
          icon,
          size: 15.4.sp,
          color: enabled ? AppColors.terracotta : context.textMuted,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(context, Icons.remove_rounded, value > min, value - 1),
        SizedBox(
          width: 11.3.w,
          child: Text(
            '$value',
            textAlign: TextAlign.center,
            style: context.h2,
          ),
        ),
        _button(context, Icons.add_rounded, value < max, value + 1),
      ],
    );
  }
}
