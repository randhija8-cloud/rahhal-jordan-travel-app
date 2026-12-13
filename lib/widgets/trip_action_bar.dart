import 'package:sizer/sizer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/nav_controller.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/routes/app_nav.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/core/utils/formatters.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_snack.dart';
import 'package:rahhal/widgets/primary_action_button.dart';

/// Fixed bar on the details page. One clear action: add to My Trip, or when
/// the place is already there, go and view the trip.
class TripActionBar extends StatelessWidget {
  const TripActionBar({super.key, required this.destination});

  final Destination destination;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(
        6.2.w,
        3.7.w,
        6.2.w,
        14 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: context.cardSurface,
        border: Border(top: BorderSide(color: context.hairline)),
        boxShadow: AppShadows.soft(context.isDark),
      ),
      child: Consumer<TripController>(
        builder: (context, trip, _) {
          final inTrip = trip.contains(destination.id);
          return Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (inTrip)
                    Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            size: 12.3.sp, color: AppColors.teal),
                        SizedBox(width: 1.w),
                        Text('Added to My Trip',
                            style: context.caption.copyWith(
                                color: AppColors.teal,
                                fontWeight: FontWeight.w800)),
                      ],
                    )
                  else
                    Text('Daily budget', style: context.caption),
                  SizedBox(height: 0.5.w),
                  Text(Formatters.jd(destination.pricePerDay), style: context.h2),
                ],
              ),
              SizedBox(width: 5.1.w),
              Expanded(
                child: PrimaryActionButton(
                  label: inTrip ? 'View My Trip' : 'Add to My Trip',
                  icon: inTrip ? Icons.luggage_rounded : Icons.add_rounded,
                  onPressed: () {
                    if (inTrip) {
                      AppNav.openTab(context, NavController.trip);
                    } else {
                      trip.add(destination);
                      AppSnack.show(
                        context,
                        '${destination.name} added to My Trip',
                        icon: Icons.luggage_rounded,
                      );
                    }
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
