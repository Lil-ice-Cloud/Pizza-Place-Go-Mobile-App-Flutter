import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/brand_logo.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/liquid_glass.dart';
import 'cart_screen.dart';
import 'explore_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';
import 'track_order_screen.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const _screens = [
    HomeScreen(),
    ExploreScreen(),
    CartScreen(),
    TrackOrderScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);

    return Scaffold(
      backgroundColor: p.background,
      extendBody: true,
      body: LiquidGlassBackdrop(
        isFestive: SeasonalBrand.isDecember(),
        child: r.isTablet
            ? Row(
                children: [
                  LiquidGlassNavRail(
                    selectedIndex: state.selectedTab,
                    cartCount: state.cartItemCount,
                    isDarkMode: state.isWebDarkTheme,
                    extended: r.isWideTablet,
                    onSelect: state.selectTab,
                    onToggleTheme: state.toggleThemeMode,
                  ),
                  Expanded(
                    child: SafeArea(
                      left: false,
                      child: _AnimatedTabContent(
                        selectedIndex: state.selectedTab,
                        children: _screens,
                      ),
                    ),
                  ),
                ],
              )
            : Stack(
                children: [
                  SafeArea(
                    bottom: false,
                    child: _AnimatedTabContent(
                      selectedIndex: state.selectedTab,
                      children: _screens,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: FloatingPillNavBar(
                      selectedIndex: state.selectedTab,
                      cartCount: state.cartItemCount,
                      onSelect: state.selectTab,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

/// Smoothly animates between tabs with a directional slide + fade while keeping
/// each screen's scroll and input state alive inside an [IndexedStack].
class _AnimatedTabContent extends StatefulWidget {
  const _AnimatedTabContent({
    required this.selectedIndex,
    required this.children,
  });

  final int selectedIndex;
  final List<Widget> children;

  @override
  State<_AnimatedTabContent> createState() => _AnimatedTabContentState();
}

class _AnimatedTabContentState extends State<_AnimatedTabContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  double _direction = 1.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 260),
      value: 1.0,
    );
    _configureAnimations();
  }

  void _configureAnimations() {
    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );
    _fade = Tween<double>(begin: 0.35, end: 1.0).animate(curved);
    _slide = Tween<Offset>(
      begin: Offset(0.045 * _direction, 0),
      end: Offset.zero,
    ).animate(curved);
  }

  @override
  void didUpdateWidget(covariant _AnimatedTabContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _direction = widget.selectedIndex > oldWidget.selectedIndex ? 1.0 : -1.0;
      _configureAnimations();
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: IndexedStack(
          index: widget.selectedIndex,
          children: widget.children,
        ),
      ),
    );
  }
}
