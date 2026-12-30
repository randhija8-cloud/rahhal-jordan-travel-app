import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/core/theme/app_colors.dart';

/// Five stars. Read-only unless [onChanged] is provided.
class RatingStars extends StatelessWidget {
  const RatingStars({
    super.key,
    required this.value,
    this.size,
    this.onChanged,
  });

  final double value;
  final double? size;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    final size = this.size ?? 4.6.w;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final filled = value >= i + 1;
        final half = !filled && value > i + 0.25;
        final star = Icon(
          filled
              ? Icons.star_rounded
              : half
                  ? Icons.star_half_rounded
                  : Icons.star_outline_rounded,
          size: size,
          color: AppColors.gold,
        );
        if (onChanged == null) return star;
        return GestureDetector(
          onTap: () => onChanged!(i + 1.0),
          child: star,
        );
      }),
    );
  }
}
