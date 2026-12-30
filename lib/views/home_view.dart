import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/booking_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/models/experience.dart';
import 'package:rahhal/widgets/app_search_field.dart';
import 'package:rahhal/widgets/category_chip.dart';
import 'package:rahhal/widgets/cinematic_hero.dart';
import 'package:rahhal/widgets/destination_card.dart';
import 'package:rahhal/widgets/destination_tile.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/notification_bell.dart';
import 'package:rahhal/widgets/profile_avatar.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/skeleton_box.dart';
import 'package:rahhal/widgets/trip_summary_card.dart';

/// Home: a calm, cinematic starting point. One hero, one trip card (when a
/// trip exists) and short sections that lead to the rest of the app.
class HomeView extends StatelessWidget {
  const HomeView({super.key});

  String _greeting(BuildContext context) {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  void _open(Destination d) => Get.toNamed(AppRoutes.details, arguments: d, id: AppRoutes.navId);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Consumer<HomeController>(
        builder: (context, home, _) {
          if (home.state == LoadState.error) {
            return SingleChildScrollView(
              child: EmptyState(
                icon: Icons.wifi_off_rounded,
                title: "Couldn't load destinations",
                message: 'Check your connection and try again.',
                actionLabel: 'Try again',
                onAction: home.load,
              ),
            );
          }
          final loaded = home.state == LoadState.loaded;
          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _header(context)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(6.2.w, 4.5.w, 6.2.w, 0),
                  child: AppSearchField(
                    readOnly: true,
                    onTap: () => context.read<NavController>().setIndex(NavController.explore),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(6.2.w, 4.5.w, 6.2.w, 0),
                  child: loaded && home.topRated.isNotEmpty
                      ? _hero(context, home.topRated.first)
                      : SkeletonBox(height: 92.4.w, radius: 8.2.w),
                ),
              ),
              SliverToBoxAdapter(child: _continueTrip(context)),
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Featured destinations'),
              ),
              SliverToBoxAdapter(child: _chips(home)),
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.only(top: 3.7.w),
                  child: loaded ? _featured(home) : const _CardSkeletons(),
                ),
              ),
              SectionHeader(
                title: 'Top rated',
                actionLabel: 'See all',
                onAction: () => context.read<NavController>().setIndex(NavController.explore),
              ).asSliver(),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 6.2.w),
                sliver: SliverList.separated(
                  itemCount: loaded ? home.topRated.skip(1).length : 3,
                  separatorBuilder: (_, __) => SizedBox(height: 3.w),
                  itemBuilder: (context, i) {
                    if (!loaded) return SkeletonBox(height: 29.6.w, radius: 6.2.w);
                    final d = home.topRated.skip(1).toList()[i];
                    return DestinationTile(destination: d, onTap: () => _open(d));
                  },
                ),
              ),
              const SliverToBoxAdapter(
                child: SectionHeader(title: 'Experiences to book'),
              ),
              SliverToBoxAdapter(child: _experiences(context, home)),
              SliverToBoxAdapter(child: SizedBox(height: 6.5.w)),
            ],
          );
        },
      ),
    );
  }

  Widget _header(BuildContext context) {
    final profile = context.watch<AuthController>().profile;
    final name = profile.name.isEmpty ? 'Traveler' : profile.name;
    return Padding(
      padding: EdgeInsets.fromLTRB(6.2.w, 4.1.w, 6.2.w, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => context.read<NavController>().setIndex(NavController.profile),
            child: ProfileAvatar(profile: profile, size: 12.8.w, glow: false),
          ),
          SizedBox(width: 3.6.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _greeting(context),
                  style: TextStyle(
                    color: AppColors.terracotta,
                    fontWeight: FontWeight.w700,
                    fontSize: 10.sp,
                  ),
                ),
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.h2),
              ],
            ),
          ),
          CircleIconButton(
            icon: Icons.apps_rounded,
            tooltip: 'Toolkit',
            onTap: () => Get.toNamed(AppRoutes.toolkit, id: AppRoutes.navId),
          ),
          SizedBox(width: 2.6.w),
          const NotificationBell(),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context, Destination d) {
    return CinematicHero(
      destination: d,
      eyebrow: 'Featured this week',
      title: d.name,
      subtitle: d.tagline,
      ctaLabel: 'Explore Now',
      onCta: () => _open(d),
      onTap: () => _open(d),
    );
  }

  Widget _continueTrip(BuildContext context) {
    final trip = context.watch<TripController>();
    if (trip.stops.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.fromLTRB(6.2.w, 4.5.w, 6.2.w, 0),
      child: TripSummaryCard(
        caption: 'Continue your trip',
        onTap: () => AppNav.openTab(context, NavController.trip),
      ),
    );
  }

  Widget _chips(HomeController home) {
    return SizedBox(
      height: 11.3.w,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 6.2.w),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: DestCategory.values.length,
        separatorBuilder: (_, __) => SizedBox(width: 2.6.w),
        itemBuilder: (context, i) {
          final c = DestCategory.values[i];
          return CategoryChip(
            category: c,
            selected: c == home.category,
            onTap: () => home.selectCategory(c),
          );
        },
      ),
    );
  }

  Widget _featured(HomeController home) {
    final items = home.items;
    return SizedBox(
      height: 79.4.w,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 6.2.w),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 3.6.w),
        itemBuilder: (context, i) => SizedBox(
          width: 64.1.w,
          child: DestinationCard(destination: items[i], onTap: () => _open(items[i])),
        ),
      ),
    );
  }

  Widget _experiences(BuildContext context, HomeController home) {
    final booking = context.read<BookingController>();
    final picks = <MapEntry<Destination, Experience>>[];
    for (final d in home.all) {
      final list = booking.experiencesFor(d.id);
      if (list.isNotEmpty) picks.add(MapEntry(d, list.first));
    }
    if (picks.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 43.3.w,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 6.2.w),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: picks.length,
        separatorBuilder: (_, __) => SizedBox(width: 3.1.w),
        itemBuilder: (context, i) {
          final d = picks[i].key;
          final e = picks[i].value;
          return GestureDetector(
            onTap: () => Get.toNamed(AppRoutes.experiences, arguments: d, id: AppRoutes.navId),
            child: Container(
              width: 59.w,
              padding: EdgeInsets.all(4.1.w),
              decoration: BoxDecoration(
                color: context.cardSurface,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: context.hairline),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 9.7.w,
                        height: 9.7.w,
                        decoration: BoxDecoration(
                          color: AppColors.terracotta.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(3.1.w),
                        ),
                        child: Icon(e.icon, color: AppColors.terracotta, size: 15.4.sp),
                      ),
                      const Spacer(),
                      Text(
                        Formatters.jd(e.priceJd),
                        style: context.title.copyWith(color: AppColors.terracotta),
                      ),
                    ],
                  ),
                  const Spacer(),
                  Text(
                    e.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.title,
                  ),
                  Text(d.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: context.caption),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _CardSkeletons extends StatelessWidget {
  const _CardSkeletons();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.2.w),
      child: SkeletonBox(height: 79.4.w, radius: 8.2.w),
    );
  }
}

extension _SectionHeaderSliver on SectionHeader {
  Widget asSliver() => SliverToBoxAdapter(child: this);
}
