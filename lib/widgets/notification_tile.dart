import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/app_notification.dart';

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  final AppNotification notification;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final n = notification;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
        padding: EdgeInsets.all(3.6.w),
        decoration: BoxDecoration(
          color: n.read
              ? context.cardSurface
              : n.type.color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(5.6.w),
          border: Border.all(
            color: n.read ? context.hairline : n.type.color.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 10.8.w,
              height: 10.8.w,
              decoration: BoxDecoration(
                color: n.type.color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(3.6.w),
              ),
              child: Icon(n.type.icon, color: n.type.color, size: 16.2.sp),
            ),
            SizedBox(width: 3.1.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.title, style: context.title),
                  SizedBox(height: 0.8.w),
                  Text(n.body, style: context.body),
                  SizedBox(height: 1.5.w),
                  Text(Formatters.ago(n.time), style: context.caption),
                ],
              ),
            ),
            if (!n.read)
              Container(
                width: 2.3.w,
                height: 2.3.w,
                margin: EdgeInsetsDirectional.only(top: 1.5.w),
                decoration: const BoxDecoration(
                  color: AppColors.terracotta,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
