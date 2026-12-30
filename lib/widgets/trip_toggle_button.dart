import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/trip_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/destination.dart';
import 'package:rahhal/widgets/app_snack.dart';

/// Small round button that adds a destination to My Trip.
/// Once added it turns into a check mark.
class TripToggleButton extends StatelessWidget {
  const TripToggleButton({
    super.key,
    required this.destination,
    this.size,
    this.onDark = true,
  });

  final Destination destination;
  final double? size;

  /// True when drawn over a photo (translucent), false on a plain surface.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final size = this.size ?? 9.7.w;
    return Consumer<TripController>(
      builder: (context, trip, _) {
        final added = trip.contains(destination.id);
        final bg = added
            ? AppColors.teal
            : (onDark
                ? Colors.black.withValues(alpha: 0.28)
                : AppColors.terracotta.withValues(alpha: 0.14));
        final fg = added
            ? Colors.white
            : (onDark ? Colors.white : AppColors.terracotta);
        return Tooltip(
          message: added ? 'Added to My Trip' : 'Add to My Trip',
          child: GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              if (added) {
                AppSnack.show(
                  context,
                  'Already in My Trip',
                  icon: Icons.check_circle_rounded,
                );
              } else {
                trip.add(destination);
                AppSnack.show(
                  context,
                  '${destination.name} added to My Trip',
                  icon: Icons.luggage_rounded,
                );
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: size,
              height: size,
              decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
              child: Icon(
                added ? Icons.check_rounded : Icons.add_road_rounded,
                size: size * 0.5,
                color: fg,
              ),
            ),
          ),
        );
      },
    );
  }
}
