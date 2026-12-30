import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/primary_action_button.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.3.w, vertical: 10.2.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 26.7.w,
            height: 26.7.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.terracotta.withValues(alpha: 0.12),
            ),
            child: Icon(icon, size: 36.9.sp, color: AppColors.terracotta),
          ),
          SizedBox(height: 5.6.w),
          Text(title, style: context.h2, textAlign: TextAlign.center),
          SizedBox(height: 2.1.w),
          Text(message, style: context.body, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null) ...[
            SizedBox(height: 6.1.w),
            SizedBox(
              width: 56.4.w,
              child: PrimaryActionButton(
                label: actionLabel!,
                onPressed: onAction!,
                height: 12.8.w,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
