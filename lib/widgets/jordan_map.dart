import 'package:flutter/material.dart';
import 'package:rahhal/core/theme/app_colors.dart';
import 'package:rahhal/core/theme/app_theme.dart';
import 'package:rahhal/models/destination.dart';

/// Maps latitude / longitude to a unit square for the stylised map.
class MapProjection {
  MapProjection._();

  static const double minLon = 34.7;
  static const double maxLon = 39.5;
  static const double minLat = 29.0;
  static const double maxLat = 33.6;

  /// Width / height that keeps Jordan roughly the right shape.
  static const double aspect = 0.9;

  static Offset project(double lat, double lon, Size size) {
    final x = (lon - minLon) / (maxLon - minLon);
    final y = (maxLat - lat) / (maxLat - minLat);
    return Offset(x * size.width, y * size.height);
  }
}

/// Interactive stylised map of Jordan with a tappable pin per destination.
class JordanMap extends StatelessWidget {
  const JordanMap({
    super.key,
    required this.destinations,
    required this.selectedId,
    required this.onSelected,
  });

  final List<Destination> destinations;
  final String? selectedId;
  final ValueChanged<Destination> onSelected;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: MapProjection.aspect,
      child: LayoutBuilder(
        builder: (context, box) {
          final size = Size(box.maxWidth, box.maxHeight);
          return Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(painter: _JordanPainter(isDark: context.isDark)),
              ),
              for (final d in destinations)
                _positionedPin(d, size, d.id == selectedId),
            ],
          );
        },
      ),
    );
  }

  Widget _positionedPin(Destination d, Size size, bool selected) {
    final at = MapProjection.project(d.lat, d.lon, size);
    const pinBox = 120.0;
    return Positioned(
      left: at.dx - pinBox / 2,
      top: at.dy - 22,
      width: pinBox,
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => onSelected(d),
        child: _MapPin(destination: d, selected: selected),
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({required this.destination, required this.selected});

  final Destination destination;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = destination.category.color;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          width: selected ? 44 : 34,
          height: selected ? 44 : 34,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 3),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: selected ? 0.6 : 0.35),
                blurRadius: selected ? 18 : 8,
                spreadRadius: selected ? 4 : 0,
              ),
            ],
          ),
          child: Icon(
            destination.category.icon,
            color: Colors.white,
            size: selected ? 22 : 17,
          ),
        ),
        const SizedBox(height: 4),
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 250),
          style: TextStyle(
            fontSize: selected ? 13 : 11.5,
            fontWeight: FontWeight.w800,
            color: context.textPrimary,
          ),
          child: Text(destination.name, textAlign: TextAlign.center),
        ),
      ],
    );
  }
}

class _JordanPainter extends CustomPainter {
  _JordanPainter({required this.isDark});

  final bool isDark;

  /// Simplified outline as (longitude, latitude) pairs.
  static const List<(double, double)> _outline = [
    (34.96, 29.50),
    (35.15, 30.30),
    (35.40, 30.85),
    (35.47, 31.35),
    (35.55, 31.75),
    (35.55, 32.20),
    (35.60, 32.60),
    (35.80, 32.72),
    (36.30, 32.45),
    (37.10, 32.35),
    (37.90, 33.00),
    (38.80, 33.37),
    (39.20, 32.35),
    (38.95, 32.00),
    (38.00, 31.20),
    (37.50, 30.40),
    (37.00, 29.97),
    (36.50, 29.50),
    (36.07, 29.19),
    (35.60, 29.35),
    (35.20, 29.35),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path();
    for (var i = 0; i < _outline.length; i++) {
      final p = MapProjection.project(_outline[i].$2, _outline[i].$1, size);
      if (i == 0) {
        path.moveTo(p.dx, p.dy);
      } else {
        path.lineTo(p.dx, p.dy);
      }
    }
    path.close();

    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.25), 12, true);
    canvas.drawPath(
      path,
      Paint()
        ..color = isDark
            ? AppColors.nightSurface
            : Colors.white.withValues(alpha: 0.9),
    );

    canvas.save();
    canvas.clipPath(path);
    final dot = Paint()..color = AppColors.terracotta.withValues(alpha: 0.18);
    for (double y = 6; y < size.height; y += 14) {
      for (double x = 6; x < size.width; x += 14) {
        canvas.drawCircle(Offset(x, y), 1.4, dot);
      }
    }
    final seaCenter = MapProjection.project(31.45, 35.5, size);
    canvas.drawOval(
      Rect.fromCenter(center: seaCenter, width: 10, height: 34),
      Paint()..color = AppColors.teal.withValues(alpha: 0.55),
    );
    canvas.restore();

    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeJoin = StrokeJoin.round
        ..color = AppColors.terracotta,
    );

    final sea = MapProjection.project(30.0, 34.75, size);
    final tp = TextPainter(
      text: TextSpan(
        text: 'Red Sea',
        style: TextStyle(
          fontSize: 10,
          fontStyle: FontStyle.italic,
          color: AppColors.teal.withValues(alpha: 0.9),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, sea - Offset(tp.width / 2, 0));
  }

  @override
  bool shouldRepaint(_JordanPainter old) => old.isDark != isDark;
}
