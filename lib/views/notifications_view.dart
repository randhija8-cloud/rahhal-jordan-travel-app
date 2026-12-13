import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/notifications_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/notification_tile.dart';

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.watch<NotificationsController>();
    final items = c.items;
    return AppPageScaffold(
      title: 'Notifications',
      trailing: IconButton(
        tooltip: 'Mark all as read',
        onPressed: c.unread == 0 ? null : c.markAllRead,
        icon: const Icon(Icons.done_all_rounded),
      ),
      children: [
        if (items.isEmpty)
          const EmptyState(
            icon: Icons.notifications_none_rounded,
            title: 'All caught up',
            message: 'New tips and trip reminders will show up here.',
          )
        else ...[
          Text(
            c.unread == 0
                ? 'Everything is read'
                : '${c.unread} unread',
            style: TextStyle(
              color: c.unread == 0 ? null : AppColors.terracotta,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 3.w),
          for (final n in items)
            Dismissible(
              key: ValueKey(n.id),
              onDismissed: (_) => c.remove(n.id),
              background: Container(
                margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
                alignment: AlignmentDirectional.centerEnd,
                padding: EdgeInsetsDirectional.only(end: 6.2.w),
                decoration: BoxDecoration(
                  color: AppColors.heart,
                  borderRadius: BorderRadius.circular(5.6.w),
                ),
                child: const Icon(Icons.delete_rounded, color: Colors.white),
              ),
              child: NotificationTile(
                notification: n,
                onTap: () => c.markRead(n.id),
              ),
            ),
          SizedBox(height: 1.w),
          Center(
            child: Text(
              'Swipe a notification to dismiss it',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ],
    );
  }
}
