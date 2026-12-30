import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/notifications_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';

/// Bell button with an unread badge, driven by [NotificationsController].
class NotificationBell extends StatelessWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context) {
    final unread = context.watch<NotificationsController>().unread;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleIconButton(
          icon: Icons.notifications_rounded,
          tooltip: 'Notifications',
          onTap: () => Get.toNamed(AppRoutes.notifications, id: AppRoutes.navId),
        ),
        if (unread > 0)
          PositionedDirectional(
            end: -0.51.w,
            top: -0.5.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 1.5.w, vertical: 0.5.w),
              decoration: BoxDecoration(
                color: AppColors.terracotta,
                borderRadius: BorderRadius.all(Radius.circular(2.6.w)),
              ),
              child: Text(
                '$unread',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 7.7.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
