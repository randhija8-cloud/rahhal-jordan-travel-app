import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/circle_icon_button.dart';
import 'package:rahhal/widgets/destination_grid_card.dart';
import 'package:rahhal/widgets/empty_state.dart';

/// Saved destinations. Opened from Profile and from the Explore shortcut.
class SavedView extends StatelessWidget {
  const SavedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Consumer<FavoritesController>(
          builder: (context, favorites, _) {
            final items = favorites.items;
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(6.2.w, 3.w, 6.2.w, 4.5.w),
                    child: Row(
                      children: [
                        CircleIconButton(
                          icon: Icons.arrow_back_rounded,
                          tooltip: 'Back',
                          onTap: () => Get.back(id: AppRoutes.navId),
                        ),
                        SizedBox(width: 4.1.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Saved', style: context.h1),
                              Text(
                                items.isEmpty
                                    ? 'Places you love will live here'
                                    : '${items.length} places you love',
                                style: context.body,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (items.isEmpty)
                  SliverToBoxAdapter(
                    child: EmptyState(
                      icon: Icons.favorite_border_rounded,
                      title: 'Nothing saved yet',
                      message: 'Tap the heart on any destination to keep it here.',
                      actionLabel: 'Explore places',
                      onAction: () => AppNav.openTab(context, NavController.explore),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(6.2.w, 0, 6.2.w, 10.2.w),
                    sliver: SliverGrid.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 3.6.w,
                        crossAxisSpacing: 3.6.w,
                        childAspectRatio: 0.78,
                      ),
                      itemCount: items.length,
                      itemBuilder: (context, i) => DestinationGridCard(
                        destination: items[i],
                        onTap: () => Get.toNamed(AppRoutes.details, arguments: items[i], id: AppRoutes.navId),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
