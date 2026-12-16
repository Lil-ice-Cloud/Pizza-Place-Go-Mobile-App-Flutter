import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/app_header.dart';
import '../widgets/delivery_map_view.dart';
import '../widgets/food_artwork.dart';
import '../widgets/liquid_glass.dart';

class TrackOrderScreen extends StatelessWidget {
  const TrackOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);
    final order = state.activeOrder;

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: r.isTablet
              ? Padding(
                  padding: EdgeInsets.fromLTRB(
                    r.horizontalPadding,
                    8,
                    r.horizontalPadding,
                    20,
                  ),
                  child: Row(
                    children: [
                      // Left: Stylized Live Delivery Map framed in glass
                      Expanded(
                        flex: 11,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: DeliveryMapView(
                            statusStep: order.statusStep,
                            branchName: order.branchName,
                          ),
                        ),
                      ),
                      const SizedBox(width: 20),
                      // Right: Liquid Glass Status + Rider Panel
                      Expanded(
                        flex: 9,
                        child: Center(
                          child: SingleChildScrollView(
                            child: _buildStatusSheet(
                              context,
                              state,
                              order,
                              p,
                              isTabletCard: true,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Stack(
                  children: [
                    Positioned.fill(
                      bottom: 240,
                      child: DeliveryMapView(
                        statusStep: order.statusStep,
                        branchName: order.branchName,
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: _buildStatusSheet(
                        context,
                        state,
                        order,
                        p,
                        isTabletCard: false,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _buildStatusSheet(
    BuildContext context,
    AppState state,
    OrderRecord order,
    AppPalette p, {
    required bool isTabletCard,
  }) {
    return LiquidGlassSurface(
      width: double.infinity,
      borderRadius: isTabletCard ? 28 : 30,
      blurSigma: 26,
      strong: true,
      borderColor: p.borderAccent,
      padding: EdgeInsets.fromLTRB(
        22,
        14,
        22,
        isTabletCard ? 22 : 108,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!isTabletCard) ...[
            Container(
              width: 44,
              height: 4,
              decoration: BoxDecoration(
                color: p.border,
                borderRadius: BorderRadius.circular(99),
              ),
            ),
            const SizedBox(height: 14),
          ],
          Text(
            'ESTIMATED ARRIVAL',
            style: TextStyle(
              color: p.textMuted,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            order.estimatedArrival,
            style: TextStyle(
              color: p.primary,
              fontSize: 23,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            'Order ${order.orderId} • ${order.items.length} item(s) • Rs. ${order.total}',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),

          // Interactive 4-Step Delivery Timeline
          _OrderProgressStepper(
            currentStep: order.statusStep,
            onSelectStep: state.setOrderStatusStep,
          ),
          const SizedBox(height: 20),

          // Your Rider Liquid Glass Card
          LiquidGlassSurface(
            borderRadius: 20,
            blurSigma: 16,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                const RiderAvatarArtwork(size: 48),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Rider',
                        style: TextStyle(
                          color: p.textMuted,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        order.riderName,
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Icon(Icons.star_rounded, color: p.gold, size: 15),
                          const SizedBox(width: 4),
                          Text(
                            order.riderRating.toStringAsFixed(1),
                            style: TextStyle(
                              color: p.textSecondary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Chat with rider button
                LiquidGlassIconButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  iconColor: p.primary,
                  onTap: () => _showRiderChatSheet(context, order.riderName),
                ),
                const SizedBox(width: 10),
                // Call rider glowing CTA
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Calling rider ${order.riderName} (+94 71 0466 566)...',
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      gradient: p.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: p.primaryGlow,
                    ),
                    child: const Icon(
                      Icons.call_rounded,
                      color: Colors.white,
                      size: 20,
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

  void _showRiderChatSheet(BuildContext context, String riderName) {
    final p = context.palette;
    final quickNotes = [
      'Please leave the order at the front door.',
      'I am waiting near the main gate on Airport Rd.',
      'Please include extra chili flakes & ketchup!',
    ];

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
                'Quick Message to $riderName',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...quickNotes.map(
                (msg) => LiquidGlassSurface(
                  margin: const EdgeInsets.only(bottom: 9),
                  borderRadius: 14,
                  child: ListTile(
                    title: Text(
                      msg,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 13.5,
                      ),
                    ),
                    trailing: Icon(
                      Icons.send_rounded,
                      color: p.primary,
                      size: 18,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Sent to $riderName: "$msg"')),
                      );
                    },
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

class _OrderProgressStepper extends StatelessWidget {
  const _OrderProgressStepper({
    required this.currentStep,
    required this.onSelectStep,
  });

  final OrderStatusStep currentStep;
  final ValueChanged<OrderStatusStep> onSelectStep;

  static const _icons = [
    Icons.check_rounded,
    Icons.local_pizza_rounded,
    Icons.delivery_dining_rounded,
    Icons.home_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final activeIdx = currentStep.index;

    return Column(
      children: [
        SizedBox(
          height: 50,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: List.generate(3, (i) {
                    final completed = i < activeIdx;
                    return Expanded(
                      child: Container(
                        height: 3.5,
                        decoration: BoxDecoration(
                          gradient: completed ? p.primaryGradient : null,
                          color: completed ? null : p.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(OrderStatusStep.values.length, (i) {
                  final step = OrderStatusStep.values[i];
                  final isCurrent = i == activeIdx;
                  final isDone = i < activeIdx;

                  return GestureDetector(
                    onTap: () => onSelectStep(step),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: isCurrent ? 46 : 32,
                      height: isCurrent ? 46 : 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: (isCurrent || isDone)
                            ? p.primaryGradient
                            : null,
                        color: (isCurrent || isDone)
                            ? null
                            : p.surfaceElevated,
                        border: Border.all(
                          color: isCurrent
                              ? p.gold.withValues(alpha: 0.75)
                              : (isDone ? Colors.transparent : p.border),
                          width: isCurrent ? 2.5 : 1.4,
                        ),
                        boxShadow: isCurrent ? p.primaryGlow : null,
                      ),
                      child: Icon(
                        _icons[i],
                        size: isCurrent ? 23 : 16,
                        color: (isCurrent || isDone)
                            ? Colors.white
                            : p.textMuted,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          currentStep.label,
          style: TextStyle(
            color: p.primary,
            fontSize: 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}
