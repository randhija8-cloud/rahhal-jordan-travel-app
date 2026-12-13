import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:rahhal/models/destination.dart';

/// Hand-painted landscape for each destination. Drawn with [CustomPainter],
/// so the app needs no image assets and works offline.
class SceneArt extends StatefulWidget {
  const SceneArt({
    super.key,
    required this.type,
    this.animate = false,
    this.borderRadius = BorderRadius.zero,
  });

  final SceneType type;
  final bool animate;
  final BorderRadius borderRadius;

  @override
  State<SceneArt> createState() => _SceneArtState();
}

class _SceneArtState extends State<SceneArt>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;

  @override
  void initState() {
    super.initState();
    if (widget.animate) {
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(seconds: 12),
      )..repeat();
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    final Widget canvas = controller == null
        ? CustomPaint(painter: ScenePainter(widget.type, 0))
        : AnimatedBuilder(
            animation: controller,
            builder: (_, __) => CustomPaint(
              painter: ScenePainter(widget.type, controller.value),
            ),
          );

    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: RepaintBoundary(child: SizedBox.expand(child: canvas)),
    );
  }
}

class _Palette {
  const _Palette(this.skyTop, this.skyBottom, this.sun, this.layers);

  final Color skyTop;
  final Color skyBottom;
  final Color sun;
  final List<Color> layers;
}

_Palette _paletteFor(SceneType type) => switch (type) {
      SceneType.petra => const _Palette(
          Color(0xFF5B3A5E),
          Color(0xFFF2A07B),
          Color(0xFFFFD39A),
          [
            Color(0xFFB5645A),
            Color(0xFF9C4A45),
            Color(0xFF7A3636),
            Color(0xFF4F2328),
          ],
        ),
      SceneType.desert => const _Palette(
          Color(0xFF2D1B4E),
          Color(0xFFFF9E5E),
          Color(0xFFFFE0A3),
          [
            Color(0xFFD9825B),
            Color(0xFFBF6445),
            Color(0xFF9A4A35),
            Color(0xFF6B3128),
          ],
        ),
      SceneType.deadSea => const _Palette(
          Color(0xFF1E5F8C),
          Color(0xFFCDEBF0),
          Color(0xFFFFF3C4),
          [Color(0xFFB59C86), Color(0xFF9A8269)],
        ),
      SceneType.jerash => const _Palette(
          Color(0xFF4C6FA8),
          Color(0xFFFFD9A0),
          Color(0xFFFFF0C2),
          [
            Color(0xFFD8B98A),
            Color(0xFFC09A68),
            Color(0xFFA17B4C),
            Color(0xFF7A5A36),
          ],
        ),
      SceneType.castle => const _Palette(
          Color(0xFF2F6B6B),
          Color(0xFFCFE8C5),
          Color(0xFFFFF6CF),
          [
            Color(0xFF7FB48A),
            Color(0xFF4F9168),
            Color(0xFF2F6E4E),
            Color(0xFF1D4A38),
          ],
        ),
      SceneType.city => const _Palette(
          Color(0xFF1C1B3A),
          Color(0xFFE98A8A),
          Color(0xFFFFC9A8),
          [
            Color(0xFF8A6A7A),
            Color(0xFF5E4863),
            Color(0xFF3A2D4A),
            Color(0xFF241B33),
          ],
        ),
      SceneType.coast => const _Palette(
          Color(0xFF1F88B8),
          Color(0xFFBDEFF2),
          Color(0xFFFFF3B0),
          [Color(0xFF8E7B6A), Color(0xFF6F6155)],
        ),
    };

class ScenePainter extends CustomPainter {
  ScenePainter(this.type, this.t);

  final SceneType type;

  /// Animation progress in [0, 1). Zero means a still image.
  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = _paletteFor(type);
    final rnd = math.Random(type.index * 31 + 7);
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [p.skyTop, p.skyBottom],
        ).createShader(rect),
    );

    if (type == SceneType.petra ||
        type == SceneType.desert ||
        type == SceneType.city) {
      _stars(canvas, size, rnd);
    }

    final sun = Offset(w * 0.7 + math.sin(t * 2 * math.pi) * w * 0.02, h * 0.3);
    canvas.drawCircle(
      sun,
      w * 0.5,
      Paint()
        ..shader = RadialGradient(
          colors: [
            p.sun.withValues(alpha: 0.55),
            p.sun.withValues(alpha: 0),
          ],
        ).createShader(Rect.fromCircle(center: sun, radius: w * 0.5)),
    );
    canvas.drawCircle(sun, w * 0.085, Paint()..color = p.sun);

    switch (type) {
      case SceneType.petra:
        _petra(canvas, size, p);
      case SceneType.desert:
        _desert(canvas, size, p);
      case SceneType.deadSea:
        _deadSea(canvas, size, p, rnd, sun.dx);
      case SceneType.jerash:
        _jerash(canvas, size, p);
      case SceneType.castle:
        _castle(canvas, size, p, rnd);
      case SceneType.city:
        _city(canvas, size, p, rnd);
      case SceneType.coast:
        _coast(canvas, size, p);
    }
  }

  // ---------------------------------------------------------------- helpers

  void _stars(Canvas canvas, Size s, math.Random rnd) {
    final paint = Paint();
    for (var i = 0; i < 36; i++) {
      final x = rnd.nextDouble() * s.width;
      final y = rnd.nextDouble() * s.height * 0.45;
      final r = rnd.nextDouble() * 1.2 + 0.4;
      final phase = rnd.nextDouble();
      final twinkle = 0.35 + 0.65 * (0.5 + 0.5 * math.sin(2 * math.pi * (t + phase)));
      paint.color = Colors.white.withValues(alpha: twinkle * 0.8);
      canvas.drawCircle(Offset(x, y), r, paint);
    }
  }

  void _ridge(
    Canvas c,
    Size s, {
    required double base,
    required double amp,
    required double freq,
    required double phase,
    required Color color,
  }) {
    final path = Path()..moveTo(0, s.height);
    for (double x = 0; x <= s.width; x += 3) {
      final n = x / s.width;
      final y = s.height * base +
          math.sin(n * freq * 2 * math.pi + phase) * amp * s.height +
          math.sin(n * freq * 5.1 + phase * 1.7) * amp * s.height * 0.35;
      path.lineTo(x, y);
    }
    path
      ..lineTo(s.width, s.height)
      ..close();
    c.drawPath(path, Paint()..color = color);
  }

  void _waves(Canvas c, Size s, double top, int rows) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..color = Colors.white.withValues(alpha: 0.28);
    for (var i = 0; i < rows; i++) {
      final y = top + s.height * 0.055 * (i + 1);
      final path = Path()..moveTo(0, y);
      for (double x = 0; x <= s.width; x += 4) {
        path.lineTo(
          x,
          y + math.sin((x / s.width) * 14 + i + t * 2 * math.pi) * 2.2,
        );
      }
      c.drawPath(path, paint);
    }
  }

  // ----------------------------------------------------------------- scenes

  void _petra(Canvas c, Size s, _Palette p) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.58, amp: 0.05, freq: 2.2, phase: 1.0, color: p.layers[0]);
    _ridge(c, s, base: 0.66, amp: 0.06, freq: 1.6, phase: 2.4, color: p.layers[1]);

    final fw = w * 0.34;
    final fh = h * 0.44;
    final left = w * 0.5 - fw / 2;
    final bottom = h * 0.88;
    final top = bottom - fh;
    final face = Paint()..color = const Color(0xFFE3A08A);
    final shade = Paint()..color = const Color(0xFFB8705E);

    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(left, top, fw, fh),
        Radius.circular(fw * 0.03),
      ),
      face,
    );
    c.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.5 - fw * 0.17, top - fh * 0.2, fw * 0.34, fh * 0.28),
        Radius.circular(fw * 0.17),
      ),
      face,
    );
    final pediment = Path()
      ..moveTo(left - fw * 0.02, top + fh * 0.34)
      ..lineTo(w * 0.5, top + fh * 0.18)
      ..lineTo(left + fw * 1.02, top + fh * 0.34)
      ..close();
    c.drawPath(pediment, shade);
    for (var i = 0; i < 4; i++) {
      final cx = left + fw * (0.14 + i * 0.24);
      c.drawRect(
        Rect.fromLTWH(cx - fw * 0.025, top + fh * 0.38, fw * 0.05, fh * 0.62),
        shade,
      );
    }
    final door = Path()
      ..moveTo(w * 0.5 - fw * 0.09, bottom)
      ..lineTo(w * 0.5 - fw * 0.09, bottom - fh * 0.28)
      ..arcToPoint(
        Offset(w * 0.5 + fw * 0.09, bottom - fh * 0.28),
        radius: Radius.circular(fw * 0.09),
      )
      ..lineTo(w * 0.5 + fw * 0.09, bottom)
      ..close();
    c.drawPath(door, Paint()..color = const Color(0xFF3B1E24));

    final cliffPaint = Paint()..color = p.layers[3];
    final leftCliff = Path()
      ..moveTo(0, h * 0.2)
      ..lineTo(w * 0.14, h * 0.32)
      ..lineTo(w * 0.1, h * 0.5)
      ..lineTo(w * 0.24, h * 0.62)
      ..lineTo(w * 0.2, h)
      ..lineTo(0, h)
      ..close();
    final rightCliff = Path()
      ..moveTo(w, h * 0.16)
      ..lineTo(w * 0.86, h * 0.3)
      ..lineTo(w * 0.9, h * 0.48)
      ..lineTo(w * 0.77, h * 0.6)
      ..lineTo(w * 0.8, h)
      ..lineTo(w, h)
      ..close();
    c.drawPath(leftCliff, cliffPaint);
    c.drawPath(rightCliff, cliffPaint);
    _ridge(c, s, base: 0.92, amp: 0.012, freq: 2, phase: 0.5, color: p.layers[3]);
  }

  void _mesa(Canvas c, Size s, double x, double width, double height, Color color) {
    final base = s.height * 0.68;
    final path = Path()
      ..moveTo(x, base)
      ..lineTo(x + width * 0.06, base - height)
      ..lineTo(x + width * 0.94, base - height)
      ..lineTo(x + width, base)
      ..close();
    c.drawPath(path, Paint()..color = color);
  }

  void _desert(Canvas c, Size s, _Palette p) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.62, amp: 0.03, freq: 3, phase: 0.4, color: p.layers[0]);
    _mesa(c, s, w * 0.06, w * 0.26, h * 0.2, p.layers[1]);
    _mesa(c, s, w * 0.46, w * 0.32, h * 0.3, p.layers[1]);
    _mesa(c, s, w * 0.8, w * 0.22, h * 0.14, p.layers[1]);
    _ridge(c, s, base: 0.72, amp: 0.05, freq: 1.4, phase: 2.0, color: p.layers[2]);
    _ridge(c, s, base: 0.84, amp: 0.06, freq: 1.1, phase: 4.0, color: p.layers[3]);
  }

  void _deadSea(Canvas c, Size s, _Palette p, math.Random rnd, double sunX) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.5, amp: 0.04, freq: 2.5, phase: 0.8, color: p.layers[0]);
    _ridge(c, s, base: 0.56, amp: 0.03, freq: 3.5, phase: 2.1, color: p.layers[1]);

    final waterTop = h * 0.6;
    final waterRect = Rect.fromLTRB(0, waterTop, w, h);
    c.drawRect(
      waterRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF4FB3BF), Color(0xFF1E7F95)],
        ).createShader(waterRect),
    );
    for (var i = 0; i < 9; i++) {
      final rw = w * 0.14 * (1 - i * 0.09);
      c.drawRect(
        Rect.fromCenter(
          center: Offset(sunX, waterTop + h * 0.03 + i * h * 0.04),
          width: rw,
          height: 2.2,
        ),
        Paint()..color = p.sun.withValues(alpha: 0.55 - i * 0.05),
      );
    }
    _waves(c, s, waterTop, 5);
    _ridge(c, s, base: 0.94, amp: 0.012, freq: 2, phase: 1.2, color: const Color(0xFFEAD9C0));

    final salt = Paint()..color = Colors.white.withValues(alpha: 0.9);
    for (var i = 0; i < 7; i++) {
      final x = rnd.nextDouble() * w * 0.55;
      final y = h * (0.9 + rnd.nextDouble() * 0.07);
      final r = w * (0.012 + rnd.nextDouble() * 0.014);
      final d = Path()
        ..moveTo(x, y - r)
        ..lineTo(x + r, y)
        ..lineTo(x, y + r * 0.7)
        ..lineTo(x - r, y)
        ..close();
      c.drawPath(d, salt);
    }
  }

  void _jerash(Canvas c, Size s, _Palette p) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.6, amp: 0.04, freq: 2, phase: 0.3, color: p.layers[0]);
    _ridge(c, s, base: 0.7, amp: 0.03, freq: 2.8, phase: 1.5, color: p.layers[1]);
    _ridge(c, s, base: 0.84, amp: 0.012, freq: 2, phase: 0.8, color: p.layers[3]);

    final xs = [for (var i = 0; i < 7; i++) w * (0.12 + i * 0.126)];
    for (var i = 0; i < xs.length; i++) {
      final broken = i == 2 || i == 5;
      final top = broken ? h * 0.58 : h * 0.44;
      c.drawRect(
        Rect.fromLTRB(xs[i] - w * 0.022, top, xs[i] + w * 0.022, h * 0.86),
        Paint()..color = p.layers[2],
      );
      c.drawRect(
        Rect.fromLTRB(xs[i] - w * 0.005, top, xs[i] + w * 0.004, h * 0.86),
        Paint()..color = p.layers[1].withValues(alpha: 0.7),
      );
      if (!broken) {
        c.drawRect(
          Rect.fromLTRB(xs[i] - w * 0.034, top - h * 0.018, xs[i] + w * 0.034, top),
          Paint()..color = p.layers[3],
        );
      }
    }
    for (final pair in [(0, 1), (3, 4)]) {
      c.drawRect(
        Rect.fromLTRB(
          xs[pair.$1] - w * 0.034,
          h * 0.44 - h * 0.05,
          xs[pair.$2] + w * 0.034,
          h * 0.44 - h * 0.018,
        ),
        Paint()..color = p.layers[3],
      );
    }
    _ridge(c, s, base: 0.92, amp: 0.012, freq: 3, phase: 2.0, color: p.layers[3]);
  }

  void _castle(Canvas c, Size s, _Palette p, math.Random rnd) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.5, amp: 0.04, freq: 2, phase: 0.5, color: p.layers[0]);
    _ridge(c, s, base: 0.6, amp: 0.05, freq: 1.5, phase: 2.0, color: p.layers[1]);

    final stone = Paint()..color = const Color(0xFFD2C09E);
    final stoneShade = Paint()..color = const Color(0xFFA8977A);
    final body = Rect.fromLTWH(w * 0.36, h * 0.42, w * 0.34, h * 0.2);
    c.drawRect(body, stone);
    for (final tx in [w * 0.34, w * 0.5, w * 0.68]) {
      c.drawRect(Rect.fromLTWH(tx, h * 0.34, w * 0.05, h * 0.28), stoneShade);
    }
    for (var i = 0; i < 10; i++) {
      c.drawRect(
        Rect.fromLTWH(w * 0.36 + i * w * 0.034, h * 0.4, w * 0.018, h * 0.02),
        stone,
      );
    }
    final door = Path()
      ..moveTo(w * 0.49, h * 0.62)
      ..lineTo(w * 0.49, h * 0.55)
      ..arcToPoint(Offset(w * 0.57, h * 0.55), radius: Radius.circular(w * 0.04))
      ..lineTo(w * 0.57, h * 0.62)
      ..close();
    c.drawPath(door, Paint()..color = const Color(0xFF3C3226));

    _ridge(c, s, base: 0.72, amp: 0.04, freq: 1.8, phase: 3.0, color: p.layers[2]);
    for (var i = 0; i < 12; i++) {
      final x = rnd.nextDouble() * w;
      final y = h * (0.78 + rnd.nextDouble() * 0.1);
      final r = w * (0.025 + rnd.nextDouble() * 0.02);
      c.drawRect(
        Rect.fromLTWH(x - 1.5, y, 3, r * 1.2),
        Paint()..color = const Color(0xFF3C2A1E),
      );
      c.drawCircle(Offset(x, y), r, Paint()..color = p.layers[3]);
    }
    _ridge(c, s, base: 0.9, amp: 0.02, freq: 2.4, phase: 1.0, color: p.layers[3]);
  }

  void _city(Canvas c, Size s, _Palette p, math.Random rnd) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.55, amp: 0.04, freq: 2, phase: 0.2, color: p.layers[0]);

    final windows = Paint()..color = const Color(0xFFFFD27A).withValues(alpha: 0.65);
    void row(double baseY, Color color, double minH, double varH, double lit) {
      double x = 0;
      while (x < w) {
        final bw = w * (0.05 + rnd.nextDouble() * 0.05);
        final bh = h * (minH + rnd.nextDouble() * varH);
        c.drawRect(Rect.fromLTWH(x, baseY - bh, bw, bh), Paint()..color = color);
        for (double wy = baseY - bh + 8; wy < baseY - 6; wy += 9) {
          for (double wx = x + 4; wx < x + bw - 5; wx += 7) {
            if (rnd.nextDouble() < lit) c.drawRect(Rect.fromLTWH(wx, wy, 3, 4), windows);
          }
        }
        x += bw + w * 0.004;
      }
    }

    row(h * 0.74, p.layers[1], 0.12, 0.2, 0.35);
    c.drawRect(
      Rect.fromLTWH(w * 0.3, h * 0.34, w * 0.014, h * 0.4),
      Paint()..color = p.layers[2],
    );
    final cap = Path()
      ..moveTo(w * 0.3 - 2, h * 0.34)
      ..lineTo(w * 0.307, h * 0.3)
      ..lineTo(w * 0.314 + 2, h * 0.34)
      ..close();
    c.drawPath(cap, Paint()..color = p.layers[2]);
    row(h * 0.9, p.layers[3], 0.1, 0.16, 0.2);
    c.drawRect(
      Rect.fromLTWH(0, h * 0.9, w, h * 0.1),
      Paint()..color = p.layers[3],
    );
  }

  void _coast(Canvas c, Size s, _Palette p) {
    final w = s.width;
    final h = s.height;
    _ridge(c, s, base: 0.5, amp: 0.05, freq: 2, phase: 0.6, color: p.layers[0]);
    _ridge(c, s, base: 0.55, amp: 0.03, freq: 3, phase: 2.2, color: p.layers[1]);

    final seaTop = h * 0.58;
    final seaRect = Rect.fromLTRB(0, seaTop, w, h);
    c.drawRect(
      seaRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF30B8D8), Color(0xFF0C7BA6)],
        ).createShader(seaRect),
    );
    _waves(c, s, seaTop, 6);

    for (final fx in [0.25, 0.58]) {
      final bob = math.sin(t * 2 * math.pi + fx * 6) * h * 0.004;
      final bx = w * fx;
      final by = h * (0.7 + fx * 0.05) + bob;
      c.drawPath(
        Path()
          ..moveTo(bx, by - h * 0.12)
          ..lineTo(bx + w * 0.07, by - h * 0.01)
          ..lineTo(bx, by - h * 0.01)
          ..close(),
        Paint()..color = Colors.white,
      );
      c.drawPath(
        Path()
          ..moveTo(bx - w * 0.04, by)
          ..lineTo(bx + w * 0.09, by)
          ..lineTo(bx + w * 0.06, by + h * 0.02)
          ..lineTo(bx - w * 0.02, by + h * 0.02)
          ..close(),
        Paint()..color = const Color(0xFF2B2A33),
      );
    }

    _ridge(c, s, base: 0.9, amp: 0.02, freq: 2, phase: 1.0, color: const Color(0xFFF2D9A6));

    final trunk = Path()
      ..moveTo(w * 0.86, h)
      ..quadraticBezierTo(w * 0.9, h * 0.8, w * 0.82, h * 0.62);
    c.drawPath(
      trunk,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.018
        ..strokeCap = StrokeCap.round
        ..color = const Color(0xFF6B4A2B),
    );
    final leaf = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.012
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFF2E8B57);
    final crown = Offset(w * 0.82, h * 0.62);
    for (var i = 0; i < 6; i++) {
      final a = -math.pi + i * math.pi / 5;
      final sway = math.sin(t * 2 * math.pi + i) * w * 0.006;
      c.drawPath(
        Path()
          ..moveTo(crown.dx, crown.dy)
          ..quadraticBezierTo(
            crown.dx + math.cos(a) * w * 0.07,
            crown.dy + math.sin(a) * w * 0.07 - h * 0.03,
            crown.dx + math.cos(a) * w * 0.12 + sway,
            crown.dy + math.sin(a) * w * 0.05 + h * 0.03,
          ),
        leaf,
      );
    }
  }

  @override
  bool shouldRepaint(ScenePainter old) => old.type != type || old.t != t;
}
