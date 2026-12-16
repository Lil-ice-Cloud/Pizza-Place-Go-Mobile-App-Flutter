import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Apple iOS-inspired Liquid Glass surface featuring frosted Gaussian backdrop blur,
/// multi-stop translucent tinting, top-left refractive specular glint, and crisp edge rim.
/// Works seamlessly across both iOS and Android devices in Light & Dark modes.
class LiquidGlassSurface extends StatelessWidget {
  const LiquidGlassSurface({
    super.key,
    required this.child,
    this.borderRadius = 22,
    this.padding,
    this.margin,
    this.blurSigma = 20,
    this.strong = false,
    this.gradient,
    this.borderColor,
    this.width,
    this.height,
    this.constraints,
    this.boxShadow,
  });

  final Widget child;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double blurSigma;
  final bool strong;
  final Gradient? gradient;
  final Color? borderColor;
  final double? width;
  final double? height;
  final BoxConstraints? constraints;
  final List<BoxShadow>? boxShadow;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final radius = BorderRadius.circular(borderRadius);
    final baseTint = strong ? p.glassTintStrong : p.glassTint;

    return Container(
      width: width,
      height: height,
      margin: margin,
      constraints: constraints,
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: boxShadow ?? p.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: gradient ??
                  LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.alphaBlend(
                        p.glassHighlight.withValues(alpha: p.isDark ? 0.14 : 0.48),
                        baseTint,
                      ),
                      baseTint,
                      Color.alphaBlend(
                        p.primary.withValues(alpha: p.isDark ? 0.05 : 0.03),
                        baseTint,
                      ),
                    ],
                  ),
              border: Border.all(
                color: borderColor ?? p.glassEdge,
                width: 1.15,
              ),
            ),
            child: Stack(
              children: [
                // Top refractive specular rim sheen (Liquid Glass hallmark)
                Positioned(
                  top: 0,
                  left: borderRadius * 0.65,
                  right: borderRadius * 0.65,
                  height: 1.4,
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            p.glassHighlight.withValues(
                              alpha: p.isDark ? 0.45 : 0.95,
                            ),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                if (padding != null)
                  Padding(padding: padding!, child: child)
                else
                  child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Ambient luminous mesh-orb canvas placed behind Liquid Glass screens so every
/// translucent card, pill, and navigation bar refracts rich color depth underneath.
class LiquidGlassBackdrop extends StatelessWidget {
  const LiquidGlassBackdrop({
    super.key,
    required this.child,
    this.isFestive = false,
  });

  final Widget child;
  final bool isFestive;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(color: p.background),
        ),
        // Top-right warm flame ember orb
        Positioned(
          top: -110,
          right: -70,
          child: IgnorePointer(
            child: _AmbientOrb(
              size: 320,
              color: p.orbPrimary,
            ),
          ),
        ),
        // Mid-left crimson / festive ruby orb
        Positioned(
          top: 220,
          left: -110,
          child: IgnorePointer(
            child: _AmbientOrb(
              size: 290,
              color: isFestive
                  ? p.crimson.withValues(alpha: p.isDark ? 0.28 : 0.20)
                  : p.orbSecondary,
            ),
          ),
        ),
        // Bottom-right golden amber refractive orb
        Positioned(
          bottom: -90,
          right: -60,
          child: IgnorePointer(
            child: _AmbientOrb(
              size: 280,
              color: p.orbTertiary,
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _AmbientOrb extends StatelessWidget {
  const _AmbientOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}

/// Circular or pill Liquid Glass icon button with luminous rim.
class LiquidGlassIconButton extends StatelessWidget {
  const LiquidGlassIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.iconColor,
    this.size = 42,
    this.iconSize = 20,
    this.showDot = false,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;
  final double size;
  final double iconSize;
  final bool showDot;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    final button = GestureDetector(
      onTap: onTap,
      child: LiquidGlassSurface(
        width: size,
        height: size,
        borderRadius: size / 2,
        blurSigma: 16,
        child: SizedBox.expand(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Center(
                child: Icon(
                  icon,
                  color: iconColor ?? (p.isDark ? p.primary : p.crimson),
                  size: iconSize,
                ),
              ),
              if (showDot)
                Positioned(
                  top: 9,
                  right: 10,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: p.primary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: p.isDark ? p.background : Colors.white,
                        width: 1.5,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
