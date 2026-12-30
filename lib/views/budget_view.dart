import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/currency_controller.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/trip_plan.dart';
import 'package:rahhal/widgets/app_page_scaffold.dart';
import 'package:rahhal/widgets/empty_state.dart';
import 'package:rahhal/widgets/number_stepper.dart';
import 'package:rahhal/widgets/progress_line.dart';
import 'package:rahhal/widgets/section_header.dart';
import 'package:rahhal/widgets/sort_chip.dart';
import 'package:rahhal/widgets/surface_card.dart';
import 'package:rahhal/widgets/trip_edit_sheet.dart';

/// Budget for the user's trip. It reads the same central [TripController] as
/// My Trip and Schedule, so changing style or travelers here changes it everywhere.
class BudgetView extends StatelessWidget {
  const BudgetView({super.key});

  @override
  Widget build(BuildContext context) {
    final trip = context.watch<TripController>();
    final currency = context.watch<CurrencyController>();
    final stops = trip.stops;

    if (stops.isEmpty) {
      return AppPageScaffold(
        title: 'Budget',
        children: [
          EmptyState(
            icon: Icons.payments_outlined,
            title: 'Nothing to budget yet',
            message: 'Add destinations to your trip to estimate the cost.',
            actionLabel: 'Explore places',
            onAction: () => AppNav.openTab(context, NavController.explore),
          ),
        ],
      );
    }

    final total = trip.estimatedTotal;
    final lines = trip.breakdown;

    return AppPageScaffold(
      title: 'Budget',
      children: [
        Container(
          padding: EdgeInsets.all(5.6.w),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg + 4),
            gradient: const LinearGradient(
              colors: [AppColors.terracotta, Color(0xFFB9573E)],
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
            ),
            boxShadow: AppShadows.soft(context.isDark),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Estimated total',
                style: TextStyle(
                    color: Colors.white70, fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 1.5.w),
              Text(
                Formatters.jd(total),
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 30.8.sp,
                    fontWeight: FontWeight.w800),
              ),
              SizedBox(height: 1.w),
              Text(
                "${Formatters.jd(trip.perPerson)} per person · about ${'${currency.toCurrency.symbol} ${Formatters.money(currency.fromJod(total.toDouble()))}'}",
                style: const TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        SizedBox(height: 4.5.w),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Travel style', style: context.caption),
              SizedBox(height: 2.1.w),
              Wrap(
                spacing: 2.1.w,
                runSpacing: 2.1.w,
                children: [
                  for (final s in TravelStyle.values)
                    SortChip(
                      label: s.label,
                      selected: trip.style == s,
                      onTap: () => trip.setStyle(s),
                    ),
                ],
              ),
              SizedBox(height: 4.5.w),
              Row(
                children: [
                  Expanded(child: Text('Travelers', style: context.title)),
                  NumberStepper(
                    value: trip.travelers,
                    onChanged: (v) => trip.changeTravelers(v - trip.travelers),
                  ),
                ],
              ),
              SizedBox(height: 2.1.w),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => TripEditSheet.show(context),
                  icon: Icon(Icons.tune_rounded, size: 13.8.sp),
                  label: const Text('Edit trip details'),
                ),
              ),
            ],
          ),
        ),
        SectionHeader(
          title: 'Where the money goes',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 3.w),
        ),
        SurfaceCard(
          child: Column(
            children: [
              for (final l in lines)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 2.1.w),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Text(l.label, style: context.title),
                          const Spacer(),
                          Text(Formatters.jd(l.amount), style: context.body),
                        ],
                      ),
                      SizedBox(height: 2.1.w),
                      ProgressLine(
                          value: l.share, color: AppColors.teal, height: 1.5.w),
                    ],
                  ),
                ),
            ],
          ),
        ),
        SectionHeader(
          title: 'By stop',
          padding: EdgeInsetsDirectional.fromSTEB(0, 6.1.w, 0, 3.w),
        ),
        for (final s in stops)
          SurfaceCard(
            margin: EdgeInsetsDirectional.only(bottom: 2.6.w),
            padding: EdgeInsets.all(3.6.w),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${s.destination.name} · ${s.days} ${s.days == 1 ? 'day' : 'days'}',
                    style: context.title,
                  ),
                ),
                Text(Formatters.jd(trip.stopCost(s)), style: context.body),
              ],
            ),
          ),
        SizedBox(height: 2.1.w),
        Text(
          'Estimates based on typical daily costs. Flights are not included.',
          style: context.caption,
        ),
      ],
    );
  }
}
