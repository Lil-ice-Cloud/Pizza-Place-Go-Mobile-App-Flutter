import 'package:flutter/material.dart';

/// Design tokens supporting both:
/// - **Dark Mode (Web Flame Theme + Liquid Glass):** deep obsidian canvas,
///   luminous flame-orange gradients, warm charcoal translucent glass, and ember glows.
/// - **Light Mode (Figma Crimson/Warm Frost + Liquid Glass):** pearlescent ivory canvas,
///   milky frosted glass panels with crisp white specular rims, and vibrant crimson-flame accents.
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.isDark,
    required this.background,
    required this.surface,
    required this.surfaceElevated,
    required this.surfaceWarm,
    required this.inputFill,
    required this.border,
    required this.borderAccent,
    required this.glassTint,
    required this.glassTintStrong,
    required this.glassHighlight,
    required this.glassEdge,
    required this.orbPrimary,
    required this.orbSecondary,
    required this.orbTertiary,
    required this.primary,
    required this.primaryEnd,
    required this.crimson,
    required this.gold,
    required this.goldBg,
    required this.fresh,
    required this.freshBg,
    required this.seafood,
    required this.seafoodBg,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.navBarBg,
    required this.navIconInactive,
    required this.shadowColor,
    required this.mapBg,
    required this.mapRoad,
    required this.mapBlock,
  });

  final bool isDark;
  final Color background;
  final Color surface;
  final Color surfaceElevated;
  final Color surfaceWarm;
  final Color inputFill;
  final Color border;
  final Color borderAccent;
  final Color glassTint;
  final Color glassTintStrong;
  final Color glassHighlight;
  final Color glassEdge;
  final Color orbPrimary;
  final Color orbSecondary;
  final Color orbTertiary;
  final Color primary;
  final Color primaryEnd;
  final Color crimson;
  final Color gold;
  final Color goldBg;
  final Color fresh;
  final Color freshBg;
  final Color seafood;
  final Color seafoodBg;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color navBarBg;
  final Color navIconInactive;
  final Color shadowColor;
  final Color mapBg;
  final Color mapRoad;
  final Color mapBlock;

  LinearGradient get primaryGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primary, primaryEnd],
      );

  LinearGradient get promoBannerGradient => isDark
      ? const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xE6FF6A00),
            Color(0xE6C82814),
            Color(0xE6640F0F),
          ],
        )
      : const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xF0E63935),
            Color(0xF0C61D1D),
            Color(0xF08B1111),
          ],
        );

  LinearGradient get dealCardGradient => isDark
      ? LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF331D10).withValues(alpha: 0.72),
            const Color(0xFF1A120E).withValues(alpha: 0.68),
          ],
        )
      : LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFFFFEFE3).withValues(alpha: 0.86),
            const Color(0xFFFFE2CF).withValues(alpha: 0.76),
          ],
        );

  List<BoxShadow> get primaryGlow => [
        BoxShadow(
          color: primary.withValues(alpha: isDark ? 0.40 : 0.30),
          blurRadius: 20,
          offset: const Offset(0, 7),
        ),
      ];

  List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: shadowColor,
          blurRadius: isDark ? 22 : 18,
          offset: const Offset(0, 8),
        ),
      ];

  /// Dark Mode: Pizza Place Go Website Obsidian + Flame Orange Liquid Glass.
  static const webDark = AppPalette(
    isDark: true,
    background: Color(0xFF0A0807),
    surface: Color(0xFF151210),
    surfaceElevated: Color(0xFF1E1916),
    surfaceWarm: Color(0xFF291A10),
    inputFill: Color(0xCC1A1614),
    border: Color(0xFF2D2521),
    borderAccent: Color(0xFF663B1A),
    glassTint: Color(0x9E191513),
    glassTintStrong: Color(0xC41C1714),
    glassHighlight: Color(0x36FFFFFF),
    glassEdge: Color(0x22FFFFFF),
    orbPrimary: Color(0x47FF6B00),
    orbSecondary: Color(0x36C81E1E),
    orbTertiary: Color(0x2BF59E0B),
    primary: Color(0xFFFF8C00),
    primaryEnd: Color(0xFFFF5500),
    crimson: Color(0xFFC81E1E),
    gold: Color(0xFFF59E0B),
    goldBg: Color(0xCC2D1E0B),
    fresh: Color(0xFF10B981),
    freshBg: Color(0xCC0D2B20),
    seafood: Color(0xFF38BDF8),
    seafoodBg: Color(0xCC0C2433),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFB4ABA3),
    textMuted: Color(0xFF7D746D),
    navBarBg: Color(0xB8181412),
    navIconInactive: Color(0xFFA0968E),
    shadowColor: Color(0x6E000000),
    mapBg: Color(0xFF12181A),
    mapRoad: Color(0xFF263033),
    mapBlock: Color(0xFF1A2225),
  );

  /// Light Mode: Airy Pearlescent Frosted Liquid Glass with Figma Crimson-Ember accents.
  static const figmaLight = AppPalette(
    isDark: false,
    background: Color(0xFFF6F1EE),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF3ECE8),
    surfaceWarm: Color(0xFFFFEFE6),
    inputFill: Color(0xCCFFFFFF),
    border: Color(0xFFE5DAD4),
    borderAccent: Color(0xFFF2B6A0),
    glassTint: Color(0xB8FFFFFF),
    glassTintStrong: Color(0xDBFFFFFF),
    glassHighlight: Color(0xEAFFFFFF),
    glassEdge: Color(0xAAFFFFFF),
    orbPrimary: Color(0x42FF7A33),
    orbSecondary: Color(0x33D32F2F),
    orbTertiary: Color(0x38FFB74D),
    primary: Color(0xFFD62828),
    primaryEnd: Color(0xFFFF5A1F),
    crimson: Color(0xFFB71C1C),
    gold: Color(0xFFD97706),
    goldBg: Color(0xE6FFF4DF),
    fresh: Color(0xFF059669),
    freshBg: Color(0xE6E4F8EF),
    seafood: Color(0xFF0284C7),
    seafoodBg: Color(0xE6E0F2FE),
    textPrimary: Color(0xFF1B1513),
    textSecondary: Color(0xFF5D534E),
    textMuted: Color(0xFF8C817B),
    navBarBg: Color(0xCCFFFFFF),
    navIconInactive: Color(0xFF6B605A),
    shadowColor: Color(0x1F572B1A),
    mapBg: Color(0xFF7FA19B),
    mapRoad: Color(0xFFF5F2EC),
    mapBlock: Color(0xFFE5E0D7),
  );

  @override
  AppPalette copyWith({
    bool? isDark,
    Color? background,
    Color? surface,
    Color? surfaceElevated,
    Color? surfaceWarm,
    Color? inputFill,
    Color? border,
    Color? borderAccent,
    Color? glassTint,
    Color? glassTintStrong,
    Color? glassHighlight,
    Color? glassEdge,
    Color? orbPrimary,
    Color? orbSecondary,
    Color? orbTertiary,
    Color? primary,
    Color? primaryEnd,
    Color? crimson,
    Color? gold,
    Color? goldBg,
    Color? fresh,
    Color? freshBg,
    Color? seafood,
    Color? seafoodBg,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? navBarBg,
    Color? navIconInactive,
    Color? shadowColor,
    Color? mapBg,
    Color? mapRoad,
    Color? mapBlock,
  }) {
    return AppPalette(
      isDark: isDark ?? this.isDark,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      surfaceWarm: surfaceWarm ?? this.surfaceWarm,
      inputFill: inputFill ?? this.inputFill,
      border: border ?? this.border,
      borderAccent: borderAccent ?? this.borderAccent,
      glassTint: glassTint ?? this.glassTint,
      glassTintStrong: glassTintStrong ?? this.glassTintStrong,
      glassHighlight: glassHighlight ?? this.glassHighlight,
      glassEdge: glassEdge ?? this.glassEdge,
      orbPrimary: orbPrimary ?? this.orbPrimary,
      orbSecondary: orbSecondary ?? this.orbSecondary,
      orbTertiary: orbTertiary ?? this.orbTertiary,
      primary: primary ?? this.primary,
      primaryEnd: primaryEnd ?? this.primaryEnd,
      crimson: crimson ?? this.crimson,
      gold: gold ?? this.gold,
      goldBg: goldBg ?? this.goldBg,
      fresh: fresh ?? this.fresh,
      freshBg: freshBg ?? this.freshBg,
      seafood: seafood ?? this.seafood,
      seafoodBg: seafoodBg ?? this.seafoodBg,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      navBarBg: navBarBg ?? this.navBarBg,
      navIconInactive: navIconInactive ?? this.navIconInactive,
      shadowColor: shadowColor ?? this.shadowColor,
      mapBg: mapBg ?? this.mapBg,
      mapRoad: mapRoad ?? this.mapRoad,
      mapBlock: mapBlock ?? this.mapBlock,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      isDark: t < 0.5 ? isDark : other.isDark,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      surfaceWarm: Color.lerp(surfaceWarm, other.surfaceWarm, t)!,
      inputFill: Color.lerp(inputFill, other.inputFill, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderAccent: Color.lerp(borderAccent, other.borderAccent, t)!,
      glassTint: Color.lerp(glassTint, other.glassTint, t)!,
      glassTintStrong: Color.lerp(glassTintStrong, other.glassTintStrong, t)!,
      glassHighlight: Color.lerp(glassHighlight, other.glassHighlight, t)!,
      glassEdge: Color.lerp(glassEdge, other.glassEdge, t)!,
      orbPrimary: Color.lerp(orbPrimary, other.orbPrimary, t)!,
      orbSecondary: Color.lerp(orbSecondary, other.orbSecondary, t)!,
      orbTertiary: Color.lerp(orbTertiary, other.orbTertiary, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryEnd: Color.lerp(primaryEnd, other.primaryEnd, t)!,
      crimson: Color.lerp(crimson, other.crimson, t)!,
      gold: Color.lerp(gold, other.gold, t)!,
      goldBg: Color.lerp(goldBg, other.goldBg, t)!,
      fresh: Color.lerp(fresh, other.fresh, t)!,
      freshBg: Color.lerp(freshBg, other.freshBg, t)!,
      seafood: Color.lerp(seafood, other.seafood, t)!,
      seafoodBg: Color.lerp(seafoodBg, other.seafoodBg, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      navBarBg: Color.lerp(navBarBg, other.navBarBg, t)!,
      navIconInactive: Color.lerp(navIconInactive, other.navIconInactive, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      mapBg: Color.lerp(mapBg, other.mapBg, t)!,
      mapRoad: Color.lerp(mapRoad, other.mapRoad, t)!,
      mapBlock: Color.lerp(mapBlock, other.mapBlock, t)!,
    );
  }
}

extension AppPaletteContext on BuildContext {
  AppPalette get palette =>
      Theme.of(this).extension<AppPalette>() ?? AppPalette.webDark;
}

class AppTheme {
  static ThemeData buildTheme({required bool isWebDark}) {
    final p = isWebDark ? AppPalette.webDark : AppPalette.figmaLight;
    final brightness = isWebDark ? Brightness.dark : Brightness.light;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: p.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: p.primary,
        onPrimary: Colors.white,
        secondary: p.gold,
        onSecondary: Colors.black,
        error: const Color(0xFFEF4444),
        onError: Colors.white,
        surface: p.surface,
        onSurface: p.textPrimary,
      ),
      extensions: [p],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: p.textPrimary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: p.surfaceElevated,
        contentTextStyle: TextStyle(
          color: p.textPrimary,
          fontWeight: FontWeight.w600,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: p.borderAccent),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: p.inputFill,
        hintStyle: TextStyle(color: p.textMuted, fontSize: 14),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: p.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: p.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: p.primary, width: 1.5),
        ),
      ),
    );
  }
}
