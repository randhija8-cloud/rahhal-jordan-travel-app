import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/seasons_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/destination_tile.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/surface_card.dart';

class SeasonsView extends StatelessWidget {
  const SeasonsView({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.watch<HomeController>().all;
    final c = context.watch<SeasonsController>();
    final best = c.bestFor(all);
    final counts = [for (var m = 1; m <= 12; m++) c.countFor(all, m)];
    final maxCount = counts.fold<int>(1, (m, v) => v > m ? v : m);

    return AppPageScaffold(
      title: 'Best seasons',
      children: [
        Text('Pick a month to see where Jordan shines.', style: context.body),
        SizedBox(height: 4.1.w),
        SurfaceCard(
          padding: EdgeInsetsDirectional.fromSTEB(3.6.w, 4.5.w, 3.6.w, 3.w),
          child: SizedBox(
            height: 38.5.w,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var m = 1; m <= 12; m++)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => c.select(m),
                      behavior: HitTestBehavior.opaque,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text('${counts[m - 1]}', style: context.caption),
                          SizedBox(height: 1.w),
                          Container(
                            height: 2.2.w + 20.6.w * counts[m - 1] / maxCount,
                            margin: EdgeInsetsDirectional.symmetric(horizontal: 0.77.w),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(2.1.w),
                              color: m == c.month
                                  ? AppColors.terracotta
                                  : AppColors.terracotta.withValues(alpha: 0.28),
                            ),
                          ),
                          SizedBox(height: 1.5.w),
                          Text(
                            Formatters.monthNames[m - 1].substring(0, 1),
                            style: TextStyle(
                              fontSize: 8.5.sp,
                              fontWeight: m == c.month ? FontWeight.w800 : FontWeight.w600,
                              color: m == c.month
                                  ? AppColors.terracotta
                                  : context.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SectionHeader(
          title: 'Best in ${Formatters.monthNames[c.month - 1]}',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 3.w),
        ),
        if (best.isEmpty)
          const EmptyState(
            icon: Icons.calendar_today_rounded,
            title: 'Quiet month',
            message: 'No destination is at its peak now. Try a nearby month.',
          )
        else
          for (final d in best)
            Padding(
              padding: EdgeInsetsDirectional.only(bottom: 3.w),
              child: DestinationTile(
                destination: d,
                onTap: () => Get.toNamed(AppRoutes.details, arguments: d, id: AppRoutes.navId),
              ),
            ),
      ],
    );
  }
}
