import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/models/weather.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/controllers/weather_controller.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/destination_chip_row.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/skeleton_box.dart';
import 'package:rahhal/widgets/surface_card.dart';
import 'package:rahhal/widgets/weather_day_tile.dart';

class WeatherView extends StatefulWidget {
  const WeatherView({super.key, this.initial});

  final Destination? initial;

  @override
  State<WeatherView> createState() => _WeatherViewState();
}

class _WeatherViewState extends State<WeatherView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final all = context.read<HomeController>().all;
      final start = widget.initial ?? (all.isEmpty ? null : all.first);
      if (start != null) context.read<WeatherController>().load(start);
    });
  }

  @override
  Widget build(BuildContext context) {
    final all = context.watch<HomeController>().all;
    final weather = context.watch<WeatherController>();
    final settings = context.watch<SettingsController>();
    final trip = context.watch<TripController>();
    final now = weather.now;
    // Destinations of the trip come first so the weather matches the plan.
    final tripIds = trip.stops.map((s) => s.destination.id).toSet();
    final ordered = [
      ...all.where((d) => tripIds.contains(d.id)),
      ...all.where((d) => !tripIds.contains(d.id)),
    ];

    return AppPageScaffold(
      title: 'Weather',
      children: [
        if (all.isEmpty)
          const EmptyState(
            icon: Icons.cloud_off_rounded,
            title: 'No destinations yet',
            message: 'Open the Home tab first so destinations can load.',
          )
        else ...[
          DestinationChipRow(
            options: ordered,
            selectedId: weather.destination?.id,
            onSelected: (d) => context.read<WeatherController>().load(d),
          ),
          SizedBox(height: 5.2.w),
          if (weather.state == WeatherLoad.loading || now == null)
            SkeletonBox(height: 48.7.w, radius: 8.2.w)
          else
            Container(
              padding: EdgeInsets.all(5.6.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.xl),
                gradient: LinearGradient(
                  colors: now.condition.gradient,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          weather.destination?.name ?? '',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 1.5.w),
                        Text(
                          settings.temp(now.tempC),
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 41.5.sp,
                            fontWeight: FontWeight.w800,
                            height: 1,
                          ),
                        ),
                        SizedBox(height: 2.1.w),
                        Text(
                          '${now.condition.label} · ${'feels like ${settings.temp(now.feelsC)}'}',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Icon(now.condition.icon, size: 55.4.sp, color: Colors.white),
                ],
              ),
            ),
          if (now != null && weather.state == WeatherLoad.loaded) ...[
            SizedBox(height: 3.7.w),
            Row(
              children: [
                _Metric(icon: Icons.water_drop_rounded, label: 'Humidity', value: '${now.humidity}%'),
                SizedBox(width: 2.6.w),
                _Metric(icon: Icons.air_rounded, label: 'Wind', value: '${now.windKmh} km/h'),
                SizedBox(width: 2.6.w),
                _Metric(icon: Icons.wb_sunny_rounded, label: 'UV index', value: '${now.uv}'),
              ],
            ),
            SectionHeader(
              title: '7-day forecast',
              padding: EdgeInsetsDirectional.fromSTEB(0, 7.1.w, 0, 2.1.w),
            ),
            SurfaceCard(
              padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 1.5.w),
              child: Column(
                children: [
                  for (var i = 0; i < weather.forecast.length; i++) ...[
                    WeatherDayTile(
                      day: weather.forecast[i],
                      high: settings.temp(weather.forecast[i].highC),
                      low: settings.temp(weather.forecast[i].lowC),
                    ),
                    if (i != weather.forecast.length - 1)
                      Divider(height: 0.3.w, color: context.hairline),
                  ],
                ],
              ),
            ),
            SizedBox(height: 4.1.w),
            Text(
              'Sample data for demonstration. A live weather service can be connected through the repository.',
              style: context.caption,
            ),
          ],
          if (weather.state == WeatherLoad.error)
            const EmptyState(
              icon: Icons.cloud_off_rounded,
              title: 'Weather unavailable',
              message: 'Please try again in a moment.',
            ),
        ],
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: SurfaceCard(
        padding: EdgeInsets.all(3.6.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 15.4.sp, color: context.textMuted),
            SizedBox(height: 2.6.w),
            Text(value, style: context.title),
            Text(label, style: context.caption),
          ],
        ),
      ),
    );
  }
}
