import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:rahhal/core/theme/app_theme.dart';

/// Round icon button. [glass] renders it translucent for use over imagery.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size,
    this.glass = false,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final double? size;
  final bool glass;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final size = this.size ?? 11.3.w;
    final bg = glass ? Colors.black.withValues(alpha: 0.28) : context.cardSurface;
    final fg = glass ? Colors.white : context.textPrimary;

    final button = GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          shape: BoxShape.circle,
          border: glass ? null : Border.all(color: context.hairline),
        ),
        child: Icon(icon, size: size * 0.48, color: fg),
      ),
    );

    final label = tooltip;
    return label == null ? button : Tooltip(message: label, child: button);
  }
}
