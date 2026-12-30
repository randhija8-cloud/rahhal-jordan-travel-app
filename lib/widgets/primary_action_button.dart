import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// The one main action of a screen. Use [outlined] for secondary actions.
class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.outlined = false,
    this.loading = false,
    this.height,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool outlined;

  /// Shows a spinner and ignores taps (used while a request is running).
  final bool loading;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final height = this.height ?? 14.3.w;
    final fg = outlined ? AppColors.terracotta : Colors.white;

    return GestureDetector(
      onTap: loading ? null : onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(height / 3),
          gradient: outlined
              ? null
              : const LinearGradient(
                  colors: [AppColors.terracotta, AppColors.terracottaDark],
                ),
          color: outlined ? context.cardSurface : null,
          border: outlined
              ? Border.all(color: AppColors.terracotta, width: 0.41.w)
              : null,
          boxShadow: outlined
              ? null
              : [
                  BoxShadow(
                    color: AppColors.terracotta.withValues(alpha: 0.35),
                    blurRadius: 4.6.w,
                    offset: Offset(0, 2.1.w),
                  ),
                ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (loading)
              SizedBox(
                width: 5.6.w,
                height: 5.6.w,
                child: CircularProgressIndicator(strokeWidth: 0.62.w, color: fg),
              )
            else ...[
              if (icon != null) ...[
                Icon(icon, color: fg, size: 15.4.sp),
                SizedBox(width: 2.1.w),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: fg,
                    fontSize: 12.3.sp,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
