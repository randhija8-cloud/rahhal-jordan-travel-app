import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/compare_controller.dart';
import 'package:rahhal/controllers/home_controller.dart';
import 'package:rahhal/controllers/quiz_controller.dart';
import 'package:rahhal/controllers/weather_controller.dart';
import 'package:rahhal/core/routes/app_routes.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/tool_card.dart';

class ToolkitView extends StatelessWidget {
  const ToolkitView({super.key});

  @override
  Widget build(BuildContext context) {
    void go(String route) => Get.toNamed(route, id: AppRoutes.navId);

    // Pages that show shared data get it ready before they open.
    void openWeather() {
      final all = context.read<HomeController>().all;
      final weather = context.read<WeatherController>();
      if (weather.destination == null && all.isNotEmpty) weather.load(all.first);
      go(AppRoutes.weather);
    }

    void openCompare() {
      context.read<CompareController>().seed(context.read<HomeController>().all);
      go(AppRoutes.compare);
    }

    void openQuiz() {
      context.read<QuizController>().restart();
      go(AppRoutes.quiz);
    }

    final tools = <ToolCard>[
      ToolCard(
        icon: Icons.wb_sunny_rounded,
        title: 'Weather',
        subtitle: '7-day forecast',
        color: AppColors.gold,
        onTap: openWeather,
      ),
      ToolCard(
        icon: Icons.currency_exchange_rounded,
        title: 'Currency',
        subtitle: 'Convert prices',
        color: AppColors.teal,
        onTap: () => go(AppRoutes.currency),
      ),
      ToolCard(
        icon: Icons.translate_rounded,
        title: 'Phrasebook',
        subtitle: 'Arabic essentials',
        color: AppColors.terracotta,
        onTap: () => go(AppRoutes.phrasebook),
      ),
      ToolCard(
        icon: Icons.menu_book_rounded,
        title: 'Travel guide',
        subtitle: 'Tips and etiquette',
        color: const Color(0xFF7C6BD6),
        onTap: () => go(AppRoutes.guide),
      ),
      ToolCard(
        icon: Icons.calendar_month_rounded,
        title: 'Best seasons',
        subtitle: 'When to go',
        color: AppColors.teal,
        onTap: () => go(AppRoutes.seasons),
      ),
      ToolCard(
        icon: Icons.compare_arrows_rounded,
        title: 'Compare',
        subtitle: 'Side by side',
        color: AppColors.heart,
        onTap: openCompare,
      ),
      ToolCard(
        icon: Icons.quiz_rounded,
        title: 'Travel quiz',
        subtitle: 'Find your match',
        color: AppColors.gold,
        onTap: openQuiz,
      ),
    ];

    return AppPageScaffold(
      title: 'Toolkit',
      children: [
        GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 3.6.w,
          crossAxisSpacing: 3.6.w,
          childAspectRatio: 1.05,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: tools,
        ),
      ],
    );
  }
}
