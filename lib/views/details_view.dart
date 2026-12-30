import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/passport_controller.dart';
import 'package:rahhal/controllers/review_controller.dart';
import 'package:rahhal/controllers/weather_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/geo.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/weather.dart';
import 'package:rahhal/repositories/destination_data_source.dart';
import 'package:rahhal/repositories/weather_repository.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/experience_card.dart';
import 'package:rahhal/widgets/favorite_button.dart';
import 'package:rahhal/widgets/highlight_row.dart';
import 'package:rahhal/widgets/info_pill.dart';
import 'package:rahhal/widgets/month_strip.dart';
import 'package:rahhal/widgets/quick_action.dart';
import 'package:rahhal/widgets/rating_badge.dart';
import 'package:rahhal/widgets/review_card.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/skeleton_box.dart';
import 'package:rahhal/widgets/destination_tile.dart';
import 'package:rahhal/widgets/trip_action_bar.dart';
import 'package:rahhal/models/experience.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key, required this.destination});

  final Destination destination;

  static EdgeInsetsDirectional get _pad => EdgeInsetsDirectional.symmetric(horizontal: 6.2.w);

  @override
  Widget build(BuildContext context) {
    final d = destination;
    final experiences = context.read<BookingController>().experiencesFor(d.id);
    final reviews = context.watch<ReviewController>().forDestination(d.id);
    final nearby = Geo.nearest(d, DestinationDataSource().allSync);

    return Scaffold(
      bottomNavigationBar: TripActionBar(destination: d),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            expandedHeight: 107.8.w,
            pinned: true,
            stretch: true,
            automaticallyImplyLeading: false,
            backgroundColor: AppColors.night,
            foregroundColor: Colors.white,
            leadingWidth: 16.4.w,
            leading: Padding(
              padding: EdgeInsetsDirectional.only(start: 4.1.w),
              child: Center(
                child: CircleIconButton(
                  icon: Icons.arrow_back_rounded,
                  glass: true,
                  tooltip: 'Back',
                  onTap: () => Get.back(id: AppRoutes.navId),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: EdgeInsetsDirectional.only(end: 4.1.w),
                child: Center(child: FavoriteButton(destination: d, size: 11.3.w)),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              titlePadding: EdgeInsetsDirectional.only(start: 6.2.w, bottom: 4.5.w),
              expandedTitleScale: 1.7,
              title: Text(
                d.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  DestinationImage(destination: d),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0xCC120F1E)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 5.6.w, 6.2.w, 3.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(d.tagline, style: context.h2),
                          ],
                        ),
                      ),
                      SizedBox(width: 3.1.w),
                      RatingBadge(rating: d.rating),
                    ],
                  ),
                  SizedBox(height: 3.w),
                  Row(
                    children: [
                      Icon(Icons.place_rounded, size: 12.3.sp, color: context.textMuted),
                      SizedBox(width: 1.w),
                      Flexible(
                        child: Text(
                          '${d.region}  •  ${'${d.reviews} reviews'}',
                          style: context.caption,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5.2.w),
                  Wrap(
                    spacing: 2.6.w,
                    runSpacing: 2.6.w,
                    children: [
                      InfoPill(
                        icon: Icons.schedule_rounded,
                        label: '${d.suggestedDays} ${d.suggestedDays == 1 ? 'day' : 'days'}',
                        color: AppColors.teal,
                      ),
                      InfoPill(
                        icon: Icons.wb_sunny_rounded,
                        label: d.bestSeason,
                        color: AppColors.gold,
                      ),
                      InfoPill(
                        icon: d.category.icon,
                        label: d.category.label,
                        color: d.category.color,
                      ),
                    ],
                  ),
                  SizedBox(height: 5.6.w),
                  Consumer<PassportController>(
                    builder: (context, passport, _) {
                      final visited = passport.isVisited(d.id);
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          QuickAction(
                            width: 18.5.w,
                            icon: Icons.wb_sunny_rounded,
                            label: 'Weather',
                            color: AppColors.gold,
                            onTap: () {
                              context.read<WeatherController>().load(d);
                              Get.toNamed(AppRoutes.weather, id: AppRoutes.navId);
                            },
                          ),
                          QuickAction(
                            width: 18.5.w,
                            icon: Icons.rate_review_rounded,
                            label: 'Reviews',
                            color: AppColors.teal,
                            onTap: () => Get.toNamed(AppRoutes.reviews, arguments: d, id: AppRoutes.navId),
                          ),
                          QuickAction(
                            width: 18.5.w,
                            icon: Icons.local_activity_rounded,
                            label: 'Book',
                            color: const Color(0xFFD98324),
                            onTap: () => Get.toNamed(AppRoutes.experiences, arguments: d, id: AppRoutes.navId),
                          ),
                          QuickAction(
                            width: 18.5.w,
                            icon: visited ? Icons.verified_rounded : Icons.verified_outlined,
                            label: visited ? 'Visited' : 'Stamp',
                            color: AppColors.terracotta,
                            active: visited,
                            onTap: () {
                              final now = passport.toggle(d.id);
                              AppSnack.show(
                                context,
                                now ? 'Stamp added to your passport' : 'Stamp removed',
                                icon: Icons.verified_rounded,
                              );
                            },
                          ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: 6.7.w),
                  Text('About', style: context.h2),
                  SizedBox(height: 2.1.w),
                  Text(d.description, style: context.body),
                  SizedBox(height: 6.7.w),
                  Text('Highlights', style: context.h2),
                  SizedBox(height: 3.7.w),
                  for (final h in d.highlights) HighlightRow(text: h),
                  SizedBox(height: 3.7.w),
                  Text('Best time to visit', style: context.h2),
                  SizedBox(height: 1.w),
                  Text(d.bestSeason, style: context.caption),
                  SizedBox(height: 3.7.w),
                  MonthStrip(bestMonths: d.bestMonths),
                  SizedBox(height: 6.7.w),
                  Text('Weather now', style: context.h2),
                  SizedBox(height: 3.w),
                  _WeatherStrip(destination: d),
                ],
              ),
            ),
          ),
          if (experiences.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: SectionHeader(
                title: 'Activities and experiences',
                padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 4.1.w, 6.2.w, 3.w),
              ),
            ),
            SliverPadding(
              padding: _pad,
              sliver: SliverList.builder(
                itemCount: experiences.length,
                itemBuilder: (context, i) => ExperienceCard(
                  experience: experiences[i],
                  onBook: () => _book(experiences[i], d),
                ),
              ),
            ),
          ],
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Reviews',
              actionLabel: 'See all',
              onAction: () => Get.toNamed(AppRoutes.reviews, arguments: d, id: AppRoutes.navId),
              padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 4.1.w, 6.2.w, 3.w),
            ),
          ),
          SliverPadding(
            padding: _pad,
            sliver: SliverList.builder(
              itemCount: reviews.length > 2 ? 2 : reviews.length,
              itemBuilder: (context, i) => ReviewCard(review: reviews[i]),
            ),
          ),
          SliverToBoxAdapter(
            child: SectionHeader(
              title: 'Nearby places',
              padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 4.1.w, 6.2.w, 3.w),
            ),
          ),
          SliverPadding(
            padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 0, 6.2.w, 8.2.w),
            sliver: SliverList.builder(
              itemCount: nearby.length,
              itemBuilder: (context, i) {
                final n = nearby[i];
                final km = Geo.km(d.lat, d.lon, n.lat, n.lon).round();
                return Padding(
                  padding: EdgeInsets.only(bottom: 3.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DestinationTile(
                        destination: n,
                        onTap: () => Get.toNamed(AppRoutes.details, arguments: n, id: AppRoutes.navId),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.only(start: 2.1.w, top: 1.w),
                        child: Text(
                          'About $km km away',
                          style: context.caption,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _book(Experience e, Destination d) {
    Get.toNamed(AppRoutes.booking, arguments: BookingArgs(e, d), id: AppRoutes.navId);
  }
}

/// Compact weather summary used on the details page.
class _WeatherStrip extends StatelessWidget {
  const _WeatherStrip({required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsController>();
    return FutureBuilder<WeatherNow>(
      future: WeatherRepositoryImpl().current(destination),
      builder: (context, snap) {
        if (!snap.hasData) {
          return SkeletonBox(height: 21.6.w, radius: 5.6.w);
        }
        final w = snap.data!;
        return GestureDetector(
          onTap: () {
            context.read<WeatherController>().load(destination);
            Get.toNamed(AppRoutes.weather, id: AppRoutes.navId);
          },
          child: Container(
            padding: EdgeInsets.all(4.6.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              gradient: LinearGradient(colors: w.condition.gradient),
            ),
            child: Row(
              children: [
                Icon(w.condition.icon, color: Colors.white, size: 29.2.sp),
                SizedBox(width: 3.6.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.temp(w.tempC),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 21.5.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        w.condition.label,
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded, color: Colors.white),
              ],
            ),
          ),
        );
      },
    );
  }
}
