import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/app_header.dart';
import '../widgets/brand_logo.dart';
import '../widgets/food_artwork.dart';
import '../widgets/liquid_glass.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: r.isTablet
              ? Padding(
                  padding: EdgeInsets.fromLTRB(
                    r.horizontalPadding,
                    10,
                    r.horizontalPadding,
                    24,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left column: Identity + Pizza Points + Sign Out
                      Expanded(
                        flex: 9,
                        child: ListView(
                          children: [
                            _buildIdentityHeader(state, p),
                            const SizedBox(height: 20),
                            _buildPizzaPointsCard(state, p),
                            const SizedBox(height: 18),
                            _buildSignOutButton(state, p),
                          ],
                        ),
                      ),
                      const SizedBox(width: 22),
                      // Right column: Account Menu & Branches
                      Expanded(
                        flex: 11,
                        child: ListView(
                          children: [
                            _buildMenuCard(context, state, p),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              : ListView(
                  padding: EdgeInsets.fromLTRB(
                    r.horizontalPadding,
                    8,
                    r.horizontalPadding,
                    r.bottomContentPadding,
                  ),
                  children: [
                    _buildIdentityHeader(state, p),
                    const SizedBox(height: 20),
                    _buildPizzaPointsCard(state, p),
                    const SizedBox(height: 18),
                    _buildMenuCard(context, state, p),
                    const SizedBox(height: 18),
                    _buildSignOutButton(state, p),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildIdentityHeader(AppState state, AppPalette p) {
    return Center(
      child: Column(
        children: [
          const PlaceholderProfileAvatar(size: 98),
          const SizedBox(height: 12),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: Text(
                  state.userName,
                  key: const ValueKey('profile_user_name'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.3,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                key: const ValueKey('profile_randomize_name'),
                onTap: state.randomizeUserName,
                child: Tooltip(
                  message: 'Randomize name',
                  child: Icon(
                    Icons.casino_outlined,
                    size: 19,
                    color: p.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            'Member since 2023',
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          const PizzaClubBadge(),
        ],
      ),
    );
  }

  Widget _buildPizzaPointsCard(AppState state, AppPalette p) {
    final remaining = state.pointsRemaining;
    return LiquidGlassSurface(
      borderRadius: 24,
      blurSigma: 22,
      gradient: p.dealCardGradient,
      borderColor: p.borderAccent,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PIZZA POINTS',
                      style: TextStyle(
                        color: p.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '${state.pizzaPoints}',
                          style: TextStyle(
                            color: p.primary,
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'pts',
                          style: TextStyle(
                            color: p.textSecondary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  gradient: p.primaryGradient,
                  shape: BoxShape.circle,
                  boxShadow: p.primaryGlow,
                ),
                child: const Icon(
                  Icons.local_pizza_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: Text(
                  remaining > 0 ? '$remaining pts to go!' : 'Reward unlocked!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Free Pizza',
                style: TextStyle(
                  color: p.primary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: Stack(
              children: [
                Container(
                  height: 9,
                  color: p.isDark
                      ? const Color(0xFF2B221D)
                      : const Color(0xFFE9DBD4),
                ),
                FractionallySizedBox(
                  widthFactor: state.pointsProgress,
                  child: Container(
                    height: 9,
                    decoration: BoxDecoration(
                      gradient: p.primaryGradient,
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, AppState state, AppPalette p) {
    return LiquidGlassSurface(
      borderRadius: 24,
      blurSigma: 20,
      child: Column(
        children: [
          _ProfileMenuRow(
            icon: Icons.history_rounded,
            title: 'Order History',
            trailingText: '${state.orderHistory.length}',
            onTap: () => _showOrderHistorySheet(context, state),
          ),
          _DividerLine(color: p.border),
          _ProfileMenuRow(
            icon: Icons.location_on_outlined,
            title: 'My Addresses',
            onTap: () => _showAddressesSheet(context, state),
          ),
          _DividerLine(color: p.border),
          _ProfileMenuRow(
            icon: Icons.storefront_rounded,
            title: 'Branches & Oven Hours',
            trailingText: '2',
            onTap: () => _showBranchesSheet(context),
          ),
          _DividerLine(color: p.border),
          _ProfileMenuRow(
            icon: Icons.credit_card_rounded,
            title: 'Payment Methods',
            trailingText: state.selectedPaymentMethod.split(' ').first,
            onTap: () => _showPaymentSheet(context, state),
          ),
          _DividerLine(color: p.border),
          _ProfileMenuRow(
            icon: Icons.favorite_rounded,
            iconColor: p.primary,
            title: 'Favorites',
            trailingText: '${state.favoriteIds.length}',
            onTap: () => _showFavoritesSheet(context, state),
          ),
          _DividerLine(color: p.border),
          _ProfileMenuRow(
            icon: Icons.notifications_active_outlined,
            title: 'Notifications',
            showDot: state.notificationsEnabled,
            onTap: () {
              state.setNotificationsEnabled(!state.notificationsEnabled);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    state.notificationsEnabled
                        ? 'Order & deal notifications enabled'
                        : 'Notifications paused',
                  ),
                ),
              );
            },
          ),
          _DividerLine(color: p.border),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: p.surfaceElevated.withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    state.isWebDarkTheme
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    color: p.primary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Appearance Mode',
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        state.isWebDarkTheme
                            ? 'Dark Mode • Liquid Glass'
                            : 'Light Mode • Liquid Glass',
                        style: TextStyle(
                          color: p.textMuted,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  key: const ValueKey('profile_theme_switch'),
                  value: state.isWebDarkTheme,
                  activeTrackColor: p.primary,
                  onChanged: (_) => state.toggleThemeMode(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignOutButton(AppState state, AppPalette p) {
    return Center(
      child: TextButton.icon(
        onPressed: state.signOut,
        icon: Icon(
          Icons.logout_rounded,
          size: 19,
          color: p.textSecondary,
        ),
        label: Text(
          'Sign Out',
          style: TextStyle(
            color: p.textSecondary,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  void _showBranchesSheet(BuildContext context) {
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
              Text(
                'Pizza Place Go Branches',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...MockData.branchDetails.map(
                (b) => LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 10),
                  borderRadius: 16,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        b.name,
                        style: TextStyle(
                          color: p.primary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        b.address,
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${b.hours} • ${b.phones}',
                        style: TextStyle(
                          color: p.textSecondary,
                          fontSize: 12,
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

  void _showOrderHistorySheet(BuildContext context, AppState state) {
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
              Text(
                'Order History • Quick 1-Tap Reorder',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...state.orderHistory.map(
                (order) => LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 10),
                  borderRadius: 16,
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${order.orderId} • ${order.statusStep.label}',
                              style: TextStyle(
                                color: p.textPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${order.dateLabel} • ${order.branchName}',
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Rs. ${order.total}',
                              style: TextStyle(
                                color: p.primary,
                                fontWeight: FontWeight.w800,
                                fontSize: 13.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          state.reorder(order);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Loaded ${order.orderId} into your cart!',
                              ),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            gradient: p.primaryGradient,
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Text(
                            'Reorder',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 12.5,
                            ),
                          ),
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

  void _showAddressesSheet(BuildContext context, AppState state) {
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
              Text(
                'Saved Addresses',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...state.addresses.map((addr) {
                final isSelected = addr.id == state.activeAddress.id;
                return LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 10),
                  borderRadius: 16,
                  borderColor: isSelected ? p.primary : p.glassEdge,
                  child: ListTile(
                    leading: Icon(
                      Icons.location_on_rounded,
                      color: isSelected ? p.primary : p.textMuted,
                    ),
                    title: Text(
                      '${addr.label} — ${addr.street}',
                      style: TextStyle(
                        color: p.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    subtitle: Text(
                      '${addr.instructions} • ${addr.branch}',
                      style: TextStyle(color: p.textSecondary, fontSize: 12),
                    ),
                    trailing: isSelected
                        ? Icon(Icons.check_circle_rounded, color: p.primary)
                        : null,
                    onTap: () {
                      state.selectAddress(addr.id);
                      Navigator.pop(context);
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showPaymentSheet(BuildContext context, AppState state) {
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
              Text(
                'Payment Methods',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...MockData.paymentMethods.map((method) {
                final selected = method == state.selectedPaymentMethod;
                return LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 10),
                  borderRadius: 16,
                  borderColor: selected ? p.primary : p.glassEdge,
                  child: ListTile(
                    leading: Icon(
                      Icons.credit_card_rounded,
                      color: selected ? p.primary : p.textMuted,
                    ),
                    title: Text(
                      method,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    trailing: selected
                        ? Icon(Icons.check_circle_rounded, color: p.primary)
                        : null,
                    onTap: () {
                      state.selectPaymentMethod(method);
                      Navigator.pop(context);
                    },
                  ),
                );
              }),
            ],
          ),
        );
      },
    );
  }

  void _showFavoritesSheet(BuildContext context, AppState state) {
    final p = context.palette;
    final favs = state.favoriteItems;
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
          child: SingleChildScrollView(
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
                Text(
                  'Favorite Dishes',
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                if (favs.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      'Tap the heart icon on any dish to save it here.',
                      style: TextStyle(color: p.textSecondary),
                    ),
                  )
                else
                  ...favs.map(
                    (item) => LiquidGlassSurface(
                      margin: const EdgeInsets.only(bottom: 10),
                      borderRadius: 16,
                      padding: const EdgeInsets.all(10),
                      child: Row(
                        children: [
                          FoodPhoto(
                            item: item,
                            size: 54,
                            borderRadius: 12,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.name,
                                  style: TextStyle(
                                    color: p.textPrimary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Rs. ${item.price}',
                                  style: TextStyle(
                                    color: p.primary,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              state.addToCart(item);
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Added ${item.name} to cart'),
                                ),
                              );
                            },
                            icon: Icon(
                              Icons.add_circle_rounded,
                              color: p.primary,
                              size: 28,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ProfileMenuRow extends StatelessWidget {
  const _ProfileMenuRow({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.trailingText,
    this.showDot = false,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final String? trailingText;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: p.surfaceElevated.withValues(alpha: 0.75),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    color: iconColor ?? p.textSecondary,
                    size: 20,
                  ),
                ),
                if (showDot)
                  Positioned(
                    top: 1,
                    right: 1,
                    child: Container(
                      width: 9,
                      height: 9,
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
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            if (trailingText != null)
              Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                decoration: BoxDecoration(
                  color: p.surfaceElevated.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(99),
                ),
                child: Text(
                  trailingText!,
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            Icon(
              Icons.chevron_right_rounded,
              color: p.textMuted,
              size: 21,
            ),
          ],
        ),
      ),
    );
  }
}

class _DividerLine extends StatelessWidget {
  const _DividerLine({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Divider(color: color, height: 1),
    );
  }
}
