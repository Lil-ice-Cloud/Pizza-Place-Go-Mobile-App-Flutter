import 'package:flutter/material.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import 'food_artwork.dart';
import 'liquid_glass.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        r.horizontalPadding,
        12,
        r.horizontalPadding,
        10,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => state.selectTab(4),
            child: const PlaceholderProfileAvatar(size: 44),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Good Morning!',
                  style: TextStyle(
                    color: p.isDark ? p.gold : p.crimson,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  state.userName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
              ],
            ),
          ),
          // Quick Liquid Glass Light / Dark Mode Switch
          LiquidGlassIconButton(
            key: const ValueKey('header_theme_toggle'),
            icon: state.isWebDarkTheme
                ? Icons.light_mode_rounded
                : Icons.dark_mode_rounded,
            iconColor: p.isDark ? p.gold : p.crimson,
            tooltip: state.isWebDarkTheme
                ? 'Switch to Light Mode'
                : 'Switch to Dark Mode',
            onTap: state.toggleThemeMode,
          ),
          const SizedBox(width: 8),
          LiquidGlassIconButton(
            icon: Icons.notifications_none_rounded,
            showDot: state.notificationsEnabled,
            tooltip: 'Notifications',
            onTap: () => _showNotificationsSheet(context, state),
          ),
        ],
      ),
    );
  }

  void _showNotificationsSheet(BuildContext context, AppState state) {
    final p = context.palette;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return LiquidGlassSurface(
          borderRadius: 28,
          strong: true,
          blurSigma: 26,
          padding: EdgeInsets.fromLTRB(
            20,
            14,
            20,
            MediaQuery.of(context).viewPadding.bottom + 20,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.border,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Notifications',
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    '${state.notifications.length} alerts',
                    style: TextStyle(
                      color: p.primary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              ...state.notifications.map(
                (item) => LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 10),
                  borderRadius: 16,
                  padding: const EdgeInsets.all(14),
                  borderColor: item.isUnread ? p.borderAccent : p.glassEdge,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: p.primary.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.local_fire_department_rounded,
                          color: p.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.title,
                                    style: TextStyle(
                                      color: p.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                Text(
                                  item.timeAgo,
                                  style: TextStyle(
                                    color: p.textMuted,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.body,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                          ],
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
