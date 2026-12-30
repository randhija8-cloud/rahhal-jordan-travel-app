import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/weather.dart';

class WeatherDayTile extends StatelessWidget {
  const WeatherDayTile({
    super.key,
    required this.day,
    required this.high,
    required this.low,
  });

  final WeatherDay day;

  /// Already formatted temperatures (so units follow the settings).
  final String high;
  final String low;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 2.6.w),
      child: Row(
        children: [
          SizedBox(
            width: 13.3.w,
            child: Text(Formatters.weekday(day.date), style: context.title),
          ),
          Icon(day.condition.icon, color: day.condition.gradient.first),
          SizedBox(width: 2.6.w),
          Expanded(child: Text(day.condition.label, style: context.body)),
          Icon(Icons.water_drop_rounded, size: 10.8.sp, color: AppColors.teal),
          SizedBox(width: 0.77.w),
          Text('${day.rainPct}%', style: context.caption),
          SizedBox(width: 4.1.w),
          Text(high, style: context.title),
          SizedBox(width: 2.1.w),
          Text(low, style: context.caption),
        ],
      ),
    );
  }
}
