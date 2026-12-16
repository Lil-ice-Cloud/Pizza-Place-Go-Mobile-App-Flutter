import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/menu_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/app_header.dart';
import '../widgets/food_artwork.dart';
import '../widgets/liquid_glass.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);
    final cartItems = state.cartItems;

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: cartItems.isEmpty
              ? _EmptyCartView(onExplore: () => state.selectTab(0))
              : r.isTablet
                  ? _buildTabletLayout(context, state, r, p)
                  : _buildPhoneLayout(context, state, r, p),
        ),
      ],
    );
  }

  Widget _buildPhoneLayout(
    BuildContext context,
    AppState state,
    Responsive r,
    AppPalette p,
  ) {
    return ListView(
      padding: EdgeInsets.fromLTRB(
        r.horizontalPadding,
        6,
        r.horizontalPadding,
        r.bottomContentPadding,
      ),
      children: [
        ..._buildCartItemsList(state, p),
        _buildAddAnotherCravingButton(state, p),
        const SizedBox(height: 14),
        _buildPromoCard(context, state, p),
        const SizedBox(height: 14),
        _buildFulfillmentToggle(state, p),
        const SizedBox(height: 14),
        _buildAddressCard(context, state, p),
        const SizedBox(height: 16),
        _buildOrderSummaryCard(state, p),
        const SizedBox(height: 18),
        _buildPlaceOrderButton(context, state, p),
      ],
    );
  }

  Widget _buildTabletLayout(
    BuildContext context,
    AppState state,
    Responsive r,
    AppPalette p,
  ) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        r.horizontalPadding,
        8,
        r.horizontalPadding,
        20,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left pane: Cart Items + Promo Code
          Expanded(
            flex: 11,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                ..._buildCartItemsList(state, p),
                _buildAddAnotherCravingButton(state, p),
                const SizedBox(height: 14),
                _buildPromoCard(context, state, p),
              ],
            ),
          ),
          const SizedBox(width: 20),
          // Right pane: Fulfillment + Address + Summary + Place Order
          Expanded(
            flex: 9,
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                _buildFulfillmentToggle(state, p),
                const SizedBox(height: 14),
                _buildAddressCard(context, state, p),
                const SizedBox(height: 16),
                _buildOrderSummaryCard(state, p),
                const SizedBox(height: 18),
                _buildPlaceOrderButton(context, state, p),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCartItemsList(AppState state, AppPalette p) {
    final cartItems = state.cartItems;
    return List.generate(cartItems.length, (index) {
      final entry = cartItems[index];
      return LiquidGlassSurface(
        margin: const EdgeInsets.only(bottom: 12),
        borderRadius: 22,
        blurSigma: 18,
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            FoodPhoto(
              item: entry.item,
              size: 68,
              borderRadius: 14,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    entry.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    'Rs. ${entry.lineTotal}',
                    style: TextStyle(
                      color: p.primary,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Quantity stepper (- 1 +)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
              decoration: BoxDecoration(
                color: p.surfaceElevated.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: p.glassEdge),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _StepperButton(
                    icon: Icons.remove_rounded,
                    onTap: () => state.decrementCartItem(index),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                    child: Text(
                      '${entry.quantity}',
                      style: TextStyle(
                        color: p.textPrimary,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  _StepperButton(
                    icon: Icons.add_rounded,
                    accent: true,
                    onTap: () => state.incrementCartItem(index),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildAddAnotherCravingButton(AppState state, AppPalette p) {
    return GestureDetector(
      onTap: () => state.selectTab(0),
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: p.borderAccent,
          radius: 16,
        ),
        child: Container(
          height: 48,
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add_circle_outline_rounded,
                size: 18,
                color: p.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Add another craving',
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPromoCard(BuildContext context, AppState state, AppPalette p) {
    return LiquidGlassSurface(
      borderRadius: 20,
      blurSigma: 18,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _promoController,
                  textCapitalization: TextCapitalization.characters,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Promo code (FIRST30)',
                    prefixIcon: Icon(
                      Icons.local_offer_outlined,
                      size: 18,
                      color: p.textMuted,
                    ),
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 11,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {
                  final error = state.applyPromoCode(_promoController.text);
                  if (error != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(error)),
                    );
                  } else {
                    _promoController.clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Promo ${state.appliedPromoCode} applied!',
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    gradient: p.primaryGradient,
                    borderRadius: BorderRadius.circular(99),
                    boxShadow: p.primaryGlow,
                  ),
                  child: const Text(
                    'Apply',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (state.appliedPromoCode != null) ...[
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: p.freshBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.check_circle_rounded, size: 16, color: p.fresh),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '${state.appliedPromoCode} active • Saving Rs. ${state.discount}',
                      style: TextStyle(
                        color: p.fresh,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: state.removePromoCode,
                    child: Icon(Icons.close_rounded, size: 16, color: p.fresh),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFulfillmentToggle(AppState state, AppPalette p) {
    return LiquidGlassSurface(
      borderRadius: 16,
      blurSigma: 16,
      padding: const EdgeInsets.all(4),
      child: Row(
        children: OrderFulfillment.values.map((mode) {
          final active = state.fulfillment == mode;
          return Expanded(
            child: GestureDetector(
              onTap: () => state.setFulfillment(mode),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  gradient: active ? p.primaryGradient : null,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  mode.label,
                  style: TextStyle(
                    color: active ? Colors.white : p.textSecondary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, AppState state, AppPalette p) {
    final address = state.activeAddress;
    return LiquidGlassSurface(
      borderRadius: 20,
      blurSigma: 18,
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: p.primary.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.location_on_rounded,
              color: p.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  state.fulfillment == OrderFulfillment.dineIn
                      ? 'DINE-IN BRANCH:'
                      : 'DELIVER TO:',
                  style: TextStyle(
                    color: p.textMuted,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  state.fulfillment == OrderFulfillment.dineIn
                      ? address.branch
                      : address.street,
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  state.fulfillment == OrderFulfillment.dineIn
                      ? 'Open Mon–Sun • 11:00 AM – 10:00 PM'
                      : '${address.instructions} • ${address.branch}',
                  style: TextStyle(
                    color: p.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () => _showEditAddressDialog(context, state),
            child: Text(
              'Edit',
              style: TextStyle(
                color: p.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummaryCard(AppState state, AppPalette p) {
    return LiquidGlassSurface(
      borderRadius: 22,
      blurSigma: 20,
      strong: true,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Order Summary',
            style: TextStyle(
              color: p.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          _SummaryRow(label: 'Subtotal', value: 'Rs. ${state.subtotal}'),
          if (state.fulfillment == OrderFulfillment.delivery) ...[
            const SizedBox(height: 9),
            _SummaryRow(
              label: 'Delivery Fee',
              value: 'Rs. ${state.deliveryFee}',
            ),
            const SizedBox(height: 9),
            _SummaryRow(label: 'Tax', value: 'Rs. ${state.tax}'),
          ] else ...[
            const SizedBox(height: 9),
            _SummaryRow(
              label: 'Service Charge (10% Dine-In)',
              value: 'Rs. ${state.serviceCharge}',
            ),
          ],
          if (state.discount > 0) ...[
            const SizedBox(height: 9),
            _SummaryRow(
              label: 'Promo (${state.appliedPromoCode})',
              value: '- Rs. ${state.discount}',
              valueColor: p.fresh,
            ),
          ],
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Divider(color: p.border, height: 1),
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Total',
                  style: TextStyle(
                    color: p.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Text(
                'Rs. ${state.total}',
                style: TextStyle(
                  color: p.primary,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceOrderButton(
    BuildContext context,
    AppState state,
    AppPalette p,
  ) {
    return GestureDetector(
      onTap: () {
        final order = state.placeOrder();
        if (order != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Order ${order.orderId} placed! +50 Pizza Points earned.',
              ),
            ),
          );
        }
      },
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          gradient: p.primaryGradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: p.primaryGlow,
        ),
        child: Row(
          children: [
            const Expanded(
              child: Text(
                'Place Order',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.5,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                'Rs. ${state.total}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showEditAddressDialog(BuildContext context, AppState state) {
    final p = context.palette;
    final streetCtrl = TextEditingController(text: state.activeAddress.street);
    final noteCtrl =
        TextEditingController(text: state.activeAddress.instructions);
    var selectedBranch = state.activeAddress.branch;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return LiquidGlassSurface(
              borderRadius: 28,
              strong: true,
              blurSigma: 26,
              padding: EdgeInsets.fromLTRB(
                20,
                16,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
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
                    'Edit Delivery Address',
                    style: TextStyle(
                      color: p.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: streetCtrl,
                    style: TextStyle(color: p.textPrimary),
                    decoration: const InputDecoration(
                      labelText: 'Street Address',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: noteCtrl,
                    style: TextStyle(color: p.textPrimary),
                    decoration: const InputDecoration(
                      labelText: 'Delivery Instructions',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Nearest Pizza Place Go Branch',
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: MockData.branches.map((branch) {
                      final isChosen = selectedBranch == branch;
                      return GestureDetector(
                        onTap: () =>
                            setModalState(() => selectedBranch = branch),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isChosen ? p.surfaceWarm : p.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isChosen ? p.primary : p.border,
                            ),
                          ),
                          child: Text(
                            branch,
                            style: TextStyle(
                              color: isChosen ? p.primary : p.textSecondary,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: p.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: () {
                        if (streetCtrl.text.trim().isNotEmpty) {
                          state.updateActiveAddress(
                            street: streetCtrl.text.trim(),
                            instructions: noteCtrl.text.trim().isEmpty
                                ? 'Leave at door'
                                : noteCtrl.text.trim(),
                            branch: selectedBranch,
                          );
                        }
                        Navigator.pop(context);
                      },
                      child: const Text(
                        'Save Address',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.onTap,
    this.accent = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: accent ? p.primary : p.surface,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 16,
          color: accent ? Colors.white : p.textPrimary,
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: p.textSecondary,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? p.textPrimary,
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _EmptyCartView extends StatelessWidget {
  const _EmptyCartView({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Center(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(32, 0, 32, 96),
        child: LiquidGlassSurface(
          borderRadius: 26,
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  color: p.surfaceWarm,
                  shape: BoxShape.circle,
                  border: Border.all(color: p.borderAccent),
                ),
                child: Icon(
                  Icons.shopping_cart_outlined,
                  color: p.primary,
                  size: 38,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Your cart is empty',
                style: TextStyle(
                  color: p.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Craving a wood-fired Super Supreme, hot Cheese Kottu, or Biriyani Sawan?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: p.textSecondary,
                  fontSize: 13.5,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 22),
              GestureDetector(
                onTap: onExplore,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 26,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    gradient: p.primaryGradient,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: p.primaryGlow,
                  ),
                  child: const Text(
                    'Browse Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14.5,
                    ),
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

class _DashedBorderPainter extends CustomPainter {
  const _DashedBorderPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;

    for (final metric in path.computeMetrics()) {
      var dist = 0.0;
      const dash = 6.0;
      const gap = 4.5;
      while (dist < metric.length) {
        final next = (dist + dash).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(dist, next), paint);
        dist += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
