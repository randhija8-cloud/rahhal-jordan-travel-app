import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/page_forms.dart';
import 'package:rahhal/controllers/explore_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/sort_chip.dart';

/// Sheet with sort order, minimum rating and daily budget for Explore.
class FilterBottomSheet extends StatelessWidget {
  const FilterBottomSheet({super.key, required this.controller});

  final ExploreController controller;

  static Future<void> show(BuildContext context, ExploreController controller) {
    return Get.bottomSheet<void>(
      FilterBottomSheet(controller: controller),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }

  static const _ratings = [0.0, 4.0, 4.5, 4.8];
  static const _prices = <int?>[null, 50, 80, 120];

  Widget _label(BuildContext context, String text) => Padding(
        padding: EdgeInsets.only(top: 4.5.w, bottom: 2.6.w),
        child: Text(text, style: context.title),
      );

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FilterDraftController(controller),
      child: Consumer<FilterDraftController>(
        builder: (context, draft, _) => _content(context, draft),
      ),
    );
  }

  Widget _content(BuildContext context, FilterDraftController draft) {
    return Container(
      margin: EdgeInsets.all(3.1.w),
      padding: EdgeInsets.fromLTRB(6.2.w, 3.7.w, 6.2.w, 6.1.w),
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 11.3.w,
                  height: 1.3.w,
                  decoration: BoxDecoration(
                    color: context.hairline,
                    borderRadius: BorderRadius.circular(0.77.w),
                  ),
                ),
              ),
              SizedBox(height: 4.1.w),
              Row(
                children: [
                  Expanded(child: Text('Filters', style: context.h2)),
                  TextButton(
                    onPressed: draft.reset,
                    child: const Text('Reset'),
                  ),
                ],
              ),
              _label(context, 'Sort by'),
              Wrap(
                spacing: 2.1.w,
                runSpacing: 2.1.w,
                children: [
                  for (final s in ExploreSort.values)
                    SortChip(
                      label: s.label,
                      selected: s == draft.sort,
                      onTap: () => draft.setSort(s),
                    ),
                ],
              ),
              _label(context, 'Minimum rating'),
              Wrap(
                spacing: 2.1.w,
                runSpacing: 2.1.w,
                children: [
                  for (final r in _ratings)
                    SortChip(
                      label: r == 0 ? 'Any' : '$r+',
                      selected: r == draft.rating,
                      onTap: () => draft.setRating(r),
                    ),
                ],
              ),
              _label(context, 'Daily budget'),
              Wrap(
                spacing: 2.1.w,
                runSpacing: 2.1.w,
                children: [
                  for (final p in _prices)
                    SortChip(
                      label: p == null
                          ? 'Any'
                          : 'Up to ${Formatters.jd(p)}',
                      selected: p == draft.price,
                      onTap: () => draft.setPrice(p),
                    ),
                ],
              ),
              SizedBox(height: 6.7.w),
              PrimaryActionButton(
                label: 'Show results',
                icon: Icons.check_rounded,
                height: 13.4.w,
                onPressed: () {
                  controller.apply(sort: draft.sort, minRating: draft.rating, maxPrice: draft.price);
                  Get.back();
                },
              ),
              SizedBox(height: 1.w),
              Text(
                'Filters never delete anything, they only narrow the list.',
                style: context.caption.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
