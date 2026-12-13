import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Color color;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.1.w, vertical: 2.8.w),
        child: Row(
          children: [
            Container(
              width: 9.7.w,
              height: 9.7.w,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(3.1.w),
              ),
              child: Icon(icon, size: 13.8.sp, color: color),
            ),
            SizedBox(width: 3.6.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: context.title),
                  if (subtitle != null) ...[
                    SizedBox(height: 0.5.w),
                    Text(subtitle!, style: context.caption),
                  ],
                ],
              ),
            ),
            trailing ??
                Icon(Icons.chevron_right_rounded, size: 16.sp, color: context.textMuted),
          ],
        ),
      ),
    );
  }
}
