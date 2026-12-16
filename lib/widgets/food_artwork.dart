import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/menu_item.dart';

/// Displays the real uploaded food or drink photograph for a [MenuItem] when
/// available, with a crisp glass specular edge and automatic fallback to
/// studio-lit custom-painted [FoodArtwork].
class FoodPhoto extends StatelessWidget {
  const FoodPhoto({
    super.key,
    required this.item,
    this.size = 84,
    this.borderRadius = 16,
    this.circular = false,
  });

  final MenuItem item;
  final double size;
  final double borderRadius;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final asset = item.imageAsset;
    Widget visual;
    if (asset != null && asset.isNotEmpty) {
      visual = SizedBox(
        width: size,
        height: size,
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => FoodArtwork(
            type: item.artwork,
            size: size,
            borderRadius: borderRadius,
            circular: circular,
          ),
        ),
      );
    } else {
      visual = FoodArtwork(
        type: item.artwork,
        size: size,
        borderRadius: borderRadius,
        circular: circular,
      );
    }

    if (circular) {
      return ClipOval(child: visual);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: visual,
    );
  }
}

/// Rich, anti-aliased studio-lit custom-painted food artwork for every Pizza Place Go
/// menu item so cards look sharp offline, online, and across all screen densities.
class FoodArtwork extends StatelessWidget {
  const FoodArtwork({
    super.key,
    required this.type,
    this.size = 84,
    this.borderRadius = 16,
    this.circular = false,
  });

  final FoodArtworkType type;
  final double size;
  final double borderRadius;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final child = SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FoodArtworkPainter(type),
      ),
    );

    if (circular) {
      return ClipOval(child: child);
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: child,
    );
  }
}

class PlaceholderProfileAvatar extends StatelessWidget {
  const PlaceholderProfileAvatar({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    final isLarge = size >= 72;
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(isLarge ? 3 : 2),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF8C00), Color(0xFFFF5500)],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF6B00).withValues(alpha: isLarge ? 0.36 : 0.28),
            blurRadius: isLarge ? 18 : 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2B211B), Color(0xFF171210)],
          ),
        ),
        child: Icon(
          Icons.person_rounded,
          color: const Color(0xFFFFB74D),
          size: size * 0.54,
        ),
      ),
    );
  }
}

class RiderAvatarArtwork extends StatelessWidget {
  const RiderAvatarArtwork({super.key, this.size = 48});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF33261E), Color(0xFF1A1412)],
        ),
        border: Border.all(
          color: const Color(0xFFFF8C00).withValues(alpha: 0.55),
          width: 1.8,
        ),
      ),
      child: ClipOval(
        child: CustomPaint(
          painter: _RiderPortraitPainter(),
        ),
      ),
    );
  }
}

class _FoodArtworkPainter extends CustomPainter {
  const _FoodArtworkPainter(this.type);

  final FoodArtworkType type;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.44;

    // Warm dark slate studio backdrop
    final bgGradient = RadialGradient(
      center: const Alignment(-0.2, -0.25),
      radius: 1.1,
      colors: switch (type) {
        FoodArtworkType.passionCooler => const [
            Color(0xFF382414),
            Color(0xFF14100E),
          ],
        FoodArtworkType.lavaCake => const [
            Color(0xFF2D1A16),
            Color(0xFF110D0C),
          ],
        _ => const [
            Color(0xFF2C1E16),
            Color(0xFF120F0E),
          ],
      },
    );
    canvas.drawRect(rect, Paint()..shader = bgGradient.createShader(rect));

    switch (type) {
      case FoodArtworkType.margherita:
        _paintPizzaBase(canvas, center, radius, sauce: const Color(0xFFC62828));
        _paintMargheritaToppings(canvas, center, radius);
      case FoodArtworkType.supreme:
        _paintPizzaBase(canvas, center, radius, sauce: const Color(0xFFB71C1C));
        _paintSupremeToppings(canvas, center, radius);
      case FoodArtworkType.pepperoni:
        _paintPizzaBase(canvas, center, radius, sauce: const Color(0xFFBF211E));
        _paintPepperoniToppings(canvas, center, radius);
      case FoodArtworkType.cheeseKottu:
        _paintCheeseKottu(canvas, center, radius);
      case FoodArtworkType.biriyaniSawan:
        _paintBiriyaniSawan(canvas, center, radius);
      case FoodArtworkType.garlicBread:
        _paintGarlicBread(canvas, size, center, radius);
      case FoodArtworkType.passionCooler:
        _paintPassionCooler(canvas, size, center);
      case FoodArtworkType.lavaCake:
        _paintLavaCake(canvas, center, radius);
    }

    // Subtle warm top-left rim sheen
    final sheen = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withValues(alpha: 0.08),
          Colors.transparent,
        ],
      ).createShader(rect);
    canvas.drawRect(rect, sheen);
  }

  void _paintPizzaBase(
    Canvas canvas,
    Offset center,
    double r, {
    required Color sauce,
  }) {
    // Drop shadow on dark board
    canvas.drawCircle(
      center.translate(0, r * 0.08),
      r * 1.02,
      Paint()
        ..color = Colors.black.withValues(alpha: 0.55)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );

    // Outer wood-fired golden crust
    final crustRect = Rect.fromCircle(center: center, radius: r);
    final crustPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.2, -0.2),
        colors: [
          Color(0xFFE7A95A),
          Color(0xFFC57B32),
          Color(0xFF7D4116),
        ],
        stops: [0.68, 0.88, 1.0],
      ).createShader(crustRect);
    canvas.drawCircle(center, r, crustPaint);

    // Blistered wood-fired char spots around rim
    final charPaint = Paint()..color = const Color(0xFF3E1C09).withValues(alpha: 0.65);
    for (var i = 0; i < 12; i++) {
      final angle = (i * math.pi * 2) / 12 + 0.25;
      final spot = Offset(
        center.dx + math.cos(angle) * r * 0.90,
        center.dy + math.sin(angle) * r * 0.90,
      );
      canvas.drawCircle(spot, r * (i.isEven ? 0.048 : 0.032), charPaint);
    }

    // Tomato sauce base
    canvas.drawCircle(center, r * 0.81, Paint()..color = sauce);

    // Melted golden cheese layer
    final cheeseRect = Rect.fromCircle(center: center, radius: r * 0.77);
    final cheesePaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.15, -0.2),
        colors: [
          Color(0xFFFFE082),
          Color(0xFFF6B749),
          Color(0xFFD98626),
        ],
      ).createShader(cheeseRect);
    canvas.drawCircle(center, r * 0.76, cheesePaint);

    // Subtle slice lines
    final slicePaint = Paint()
      ..color = const Color(0xFF8E3B10).withValues(alpha: 0.22)
      ..strokeWidth = 1.1;
    for (var i = 0; i < 3; i++) {
      final angle = i * math.pi / 3;
      canvas.drawLine(
        Offset(center.dx - math.cos(angle) * r * 0.82,
            center.dy - math.sin(angle) * r * 0.82),
        Offset(center.dx + math.cos(angle) * r * 0.82,
            center.dy + math.sin(angle) * r * 0.82),
        slicePaint,
      );
    }
  }

  void _paintMargheritaToppings(Canvas canvas, Offset c, double r) {
    // Rich tomato pockets
    final tomato = Paint()..color = const Color(0xFFD32F2F);
    final mozz = Paint()..color = const Color(0xFFFFF8E7);
    final mozzShadow = Paint()..color = const Color(0xFFE6CFA8);
    final basil = Paint()..color = const Color(0xFF2E7D32);
    final basilLight = Paint()..color = const Color(0xFF4CAF50);

    final offsets = [
      Offset(-0.36, -0.28),
      Offset(0.32, -0.32),
      Offset(-0.35, 0.30),
      Offset(0.34, 0.26),
      Offset(0.0, 0.02),
      Offset(0.02, -0.45),
      Offset(-0.04, 0.45),
    ];

    for (var i = 0; i < offsets.length; i++) {
      final p = Offset(c.dx + offsets[i].dx * r, c.dy + offsets[i].dy * r);
      canvas.drawCircle(p.translate(1.5, 2), r * 0.145, tomato);
      canvas.drawCircle(p.translate(1, 1.5), r * 0.135, mozzShadow);
      canvas.drawCircle(p, r * 0.13, mozz);
    }

    // Fresh basil leaves
    final leaves = [
      (Offset(-0.18, -0.14), -0.5),
      (Offset(0.20, -0.08), 0.7),
      (Offset(-0.15, 0.24), 1.1),
      (Offset(0.18, 0.32), -0.8),
      (Offset(0.0, -0.28), 0.2),
    ];
    for (final (pos, rot) in leaves) {
      canvas.save();
      canvas.translate(c.dx + pos.dx * r, c.dy + pos.dy * r);
      canvas.rotate(rot);
      final leafRect = Rect.fromCenter(
        center: Offset.zero,
        width: r * 0.24,
        height: r * 0.13,
      );
      canvas.drawOval(leafRect, basil);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(-r * 0.02, -r * 0.01),
          width: r * 0.16,
          height: r * 0.06,
        ),
        basilLight,
      );
      canvas.restore();
    }
  }

  void _paintPepperoniToppings(Canvas canvas, Offset c, double r) {
    final pepRim = Paint()..color = const Color(0xFF7B1510);
    final pepFill = Paint()..color = const Color(0xFFC62828);
    final pepFat = Paint()..color = const Color(0xFFFFB74D).withValues(alpha: 0.65);

    final spots = <Offset>[
      const Offset(0, 0),
      const Offset(-0.38, -0.30),
      const Offset(0.02, -0.44),
      const Offset(0.38, -0.26),
      const Offset(0.42, 0.16),
      const Offset(0.16, 0.43),
      const Offset(-0.24, 0.40),
      const Offset(-0.44, 0.08),
      const Offset(-0.16, -0.15),
      const Offset(0.22, -0.04),
      const Offset(-0.08, 0.22),
    ];

    for (final s in spots) {
      final p = Offset(c.dx + s.dx * r, c.dy + s.dy * r);
      canvas.drawCircle(p, r * 0.145, pepRim);
      canvas.drawCircle(p, r * 0.125, pepFill);
      canvas.drawCircle(p.translate(-r * 0.03, -r * 0.02), r * 0.022, pepFat);
      canvas.drawCircle(p.translate(r * 0.04, r * 0.03), r * 0.018, pepFat);
    }
  }

  void _paintSupremeToppings(Canvas canvas, Offset c, double r) {
    // Pepperoni base slices
    final pep = Paint()..color = const Color(0xFFB71C1C);
    final pepPos = [
      const Offset(-0.34, -0.28),
      const Offset(0.32, -0.26),
      const Offset(-0.32, 0.30),
      const Offset(0.30, 0.28),
      const Offset(0.0, 0.0),
    ];
    for (final s in pepPos) {
      final p = Offset(c.dx + s.dx * r, c.dy + s.dy * r);
      canvas.drawCircle(p, r * 0.13, pep);
    }

    // Green & red bell pepper arcs
    final greenPepper = Paint()
      ..color = const Color(0xFF43A047)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.065
      ..strokeCap = StrokeCap.round;
    final redPepper = Paint()
      ..color = const Color(0xFFFF5722)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.055
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: c.translate(-r * 0.1, -r * 0.3), radius: r * 0.16),
      0.2,
      1.6,
      false,
      greenPepper,
    );
    canvas.drawArc(
      Rect.fromCircle(center: c.translate(r * 0.18, r * 0.08), radius: r * 0.18),
      1.8,
      1.5,
      false,
      greenPepper,
    );
    canvas.drawArc(
      Rect.fromCircle(center: c.translate(-r * 0.22, r * 0.10), radius: r * 0.16),
      3.4,
      1.6,
      false,
      redPepper,
    );

    // Black olive rings
    final olive = Paint()
      ..color = const Color(0xFF1F1C1B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.045;
    final olives = [
      const Offset(-0.08, -0.38),
      const Offset(0.42, -0.02),
      const Offset(-0.42, 0.04),
      const Offset(0.06, 0.38),
      const Offset(0.14, -0.16),
    ];
    for (final s in olives) {
      canvas.drawCircle(
        Offset(c.dx + s.dx * r, c.dy + s.dy * r),
        r * 0.065,
        olive,
      );
    }

    // Golden sausage crumbles
    final sausage = Paint()..color = const Color(0xFF6D4C41);
    final crumbles = [
      const Offset(-0.18, 0.04),
      const Offset(0.18, -0.34),
      const Offset(-0.14, 0.34),
      const Offset(0.24, 0.14),
    ];
    for (final s in crumbles) {
      canvas.drawCircle(
        Offset(c.dx + s.dx * r, c.dy + s.dy * r),
        r * 0.055,
        sausage,
      );
    }
  }

  void _paintCheeseKottu(Canvas canvas, Offset c, double r) {
    // Dark stoneware plate
    canvas.drawCircle(c, r * 0.96, Paint()..color = const Color(0xFF231E1C));
    canvas.drawCircle(
      c,
      r * 0.90,
      Paint()
        ..color = const Color(0xFF3A312C)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Golden chopped roti mound
    final moundRect = Rect.fromCircle(center: c, radius: r * 0.78);
    canvas.drawCircle(
      c,
      r * 0.76,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFD54F), Color(0xFFE69128), Color(0xFF9C4E14)],
        ).createShader(moundRect),
    );

    // Rich creamy melted cheese ribbons
    final cheese = Paint()
      ..color = const Color(0xFFFFF3C4)
      ..strokeWidth = r * 0.11
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(c.dx - r * 0.48, c.dy - r * 0.10)
      ..quadraticBezierTo(c.dx - r * 0.1, c.dy - r * 0.45, c.dx + r * 0.35, c.dy - r * 0.18)
      ..moveTo(c.dx - r * 0.42, c.dy + r * 0.18)
      ..quadraticBezierTo(c.dx, c.dy - r * 0.05, c.dx + r * 0.44, c.dy + r * 0.14);
    canvas.drawPath(path, cheese);

    // Spiced roast chicken chunks & chili flecks & curry leaves
    final chicken = Paint()..color = const Color(0xFF8D3316);
    final chili = Paint()..color = const Color(0xFFE53935);
    final curryLeaf = Paint()..color = const Color(0xFF2E7D32);
    for (var i = 0; i < 7; i++) {
      final a = i * 0.92;
      final dist = r * (0.2 + (i % 3) * 0.18);
      final pt = Offset(c.dx + math.cos(a) * dist, c.dy + math.sin(a) * dist);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: pt, width: r * 0.18, height: r * 0.12),
          const Radius.circular(4),
        ),
        chicken,
      );
      canvas.drawCircle(pt.translate(r * 0.08, -r * 0.06), r * 0.03, chili);
    }
    canvas.drawOval(
      Rect.fromCenter(center: c.translate(-r * 0.18, -r * 0.22), width: r * 0.22, height: r * 0.09),
      curryLeaf,
    );
    canvas.drawOval(
      Rect.fromCenter(center: c.translate(r * 0.22, r * 0.22), width: r * 0.2, height: r * 0.08),
      curryLeaf,
    );
  }

  void _paintBiriyaniSawan(Canvas canvas, Offset c, double r) {
    // Gleaming brass sawan platter
    canvas.drawCircle(
      c,
      r * 0.98,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xFFD4A24C), Color(0xFF8C5B1A), Color(0xFFE5BE6E)],
        ).createShader(Rect.fromCircle(center: c, radius: r)),
    );

    // Saffron fragrant basmati rice bed
    canvas.drawCircle(
      c,
      r * 0.84,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xFFFFD166), Color(0xFFF4A226), Color(0xFFD97706)],
        ).createShader(Rect.fromCircle(center: c, radius: r * 0.84)),
    );

    // White basmati grains + golden fried onions
    final grain = Paint()..color = const Color(0xFFFFF8E1).withValues(alpha: 0.75);
    for (var i = 0; i < 18; i++) {
      final a = i * 1.3;
      final d = r * (0.14 + (i % 5) * 0.13);
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(c.dx + math.cos(a) * d, c.dy + math.sin(a) * d),
          width: r * 0.11,
          height: r * 0.04,
        ),
        grain,
      );
    }

    // Spiced roast chicken pieces
    final chicken = Paint()..color = const Color(0xFF9A2B14);
    canvas.drawOval(
      Rect.fromCenter(center: c.translate(-r * 0.22, -r * 0.12), width: r * 0.44, height: r * 0.28),
      chicken,
    );
    canvas.drawOval(
      Rect.fromCenter(center: c.translate(r * 0.22, r * 0.18), width: r * 0.42, height: r * 0.26),
      chicken,
    );

    // Boiled egg half
    final eggPos = c.translate(r * 0.28, -r * 0.26);
    canvas.drawCircle(eggPos, r * 0.18, Paint()..color = Colors.white);
    canvas.drawCircle(eggPos, r * 0.095, Paint()..color = const Color(0xFFFFB300));

    // Mint raita garnish accent
    canvas.drawCircle(
      c.translate(-r * 0.26, r * 0.30),
      r * 0.14,
      Paint()..color = const Color(0xFFA7F3D0),
    );
  }

  void _paintGarlicBread(Canvas canvas, Size size, Offset c, double r) {
    // 3 diagonal crispy golden cheesy garlic breadsticks
    for (var i = -1; i <= 1; i++) {
      canvas.save();
      canvas.translate(c.dx + i * r * 0.36, c.dy + i * r * 0.12);
      canvas.rotate(-0.35);
      final stick = RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset.zero, width: r * 0.44, height: r * 1.15),
        Radius.circular(r * 0.14),
      );
      canvas.drawRRect(stick, Paint()..color = const Color(0xFFC57B32));
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: r * 0.34, height: r * 1.0),
          Radius.circular(r * 0.10),
        ),
        Paint()..color = const Color(0xFFFFE082),
      );
      // Herb flecks
      final herb = Paint()..color = const Color(0xFF2E7D32);
      canvas.drawCircle(Offset(-r * 0.05, -r * 0.22), r * 0.04, herb);
      canvas.drawCircle(Offset(r * 0.06, r * 0.06), r * 0.035, herb);
      canvas.drawCircle(Offset(-r * 0.04, r * 0.26), r * 0.04, herb);
      canvas.restore();
    }

    // Small marinara dip bowl bottom right
    final dipCenter = c.translate(r * 0.46, r * 0.46);
    canvas.drawCircle(dipCenter, r * 0.28, Paint()..color = const Color(0xFF2B2420));
    canvas.drawCircle(dipCenter, r * 0.22, Paint()..color = const Color(0xFFD32F2F));
  }

  void _paintPassionCooler(Canvas canvas, Size size, Offset c) {
    final w = size.width;
    final h = size.height;

    // Glass silhouette
    final glass = Path()
      ..moveTo(c.dx - w * 0.22, c.dy - h * 0.34)
      ..lineTo(c.dx + w * 0.22, c.dy - h * 0.34)
      ..lineTo(c.dx + w * 0.16, c.dy + h * 0.34)
      ..lineTo(c.dx - w * 0.16, c.dy + h * 0.34)
      ..close();

    // Glowing tropical amber-orange drink fill
    final liquid = Path()
      ..moveTo(c.dx - w * 0.20, c.dy - h * 0.24)
      ..lineTo(c.dx + w * 0.20, c.dy - h * 0.24)
      ..lineTo(c.dx + w * 0.15, c.dy + h * 0.32)
      ..lineTo(c.dx - w * 0.15, c.dy + h * 0.32)
      ..close();

    canvas.drawPath(
      liquid,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFFC107), Color(0xFFFF6F00), Color(0xFFD84315)],
        ).createShader(Offset.zero & size),
    );

    // Citrus slice & ice cubes
    canvas.drawCircle(
      c.translate(w * 0.14, -h * 0.26),
      w * 0.13,
      Paint()..color = const Color(0xFFFFA726),
    );
    canvas.drawCircle(
      c.translate(w * 0.14, -h * 0.26),
      w * 0.10,
      Paint()..color = const Color(0xFFFFE082),
    );
    final ice = Paint()..color = Colors.white.withValues(alpha: 0.32);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: c.translate(-w * 0.05, -h * 0.06), width: w * 0.12, height: w * 0.12),
        const Radius.circular(3),
      ),
      ice,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: c.translate(w * 0.04, h * 0.10), width: w * 0.11, height: w * 0.11),
        const Radius.circular(3),
      ),
      ice,
    );

    // Mint sprig
    canvas.drawOval(
      Rect.fromCenter(center: c.translate(-w * 0.12, -h * 0.28), width: w * 0.14, height: w * 0.07),
      Paint()..color = const Color(0xFF10B981),
    );

    // Glass highlight outline
    canvas.drawPath(
      glass,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6,
    );
  }

  void _paintLavaCake(Canvas canvas, Offset c, double r) {
    // Ceramic plate
    canvas.drawCircle(c.translate(0, r * 0.10), r * 0.90, Paint()..color = const Color(0xFF211C1A));

    // Rich dark chocolate cake dome
    canvas.drawCircle(
      c.translate(-r * 0.08, 0),
      r * 0.58,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-0.3, -0.3),
          colors: [Color(0xFF5D3322), Color(0xFF2D160E)],
        ).createShader(Rect.fromCircle(center: c, radius: r * 0.65)),
    );

    // Glossy molten chocolate ooze
    final ooze = Path()
      ..moveTo(c.dx - r * 0.15, c.dy + r * 0.06)
      ..quadraticBezierTo(c.dx + r * 0.25, c.dy + r * 0.02, c.dx + r * 0.35, c.dy + r * 0.42)
      ..quadraticBezierTo(c.dx + r * 0.08, c.dy + r * 0.62, c.dx - r * 0.22, c.dy + r * 0.44)
      ..close();
    canvas.drawPath(ooze, Paint()..color = const Color(0xFF3E1C11));

    // Vanilla gelato scoop on top-right
    canvas.drawCircle(
      c.translate(r * 0.34, -r * 0.22),
      r * 0.26,
      Paint()..color = const Color(0xFFFFF8E7),
    );
    // Warm amber caramel drizzle highlight
    canvas.drawCircle(
      c.translate(-r * 0.08, -r * 0.05),
      r * 0.10,
      Paint()..color = Colors.white.withValues(alpha: 0.16),
    );
  }

  @override
  bool shouldRepaint(covariant _FoodArtworkPainter oldDelegate) =>
      oldDelegate.type != type;
}

class _RiderPortraitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    // Shoulders (dark + orange delivery jacket)
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, h * 0.94), width: w * 0.84, height: h * 0.48),
      Paint()..color = const Color(0xFF1E1917),
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, h * 0.96), width: w * 0.42, height: h * 0.36),
      Paint()..color = const Color(0xFFFF6B00),
    );

    // Neck & head
    canvas.drawCircle(
      Offset(cx, h * 0.46),
      w * 0.21,
      Paint()..color = const Color(0xFFD69F7E),
    );

    // Delivery cap (vibrant orange-red)
    final cap = Path()
      ..moveTo(cx - w * 0.22, h * 0.38)
      ..quadraticBezierTo(cx, h * 0.14, cx + w * 0.22, h * 0.38)
      ..close();
    canvas.drawPath(cap, Paint()..color = const Color(0xFFFF5500));
    canvas.drawLine(
      Offset(cx - w * 0.22, h * 0.38),
      Offset(cx + w * 0.28, h * 0.36),
      Paint()
        ..color = const Color(0xFFFF8C00)
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );

    // Friendly smile & eyes
    final dark = Paint()..color = const Color(0xFF231915);
    canvas.drawCircle(Offset(cx - w * 0.07, h * 0.46), 2.1, dark);
    canvas.drawCircle(Offset(cx + w * 0.07, h * 0.46), 2.1, dark);
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx, h * 0.51), width: w * 0.15, height: h * 0.09),
      0.15,
      math.pi - 0.3,
      false,
      Paint()
        ..color = const Color(0xFF231915)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
