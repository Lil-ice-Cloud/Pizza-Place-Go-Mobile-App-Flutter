import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Seasonal branding helper:
/// - December 1 through December 31 (`month == DateTime.december`) uses `Christmas_logo.png`.
/// - January through November (`month 1..11`) uses `logo.png`.
class SeasonalBrand {
  static const String regularLogoAsset = 'assets/images/logo.png';
  static const String christmasLogoAsset = 'assets/images/Christmas_logo.png';

  static bool isDecember([DateTime? now]) {
    final date = now ?? DateTime.now();
    return date.month == DateTime.december;
  }

  static String logoAssetForDate([DateTime? now]) {
    return isDecember(now) ? christmasLogoAsset : regularLogoAsset;
  }
}

/// Displays the real Pizza Place circular logo (`Christmas_logo.png` in December,
/// `logo.png` from Jan to Nov) wrapped in a glowing rim.
class PizzaPlaceLogo extends StatelessWidget {
  const PizzaPlaceLogo({
    super.key,
    this.size = 54,
    this.showGlow = true,
    this.dateOverride,
  });

  final double size;
  final bool showGlow;
  final DateTime? dateOverride;

  @override
  Widget build(BuildContext context) {
    final asset = SeasonalBrand.logoAssetForDate(dateOverride);
    final festive = SeasonalBrand.isDecember(dateOverride);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: (festive ? const Color(0xFFFFD166) : const Color(0xFFFFA726))
              .withValues(alpha: 0.72),
          width: size > 72 ? 2.6 : 1.6,
        ),
        boxShadow: showGlow
            ? [
                BoxShadow(
                  color: (festive
                          ? const Color(0xFFD92626)
                          : const Color(0xFFFF6B00))
                      .withValues(alpha: 0.42),
                  blurRadius: size > 72 ? 24 : 14,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: ClipOval(
        child: Image.asset(
          asset,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: const Color(0xFF991515),
            alignment: Alignment.center,
            child: Icon(
              Icons.local_pizza_rounded,
              color: const Color(0xFFFFCC66),
              size: size * 0.45,
            ),
          ),
        ),
      ),
    );
  }
}

/// Gold club pill matching "✦ PIZZA PLACE GO CLUB" from the website.
class PizzaClubBadge extends StatelessWidget {
  const PizzaClubBadge({
    super.key,
    this.label = 'PIZZA PLACE GO CLUB',
  });

  final String label;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: p.goldBg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: p.gold.withValues(alpha: 0.48),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome_rounded, size: 13, color: p.gold),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: p.gold,
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
