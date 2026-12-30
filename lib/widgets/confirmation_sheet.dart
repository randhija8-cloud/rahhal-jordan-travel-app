import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/primary_action_button.dart';

/// Bottom sheet that asks the user to confirm something risky.
/// Returns true when confirmed.
class ConfirmationSheet {
  ConfirmationSheet._();

  static Future<bool> show(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    IconData icon = Icons.help_outline_rounded,
    bool destructive = false,
  }) async {
    final result = await Get.bottomSheet<bool>(
      backgroundColor: Colors.transparent,
      Builder(builder: (ctx) => Container(
        margin: EdgeInsets.all(3.1.w),
        padding: EdgeInsets.fromLTRB(6.2.w, 3.7.w, 6.2.w, 6.1.w),
        decoration: BoxDecoration(
          color: ctx.cardSurface,
          borderRadius: BorderRadius.circular(AppRadius.xl),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 11.3.w,
                height: 1.3.w,
                decoration: BoxDecoration(
                  color: ctx.hairline,
                  borderRadius: BorderRadius.circular(0.77.w),
                ),
              ),
              SizedBox(height: 5.6.w),
              Container(
                width: 16.4.w,
                height: 16.4.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (destructive ? AppColors.heart : AppColors.terracotta)
                      .withValues(alpha: 0.14),
                ),
                child: Icon(
                  icon,
                  size: 23.1.sp,
                  color: destructive ? AppColors.heart : AppColors.terracotta,
                ),
              ),
              SizedBox(height: 4.1.w),
              Text(title, style: ctx.h2, textAlign: TextAlign.center),
              SizedBox(height: 2.1.w),
              Text(message, style: ctx.body, textAlign: TextAlign.center),
              SizedBox(height: 6.1.w),
              PrimaryActionButton(
                label: confirmLabel,
                height: 13.4.w,
                onPressed: () => Get.back(result: true),
              ),
              SizedBox(height: 2.6.w),
              TextButton(
                onPressed: () => Get.back(result: false),
                child: const Text('Cancel'),
              ),
            ],
          ),
        ),
      )),
    );
    return result ?? false;
  }
}
