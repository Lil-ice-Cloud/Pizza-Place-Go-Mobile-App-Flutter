import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'brand_logo.dart';
import 'liquid_glass.dart';

const navDestinations = [
  (icon: Icons.home_rounded, label: 'Home'),
  (icon: Icons.search_rounded, label: 'Explore'),
  (icon: Icons.shopping_cart_outlined, label: 'Cart'),
  (icon: Icons.receipt_long_rounded, label: 'Track'),
  (icon: Icons.person_outline_rounded, label: 'Profile'),
];

/// Floating Apple Liquid Glass bottom navigation pill for phones with a smooth
/// sliding droplet indicator that glides from icon to icon (no pop-up overhang).
class FloatingPillNavBar extends StatelessWidget {
  const FloatingPillNavBar({
    super.key,
    required this.selectedIndex,
    required this.cartCount,
    required this.onSelect,
  });

  final int selectedIndex;
  final int cartCount;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
        child: LiquidGlassSurface(
          height: 64,
          borderRadius: 32,
          blurSigma: 26,
          strong: true,
          padding: const EdgeInsets.all(6),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: p.isDark ? 0.58 : 0.14),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
          child: LayoutBuilder(
            builder: (context, constraints) {
              final slotWidth = constraints.maxWidth / navDestinations.length;
              return Stack(
                children: [
                  // Smooth sliding Liquid Glass active droplet
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 340),
                    curve: Curves.easeOutCubic,
                    left: selectedIndex * slotWidth,
                    top: 0,
                    bottom: 0,
                    width: slotWidth,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: p.primaryGradient,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: p.primaryGlow,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: p.isDark ? 0.28 : 0.55),
                          width: 1.1,
                        ),
                      ),
                    ),
                  ),
                  // Nav icons smoothly transitioning scale & color inside the pill
                  Row(
                    children: List.generate(navDestinations.length, (index) {
                      final tab = navDestinations[index];
                      final isSelected = index == selectedIndex;
                      final showBadge = index == 2 && cartCount > 0;

                      return Expanded(
                        child: Semantics(
                          label: tab.label,
                          selected: isSelected,
                          button: true,
                          excludeSemantics: true,
                          child: GestureDetector(
                            key: ValueKey('nav_tab_${tab.label.toLowerCase()}'),
                            behavior: HitTestBehavior.opaque,
                            onTap: () => onSelect(index),
                            child: Center(
                              child: AnimatedScale(
                                duration: const Duration(milliseconds: 260),
                                curve: Curves.easeOutBack,
                                scale: isSelected ? 1.12 : 0.96,
                                child: Stack(
                                  clipBehavior: Clip.none,
                                  alignment: Alignment.center,
                                  children: [
                                    TweenAnimationBuilder<Color?>(
                                      duration: const Duration(milliseconds: 240),
                                      tween: ColorTween(
                                        end: isSelected
                                            ? Colors.white
                                            : p.navIconInactive,
                                      ),
                                      builder: (context, color, _) => Icon(
                                        tab.icon,
                                        size: 23,
                                        color: color,
                                      ),
                                    ),
                                    if (showBadge)
                                      Positioned(
                                        top: -5,
                                        right: -9,
                                        child: AnimatedContainer(
                                          duration:
                                              const Duration(milliseconds: 220),
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 5,
                                            vertical: 1.5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? Colors.white
                                                : p.primary,
                                            borderRadius:
                                                BorderRadius.circular(99),
                                          ),
                                          child: Text(
                                            '$cartCount',
                                            style: TextStyle(
                                              color: isSelected
                                                  ? p.primaryEnd
                                                  : Colors.white,
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Floating Apple Liquid Glass side navigation rail for tablets & wide displays.
class LiquidGlassNavRail extends StatelessWidget {
  const LiquidGlassNavRail({
    super.key,
    required this.selectedIndex,
    required this.cartCount,
    required this.isDarkMode,
    required this.onSelect,
    required this.onToggleTheme,
    this.extended = false,
  });

  final int selectedIndex;
  final int cartCount;
  final bool isDarkMode;
  final ValueChanged<int> onSelect;
  final VoidCallback onToggleTheme;
  final bool extended;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return SafeArea(
      right: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 6, 14),
        child: LiquidGlassSurface(
          width: extended ? 204 : 88,
          borderRadius: 28,
          blurSigma: 26,
          strong: true,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Column(
            children: [
              // Seasonal Pizza Place Logo
              if (extended)
                Row(
                  children: [
                    const PizzaPlaceLogo(size: 46, showGlow: true),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pizza Place',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: p.textPrimary,
                              fontWeight: FontWeight.w900,
                              fontSize: 15,
                            ),
                          ),
                          Text(
                            'Go • Sri Lanka',
                            style: TextStyle(
                              color: p.primary,
                              fontWeight: FontWeight.w700,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                )
              else
                const PizzaPlaceLogo(size: 50, showGlow: true),
              const SizedBox(height: 24),

              // Destinations
              Expanded(
                child: ListView.separated(
                  itemCount: navDestinations.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final tab = navDestinations[index];
                    final isSelected = index == selectedIndex;
                    final showBadge = index == 2 && cartCount > 0;

                    return Semantics(
                      label: tab.label,
                      selected: isSelected,
                      button: true,
                      excludeSemantics: true,
                      child: GestureDetector(
                        key: ValueKey('nav_rail_${tab.label.toLowerCase()}'),
                        onTap: () => onSelect(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: EdgeInsets.symmetric(
                            horizontal: extended ? 14 : 0,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            gradient: isSelected ? p.primaryGradient : null,
                            color: isSelected
                                ? null
                                : p.glassHighlight.withValues(alpha: 0.04),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: isSelected ? p.primaryGlow : null,
                          ),
                          child: Row(
                            mainAxisAlignment: extended
                                ? MainAxisAlignment.start
                                : MainAxisAlignment.center,
                            children: [
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Icon(
                                    tab.icon,
                                    size: 23,
                                    color: isSelected
                                        ? Colors.white
                                        : p.navIconInactive,
                                  ),
                                  if (showBadge)
                                    Positioned(
                                      top: -6,
                                      right: -8,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 5,
                                          vertical: 1,
                                        ),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.white
                                              : p.primary,
                                          borderRadius:
                                              BorderRadius.circular(99),
                                        ),
                                        child: Text(
                                          '$cartCount',
                                          style: TextStyle(
                                            color: isSelected
                                                ? p.primaryEnd
                                                : Colors.white,
                                            fontSize: 9.5,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              if (extended) ...[
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    tab.label,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: isSelected
                                          ? Colors.white
                                          : p.textSecondary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Light / Dark Mode Switch at bottom of Rail
              GestureDetector(
                onTap: onToggleTheme,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: extended ? 14 : 0,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: p.surfaceElevated.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: p.glassEdge),
                  ),
                  child: Row(
                    mainAxisAlignment: extended
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.center,
                    children: [
                      Icon(
                        isDarkMode
                            ? Icons.light_mode_rounded
                            : Icons.dark_mode_rounded,
                        size: 20,
                        color: p.gold,
                      ),
                      if (extended) ...[
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            isDarkMode ? 'Light Mode' : 'Dark Mode',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: p.textPrimary,
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
