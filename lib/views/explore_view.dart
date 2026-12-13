import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_search_field.dart';
import 'package:rahhal/widgets/category_chip.dart';
import 'package:rahhal/widgets/destination_card.dart';
import 'package:rahhal/widgets/destination_tile.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/filter_bottom_sheet.dart';
import 'package:rahhal/widgets/jordan_map.dart';
import 'package:rahhal/widgets/loading_skeleton.dart';
import 'package:rahhal/widgets/section_header.dart';

/// Explore: search, categories, filters and sort with a List / Map toggle.
class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreViewState();
}

class _ExploreViewState extends State<ExploreView> {
  final TextEditingController _search = TextEditingController();
  Destination? _selected;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(Destination d) => Get.toNamed(AppRoutes.details, arguments: d);

  Widget _toggle(BuildContext context, ExploreController c) {
    Widget seg(String label, IconData icon, bool map) {
      final on = c.showMap == map;
      return GestureDetector(
        onTap: () => c.setView(map: map),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: EdgeInsets.symmetric(horizontal: 3.1.w, vertical: 2.1.w),
          decoration: BoxDecoration(
            color: on ? AppColors.terracotta : Colors.transparent,
            borderRadius: BorderRadius.circular(4.6.w),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13.1.sp, color: on ? Colors.white : context.textMuted),
              SizedBox(width: 1.3.w),
              Text(
                label,
                style: TextStyle(
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w800,
                  color: on ? Colors.white : context.textMuted,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: EdgeInsets.all(0.77.w),
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(5.6.w),
        border: Border.all(color: context.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          seg('List', Icons.view_agenda_rounded, false),
          seg('Map', Icons.map_rounded, true),
        ],
      ),
    );
  }

  Widget _filterButton(BuildContext context, ExploreController c) {
    return GestureDetector(
      onTap: () => FilterBottomSheet.show(context, c),
      child: Container(
        width: 13.8.w,
        height: 13.8.w,
        decoration: BoxDecoration(
          color: c.hasFilters ? AppColors.terracotta : context.cardSurface,
          borderRadius: BorderRadius.circular(4.6.w),
          border: Border.all(color: c.hasFilters ? AppColors.terracotta : context.hairline),
        ),
        child: Badge(
          isLabelVisible: c.filterCount > 0,
          label: Text('${c.filterCount}'),
          backgroundColor: AppColors.gold,
          textColor: AppColors.night,
          child: Icon(
            Icons.tune_rounded,
            color: c.hasFilters ? Colors.white : context.textPrimary,
          ),
        ),
      ),
    );
  }

  Widget _savedShortcut(BuildContext context) {
    final count = context.watch<FavoritesController>().count;
    return GestureDetector(
      onTap: () => Get.toNamed(AppRoutes.saved),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 3.6.w, vertical: 2.8.w),
        decoration: BoxDecoration(
          color: AppColors.heart.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(4.6.w),
        ),
        child: Row(
          children: [
            Icon(Icons.favorite_rounded, color: AppColors.heart, size: 15.4.sp),
            SizedBox(width: 2.6.w),
            Expanded(
              child: Text(
                'Saved places',
                style: context.title,
              ),
            ),
            Text('$count', style: context.title.copyWith(color: AppColors.heart)),
            SizedBox(width: 1.5.w),
            Icon(Icons.chevron_right_rounded, color: context.textMuted),
          ],
        ),
      ),
    );
  }

  Widget _mapPanel(BuildContext context, ExploreController c) {
    return Stack(
      children: [
        Positioned.fill(
          child: InteractiveViewer(
            minScale: 1,
            maxScale: 3.5,
            child: Padding(
              padding: EdgeInsets.fromLTRB(5.1.w, 2.1.w, 5.1.w, 41.1.w),
              child: Center(
                // The map is geographic, so it keeps the same orientation in both languages.
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: JordanMap(
                    destinations: c.results,
                    selectedId: _selected?.id,
                    onSelected: (d) => setState(() => _selected = d),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 5.1.w,
          right: 5.1.w,
          bottom: 27.7.w,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOutCubic,
            child: _selected == null
                ? Container(
                    key: const ValueKey('hint'),
                    padding: EdgeInsets.symmetric(horizontal: 4.1.w, vertical: 3.w),
                    decoration: BoxDecoration(
                      color: context.cardSurface,
                      borderRadius: BorderRadius.circular(4.6.w),
                      border: Border.all(color: context.hairline),
                    ),
                    child: Text(
                      'Tap a pin to preview. Pinch to zoom.',
                      style: context.caption,
                      textAlign: TextAlign.center,
                    ),
                  )
                : DestinationTile(
                    key: ValueKey(_selected!.id),
                    destination: _selected!,
                    onTap: () => _open(_selected!),
                  ),
          ),
        ),
      ],
    );
  }

  Widget _listPanel(BuildContext context, ExploreController c) {
    if (c.results.isEmpty) {
      return SingleChildScrollView(
        child: EmptyState(
          icon: Icons.travel_explore_rounded,
          title: 'No places found',
          message: 'Try another name or clear the filters.',
          actionLabel: 'Clear filters',
          onAction: () {
            _search.clear();
            c.clearAll();
          },
        ),
      );
    }
    final showSuggested = c.query.isEmpty && !c.hasFilters && c.category == DestCategory.all;
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(6.2.w, 1.w, 6.2.w, 0),
            child: _savedShortcut(context),
          ),
        ),
        if (showSuggested) ...[
          const SliverToBoxAdapter(child: SectionHeader(title: 'Suggested for you')),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 76.8.w,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 6.2.w),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: c.suggested.length,
                separatorBuilder: (_, __) => SizedBox(width: 3.6.w),
                itemBuilder: (context, i) => SizedBox(
                  width: 61.5.w,
                  child: DestinationCard(
                    destination: c.suggested[i],
                    onTap: () => _open(c.suggested[i]),
                  ),
                ),
              ),
            ),
          ),
        ],
        SliverToBoxAdapter(
          child: SectionHeader(
            title: showSuggested ? 'All destinations' : 'Results',
            actionLabel: '${c.results.length} places',
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.fromLTRB(6.2.w, 0, 6.2.w, 6.5.w),
          sliver: SliverList.separated(
            itemCount: c.results.length,
            separatorBuilder: (_, __) => SizedBox(height: 3.w),
            itemBuilder: (context, i) => DestinationTile(
              destination: c.results[i],
              onTap: () => _open(c.results[i]),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<ExploreController>();
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(6.2.w, 4.1.w, 6.2.w, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Explore', style: context.h1),
                      SizedBox(height: 1.w),
                      Text('Find your next stop in Jordan', style: context.body),
                    ],
                  ),
                ),
                _toggle(context, c),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(6.2.w, 4.1.w, 6.2.w, 0),
            child: Row(
              children: [
                Expanded(
                  child: AppSearchField(controller: _search, onChanged: c.setQuery),
                ),
                SizedBox(width: 2.6.w),
                _filterButton(context, c),
              ],
            ),
          ),
          SizedBox(height: 3.7.w),
          SizedBox(
            height: 11.3.w,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 6.2.w),
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: DestCategory.values.length,
              separatorBuilder: (_, __) => SizedBox(width: 2.6.w),
              itemBuilder: (context, i) {
                final cat = DestCategory.values[i];
                return CategoryChip(
                  category: cat,
                  selected: cat == c.category,
                  onTap: () => c.setCategory(cat),
                );
              },
            ),
          ),
          SizedBox(height: 2.6.w),
          Expanded(
            child: c.loading
                ? const LoadingSkeleton()
                : AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: KeyedSubtree(
                      key: ValueKey(c.showMap),
                      child: c.showMap ? _mapPanel(context, c) : _listPanel(context, c),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
