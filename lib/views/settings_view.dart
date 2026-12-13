import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/currency_controller.dart';
import 'package:rahhal/controllers/settings_controller.dart';
import 'package:rahhal/controllers/theme_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/confirmation_sheet.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/settings_tile.dart';
import 'package:rahhal/widgets/sort_chip.dart';
import 'package:rahhal/widgets/surface_card.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  Widget _switch(bool value, ValueChanged<bool> onChanged) {
    return Switch(
      value: value,
      onChanged: onChanged,
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected) ? AppColors.terracotta : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.watch<SettingsController>();
    final theme = context.watch<ThemeController>();
    final currencies = context.read<CurrencyController>().currencies;
    final set = s.settings;

    return AppPageScaffold(
      title: 'Settings',
      children: [
        SectionHeader(
          title: 'Appearance',
          padding: EdgeInsetsDirectional.only(bottom: 2.1.w),
        ),
        SurfaceCard(
          padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 1.w),
          child: SettingsTile(
            icon: Icons.dark_mode_rounded,
            title: 'Dark mode',
            color: const Color(0xFF7C6BD6),
            trailing: _switch(theme.isDark, theme.setDark),
            onTap: () => theme.setDark(!theme.isDark),
          ),
        ),
        SectionHeader(
          title: 'Units',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 2.1.w),
        ),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Temperature', style: context.caption),
              SizedBox(height: 2.1.w),
              Row(
                children: [
                  SortChip(label: '°C', selected: set.useCelsius, onTap: () => s.setCelsius(true)),
                  SizedBox(width: 2.1.w),
                  SortChip(label: '°F', selected: !set.useCelsius, onTap: () => s.setCelsius(false)),
                ],
              ),
              SizedBox(height: 4.5.w),
              Text('Preferred currency', style: context.caption),
              SizedBox(height: 2.1.w),
              Wrap(
                spacing: 2.1.w,
                runSpacing: 2.1.w,
                children: [
                  for (final c in currencies)
                    SortChip(
                      label: c.code,
                      selected: set.currencyCode == c.code,
                      onTap: () {
                        s.setCurrency(c.code);
                        context.read<CurrencyController>().setTo(c.code);
                      },
                    ),
                ],
              ),
            ],
          ),
        ),
        SectionHeader(
          title: 'Notifications',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 2.1.w),
        ),
        SurfaceCard(
          padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 1.w),
          child: Column(
            children: [
              SettingsTile(
                icon: Icons.notifications_rounded,
                title: 'Allow notifications',
                color: AppColors.gold,
                trailing: _switch(set.notificationsOn, s.setNotifications),
                onTap: () => s.setNotifications(!set.notificationsOn),
              ),
              Divider(height: 0.3.w, color: context.hairline),
              SettingsTile(
                icon: Icons.lightbulb_rounded,
                title: 'Travel tips',
                color: AppColors.teal,
                trailing: _switch(set.tipsOn, s.setTips),
                onTap: () => s.setTips(!set.tipsOn),
              ),
              Divider(height: 0.3.w, color: context.hairline),
              SettingsTile(
                icon: Icons.local_offer_rounded,
                title: 'Offers',
                color: AppColors.terracotta,
                trailing: _switch(set.offersOn, s.setOffers),
                onTap: () => s.setOffers(!set.offersOn),
              ),
            ],
          ),
        ),
        SectionHeader(
          title: 'Data',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 2.1.w),
        ),
        SurfaceCard(
          padding: EdgeInsets.symmetric(horizontal: 4.6.w, vertical: 1.w),
          child: Column(
            children: [
              SettingsTile(
                icon: Icons.delete_sweep_rounded,
                title: 'Reset my trip',
                subtitle: 'Remove all planned stops',
                color: AppColors.heart,
                onTap: () async {
                  final ok = await ConfirmationSheet.show(
                    context,
                    title: 'Reset my trip?',
                    message: 'All planned stops will be removed. Saved places and bookings stay.',
                    confirmLabel: 'Reset trip',
                    icon: Icons.delete_sweep_rounded,
                    destructive: true,
                  );
                  if (!ok || !context.mounted) return;
                  context.read<TripController>().clear();
                  AppSnack.show(context, 'Your trip was cleared', icon: Icons.check_circle_outline_rounded);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
