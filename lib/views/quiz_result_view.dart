import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/quiz_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/primary_action_button.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/destination_image.dart';
import 'package:rahhal/widgets/surface_card.dart';

class QuizResultView extends StatelessWidget {
  const QuizResultView({super.key});

  @override
  Widget build(BuildContext context) {
    final all = context.watch<HomeController>().all;
    final results = context.watch<QuizController>().results(all);

    if (results.isEmpty) {
      return AppPageScaffold(
        title: 'Your match',
        children: [
          Text('Destinations are still loading. Please try again.', style: context.body),
        ],
      );
    }

    final top = results.first;
    final rest = results.skip(1).toList();

    return AppPageScaffold(
      title: 'Your match',
      bottom: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(6.2.w, 2.1.w, 6.2.w, 4.1.w),
        child: Row(
          children: [
            Expanded(
              child: PrimaryActionButton(
                label: 'Retake',
                outlined: true,
                onPressed: () {
                  context.read<QuizController>().restart();
                  Get.offNamed(AppRoutes.quiz, id: AppRoutes.navId);
                },
              ),
            ),
            SizedBox(width: 3.1.w),
            Expanded(
              flex: 2,
              child: PrimaryActionButton(
                label: 'Add to My Trip',
                icon: Icons.add_road_rounded,
                onPressed: () {
                  final added = context.read<TripController>().add(top.destination);
                  AppSnack.show(
                    context,
                    added
                        ? '${top.destination.name} added to My Trip'
                        : 'Already in My Trip',
                    icon: Icons.check_circle_rounded,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      children: [
        GestureDetector(
          onTap: () => Get.toNamed(AppRoutes.details, arguments: top.destination, id: AppRoutes.navId),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xl),
            child: SizedBox(
              height: 61.5.w,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DestinationImage(destination: top.destination),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.transparent, Color(0xCC000000)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(5.1.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${top.percent}% match',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          top.destination.name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23.1.sp,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          top.destination.tagline,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 6.1.w),
        Text('Other matches', style: context.h2),
        SizedBox(height: 3.w),
        for (final r in rest)
          SurfaceCard(
            margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
            padding: EdgeInsets.all(3.6.w),
            onTap: () => Get.toNamed(AppRoutes.details, arguments: r.destination, id: AppRoutes.navId),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.destination.name, style: context.title),
                      SizedBox(height: 2.1.w),
                      ProgressLine(
                        value: r.percent / 100,
                        color: AppColors.terracotta,
                        height: 1.5.w,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 3.6.w),
                Text('${r.percent}%', style: context.title),
              ],
            ),
          ),
      ],
    );
  }
}
