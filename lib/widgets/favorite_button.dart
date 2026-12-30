import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:rahhal/controllers/favorites_controller.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/models/destination.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({
    super.key,
    required this.destination,
    this.size,
  });

  final Destination destination;
  final double? size;

  @override
  Widget build(BuildContext context) {
    final size = this.size ?? 10.3.w;
    return Consumer<FavoritesController>(
      builder: (context, favorites, _) {
        final isFav = favorites.isFavorite(destination.id);
        return GestureDetector(
          onTap: () {
            HapticFeedback.lightImpact();
            favorites.toggle(destination);
          },
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withValues(alpha: 0.28),
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                key: ValueKey(isFav),
                size: size * 0.5,
                color: isFav ? AppColors.heart : Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}
