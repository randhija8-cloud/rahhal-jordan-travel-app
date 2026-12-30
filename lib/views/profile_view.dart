import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/auth_controller.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/controllers/passport_controller.dart';
import 'package:rahhal/controllers/theme_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/confirmation_sheet.dart';
import 'package:rahhal/widgets/notification_bell.dart';
import 'package:rahhal/widgets/profile_avatar.dart';

import 'package:rahhal/widgets/settings_tile.dart';
import 'package:rahhal/widgets/stat_tile.dart';
import 'package:rahhal/widgets/surface_card.dart';

/// Profile tab: account, saved places, passport, bookings, toolkit and app
/// preferences. Login and Sign Up live at the start of the app, not here.
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  void _go(String route) => Get.toNamed(route, id: AppRoutes.navId);

  Widget _group(BuildContext context, List<Widget> tiles) => SurfaceCard(
        padding: EdgeInsets.symmetric(vertical: 1.5.w),
        child: Column(children: tiles),
      );

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<AuthController>().profile;

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(6.2.w, 3.w, 6.2.w, 6.5.w),
        children: [
          Row(
            children: [
              Expanded(child: Text('Profile', style: context.h1)),
              const NotificationBell(),
            ],
          ),
          SizedBox(height: 4.5.w),
          Container(
            padding: EdgeInsets.all(5.1.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.xl),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.night,
                  Color(0xFF3A2A44),
                  AppColors.terracottaDark
                ],
              ),
              boxShadow: AppShadows.soft(context.isDark),
            ),
            child: Row(
              children: [
                ProfileAvatar(profile: profile, size: 19.5.w, glow: false),
                SizedBox(width: 4.1.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        profile.name.isEmpty ? 'Traveler' : profile.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.9.sp,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 0.5.w),
                      Text(
                        profile.country.isEmpty
                            ? profile.email
                            : '${profile.email} · ${profile.country}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            TextStyle(color: Colors.white70, fontSize: 10.sp),
                      ),
                      SizedBox(height: 2.6.w),
                      GestureDetector(
                        onTap: () => _go(AppRoutes.editProfile),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.6.w, vertical: 1.8.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(4.1.w),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.edit_rounded,
                                  size: 11.5.sp, color: Colors.white),
                              SizedBox(width: 1.5.w),
                              Text(
                                'Edit profile',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4.5.w),
          Consumer3<FavoritesController, TripController, PassportController>(
            builder: (context, favorites, trip, passport, _) => Row(
              children: [
                Expanded(
                  child: StatTile(
                    icon: Icons.favorite_rounded,
                    value: '${favorites.count}',
                    label: 'Saved',
                    color: AppColors.heart,
                  ),
                ),
                SizedBox(width: 3.1.w),
                Expanded(
                  child: StatTile(
                    icon: Icons.place_rounded,
                    value: '${trip.stops.length}',
                    label: 'Stops',
                    color: AppColors.teal,
                  ),
                ),
                SizedBox(width: 3.1.w),
                Expanded(
                  child: StatTile(
                    icon: Icons.verified_rounded,
                    value: '${passport.count}',
                    label: 'Stamps',
                    color: AppColors.gold,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 4.5.w),
          _group(context, [
            SettingsTile(
              icon: Icons.favorite_rounded,
              title: 'Saved places',
              subtitle: 'Destinations you love',
              color: AppColors.heart,
              onTap: () => _go(AppRoutes.saved),
            ),
            SettingsTile(
              icon: Icons.menu_book_rounded,
              title: 'My passport',
              subtitle: 'Stamps and badges',
              color: AppColors.terracotta,
              onTap: () => _go(AppRoutes.passport),
            ),
          ]),
          SizedBox(height: 4.5.w),
          _group(context, [
            Consumer<ThemeController>(
              builder: (context, theme, _) => SettingsTile(
                icon: Icons.dark_mode_rounded,
                title: 'Dark mode',
                subtitle: 'Easier on the eyes at night',
                color: const Color(0xFF7C6BD6),
                trailing: Switch(
                  value: theme.isDark,
                  onChanged: theme.setDark,
                  thumbColor: const WidgetStatePropertyAll(Colors.white),
                  trackColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? AppColors.terracotta
                        : null,
                  ),
                ),
                onTap: () => theme.setDark(!theme.isDark),
              ),
            ),
            SettingsTile(
              icon: Icons.settings_rounded,
              title: 'Settings',
              subtitle: 'Units, currency, notifications',
              color: AppColors.gold,
              onTap: () => _go(AppRoutes.settings),
            ),
            SettingsTile(
              icon: Icons.help_outline_rounded,
              title: 'Help center',
              subtitle: 'Answers to common questions',
              color: AppColors.teal,
              onTap: () => _go(AppRoutes.help),
            ),
          ]),
          SizedBox(height: 4.5.w),
          _group(context, [
            SettingsTile(
              icon: Icons.logout_rounded,
              title: 'Sign out',
              color: AppColors.heart,
              onTap: () async {
                final ok = await ConfirmationSheet.show(
                  context,
                  title: 'Sign out?',
                  message: 'Your trip and saved places stay on this device.',
                  confirmLabel: 'Sign out',
                  icon: Icons.logout_rounded,
                  destructive: true,
                );
                if (!ok || !context.mounted) return;
                context.read<AuthController>().signOut();
                Get.offAllNamed(AppRoutes.signIn);
              },
            ),
          ]),
        ],
      ),
    );
  }
}
