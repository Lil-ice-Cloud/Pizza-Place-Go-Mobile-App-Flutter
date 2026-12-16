import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_logo.dart';
import '../widgets/liquid_glass.dart';

/// Animated Liquid Glass Splash Screen with automatic seasonal logo switching:
/// - **December (Dec 1 – Dec 31):** Shows `Christmas_logo.png` with festive snow shimmer.
/// - **January – November:** Shows `logo.png` with warm wood-fired ember glow.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.dateOverride,
    this.displayDuration = const Duration(milliseconds: 2200),
  });

  final VoidCallback onFinished;
  final DateTime? dateOverride;
  final Duration displayDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();

    _scaleAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _fadeAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    if (widget.displayDuration > Duration.zero) {
      _timer = Timer(widget.displayDuration, () {
        if (mounted) widget.onFinished();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final isDecember = SeasonalBrand.isDecember(widget.dateOverride);
    final logoAsset = SeasonalBrand.logoAssetForDate(widget.dateOverride);

    return Scaffold(
      backgroundColor: p.background,
      body: LiquidGlassBackdrop(
        isFestive: isDecember,
        child: Stack(
          children: [
            if (isDecember)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _FestiveSparklePainter(isDark: p.isDark),
                  ),
                ),
              ),
            SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: ScaleTransition(
                      scale: _scaleAnim,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Liquid Glass halo around seasonal logo
                            LiquidGlassSurface(
                              width: 196,
                              height: 196,
                              borderRadius: 98,
                              blurSigma: 26,
                              strong: true,
                              borderColor: (isDecember
                                      ? const Color(0xFFFFD166)
                                      : p.primary)
                                  .withValues(alpha: 0.55),
                              padding: const EdgeInsets.all(14),
                              child: ClipOval(
                                child: Image.asset(
                                  logoAsset,
                                  key: ValueKey('splash_logo_$logoAsset'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 26),
                            PizzaClubBadge(
                              label: isDecember
                                  ? 'FESTIVE SEASON • DECEMBER EDITION'
                                  : 'PIZZA PLACE GO • SRI LANKA',
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Pizza Place Go',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: p.textPrimary,
                                fontSize: 32,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.7,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isDecember
                                  ? 'Warm Holiday Wood-Fired Pizzas, Kottu & Sawan'
                                  : 'Wood-Fired Pizzas, Six-Way Kottu & Fresh Juices',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 13.5,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 24),
                            LiquidGlassSurface(
                              borderRadius: 99,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 9,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.location_on_rounded,
                                    size: 15,
                                    color: p.primary,
                                  ),
                                  const SizedBox(width: 6),
                                  Flexible(
                                    child: Text(
                                      'Hingurakgoda • Habarana',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: p.textPrimary,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FestiveSparklePainter extends CustomPainter {
  const _FestiveSparklePainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final snowColor = (isDark ? Colors.white : const Color(0xFFD92626))
        .withValues(alpha: isDark ? 0.24 : 0.14);
    final goldColor = const Color(0xFFFFD166).withValues(alpha: 0.35);

    for (var i = 0; i < 24; i++) {
      final rx = ((math.sin(i * 12.9898) * 43758.5453) % 1).abs();
      final ry = ((math.cos(i * 78.233) * 24634.6345) % 1).abs();
      final radius = (i % 3 == 0) ? 3.2 : 2.0;
      canvas.drawCircle(
        Offset(rx * size.width, ry * size.height),
        radius,
        Paint()..color = i % 4 == 0 ? goldColor : snowColor,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _FestiveSparklePainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
