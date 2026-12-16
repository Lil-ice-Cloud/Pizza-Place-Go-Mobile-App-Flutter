import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../theme/app_theme.dart';

/// Stylized live delivery map inspired by the Track Order Figma screen,
/// styled in the dark obsidian + glowing flame-orange website theme.
class DeliveryMapView extends StatefulWidget {
  const DeliveryMapView({
    super.key,
    required this.statusStep,
    required this.branchName,
  });

  final OrderStatusStep statusStep;
  final String branchName;

  @override
  State<DeliveryMapView> createState() => _DeliveryMapViewState();
}

class _DeliveryMapViewState extends State<DeliveryMapView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  double get _progress => switch (widget.statusStep) {
        OrderStatusStep.confirmed => 0.12,
        OrderStatusStep.preparing => 0.34,
        OrderStatusStep.outForDelivery => 0.68,
        OrderStatusStep.delivered => 0.98,
      };

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, _) {
        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: p.isDark
                  ? const [Color(0xFF14191B), Color(0xFF0E1214)]
                  : const [Color(0xFF799A95), Color(0xFF688A85)],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _DeliveryMapPainter(
                    palette: p,
                    riderProgress: _progress,
                    pulseValue: _pulseController.value,
                  ),
                ),
              ),
              // Branch badge top-left
              Positioned(
                top: 14,
                left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: p.surface.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: p.borderAccent),
                    boxShadow: p.cardShadow,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: p.fresh,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 7),
                      Text(
                        'LIVE • ${widget.branchName}',
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DeliveryMapPainter extends CustomPainter {
  const _DeliveryMapPainter({
    required this.palette,
    required this.riderProgress,
    required this.pulseValue,
  });

  final AppPalette palette;
  final double riderProgress;
  final double pulseValue;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Stylized city map card centered like the Figma phone-map graphic
    final mapRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.14, h * 0.12, w * 0.72, h * 0.76),
      const Radius.circular(24),
    );
    canvas.drawRRect(
      mapRect.shift(const Offset(0, 8)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14),
    );
    canvas.drawRRect(
      mapRect,
      Paint()..color = palette.isDark ? const Color(0xFF191D1F) : const Color(0xFFF6F4F0),
    );
    canvas.drawRRect(
      mapRect,
      Paint()
        ..color = palette.isDark
            ? const Color(0xFF2D3336)
            : Colors.white.withValues(alpha: 0.85)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    canvas.save();
    canvas.clipRRect(mapRect);

    // City blocks inside the stylized map
    final blockPaint = Paint()..color = palette.mapBlock;
    final left = mapRect.left;
    final top = mapRect.top;
    final mw = mapRect.width;
    final mh = mapRect.height;

    final blocks = [
      Rect.fromLTWH(left + mw * 0.06, top + mh * 0.08, mw * 0.24, mh * 0.18),
      Rect.fromLTWH(left + mw * 0.38, top + mh * 0.06, mw * 0.26, mh * 0.20),
      Rect.fromLTWH(left + mw * 0.72, top + mh * 0.10, mw * 0.22, mh * 0.16),
      Rect.fromLTWH(left + mw * 0.08, top + mh * 0.34, mw * 0.28, mh * 0.24),
      Rect.fromLTWH(left + mw * 0.44, top + mh * 0.36, mw * 0.24, mh * 0.22),
      Rect.fromLTWH(left + mw * 0.74, top + mh * 0.34, mw * 0.20, mh * 0.26),
      Rect.fromLTWH(left + mw * 0.06, top + mh * 0.68, mw * 0.32, mh * 0.22),
      Rect.fromLTWH(left + mw * 0.46, top + mh * 0.66, mw * 0.46, mh * 0.24),
    ];
    for (final b in blocks) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(b, const Radius.circular(8)),
        blockPaint,
      );
    }

    // Street grid lines
    final roadPaint = Paint()
      ..color = palette.mapRoad
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(left, top + mh * 0.30),
      Offset(left + mw, top + mh * 0.30),
      roadPaint,
    );
    canvas.drawLine(
      Offset(left, top + mh * 0.62),
      Offset(left + mw, top + mh * 0.62),
      roadPaint,
    );
    canvas.drawLine(
      Offset(left + mw * 0.36, top),
      Offset(left + mw * 0.36, top + mh),
      roadPaint,
    );
    canvas.drawLine(
      Offset(left + mw * 0.70, top),
      Offset(left + mw * 0.70, top + mh),
      roadPaint,
    );

    // Active glowing delivery route path
    final p0 = Offset(left + mw * 0.20, top + mh * 0.78);
    final p1 = Offset(left + mw * 0.36, top + mh * 0.62);
    final p2 = Offset(left + mw * 0.70, top + mh * 0.50);
    final p3 = Offset(left + mw * 0.56, top + mh * 0.26);

    final routePath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..quadraticBezierTo(p1.dx, p1.dy, left + mw * 0.55, top + mh * 0.56)
      ..quadraticBezierTo(p2.dx, p2.dy, p3.dx, p3.dy);

    // Glow behind route
    canvas.drawPath(
      routePath,
      Paint()
        ..color = palette.primary.withValues(alpha: 0.35)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 10
        ..strokeCap = StrokeCap.round
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5),
    );
    canvas.drawPath(
      routePath,
      Paint()
        ..shader = LinearGradient(
          colors: [palette.primary, palette.primaryEnd],
        ).createShader(mapRect.outerRect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.2
        ..strokeCap = StrokeCap.round,
    );

    // Start (Oven) pin
    canvas.drawCircle(p0, 7, Paint()..color = palette.primaryEnd);
    canvas.drawCircle(p0, 3.2, Paint()..color = Colors.white);

    // Destination pin
    canvas.drawCircle(p3, 8.5, Paint()..color = palette.primary);
    canvas.drawCircle(p3, 3.8, Paint()..color = Colors.white);

    // Compute live rider point along route
    final metric = routePath.computeMetrics().first;
    final tangent = metric.getTangentForOffset(metric.length * riderProgress);
    final riderPos = tangent?.position ?? p2;

    // Animated radar pulse around rider
    final pulseRadius = 10 + pulseValue * 22;
    canvas.drawCircle(
      riderPos,
      pulseRadius,
      Paint()
        ..color = palette.primary.withValues(alpha: (1 - pulseValue) * 0.45)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      riderPos,
      11,
      Paint()..color = palette.primary,
    );
    canvas.drawCircle(
      riderPos,
      11,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    canvas.drawCircle(
      riderPos,
      3.5,
      Paint()..color = Colors.white,
    );

    canvas.restore();

    // Decorative dashed trajectory arc spanning across map (signature Figma touch!)
    final arcPath = Path()
      ..moveTo(w * 0.06, h * 0.38)
      ..quadraticBezierTo(w * 0.48, h * 0.14, w * 0.94, h * 0.56);
    _drawDashedPath(
      canvas,
      arcPath,
      Paint()
        ..color = palette.primary.withValues(alpha: palette.isDark ? 0.55 : 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0,
    );

    // Arc endpoint dot
    canvas.drawCircle(
      Offset(w * 0.06, h * 0.38),
      4,
      Paint()..color = palette.primary,
    );
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint) {
    for (final metric in path.computeMetrics()) {
      var dist = 0.0;
      const dash = 6.0;
      const gap = 5.0;
      while (dist < metric.length) {
        final next = math.min(dist + dash, metric.length);
        canvas.drawPath(metric.extractPath(dist, next), paint);
        dist += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DeliveryMapPainter oldDelegate) {
    return oldDelegate.pulseValue != pulseValue ||
        oldDelegate.riderProgress != riderProgress ||
        oldDelegate.palette != palette;
  }
}
