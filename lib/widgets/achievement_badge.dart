import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/achievement.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/surface_card.dart';

class AchievementBadge extends StatelessWidget {
  const AchievementBadge({super.key, required this.achievement});

  final Achievement achievement;

  @override
  Widget build(BuildContext context) {
    final a = achievement;
    final color = a.unlocked ? a.color : context.textMuted;
    return SurfaceCard(
      margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
      padding: EdgeInsets.all(3.6.w),
      child: Row(
        children: [
          Container(
            width: 12.8.w,
            height: 12.8.w,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(a.icon, color: color),
          ),
          SizedBox(width: 3.6.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.title, style: context.title),
                SizedBox(height: 0.5.w),
                Text(a.description, style: context.caption),
                SizedBox(height: 2.1.w),
                ProgressLine(value: a.ratio, color: a.color, height: 1.5.w),
              ],
            ),
          ),
          SizedBox(width: 2.6.w),
          Text(
            a.unlocked
                ? 'Done'
                : '${a.progress.clamp(0, a.target).toInt()}/${a.target}',
            style: context.caption,
          ),
        ],
      ),
    );
  }
}
