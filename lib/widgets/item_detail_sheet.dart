import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import 'food_artwork.dart';
import 'liquid_glass.dart';

Future<void> showItemDetailSheet(BuildContext context, MenuItem item) {
  final isTablet = Responsive.of(context).isTablet;
  if (isTablet) {
    return showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.55),
      builder: (_) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Material(
            color: Colors.transparent,
            child: _ItemDetailSheet(item: item, isDialog: true),
          ),
        ),
      ),
    );
  }
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _ItemDetailSheet(item: item, isDialog: false),
  );
}

class _ItemDetailSheet extends StatefulWidget {
  const _ItemDetailSheet({required this.item, required this.isDialog});

  final MenuItem item;
  final bool isDialog;

  @override
  State<_ItemDetailSheet> createState() => _ItemDetailSheetState();
}

class _ItemDetailSheetState extends State<_ItemDetailSheet> {
  static const _crusts = [
    'Wood-Fired Thin',
    'Classic Hand-Tossed',
    'Cheese Burst',
  ];

  int _selectedOption = 0;
  int _selectedCrust = 0;
  int _quantity = 1;

  bool get _isPizza => widget.item.category == MenuCategory.pizza;

  List<PriceOption> get _options => widget.item.sizeOptions.isNotEmpty
      ? widget.item.sizeOptions
      : [PriceOption(label: 'Standard', price: widget.item.price)];

  int get _unitPrice => _options[_selectedOption].price;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final isFav = state.isFavorite(widget.item.id);

    return LiquidGlassSurface(
      borderRadius: widget.isDialog ? 28 : 30,
      strong: true,
      blurSigma: 28,
      borderColor: p.borderAccent,
      margin: widget.isDialog ? const EdgeInsets.all(24) : EdgeInsets.zero,
      padding: EdgeInsets.fromLTRB(
        20,
        14,
        20,
        widget.isDialog ? 20 : MediaQuery.of(context).viewPadding.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!widget.isDialog)
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: p.border,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FoodPhoto(
                  item: widget.item,
                  size: 96,
                  borderRadius: 20,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (widget.item.badge != null)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: widget.item.isVeg
                                    ? p.freshBg
                                    : widget.item.isSeafood
                                        ? p.seafoodBg
                                        : p.goldBg,
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                widget.item.badge!,
                                style: TextStyle(
                                  color: widget.item.isVeg
                                      ? p.fresh
                                      : widget.item.isSeafood
                                          ? p.seafood
                                          : p.gold,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star_rounded, color: p.gold, size: 16),
                              const SizedBox(width: 3),
                              Text(
                                widget.item.rating.toStringAsFixed(1),
                                style: TextStyle(
                                  color: p.textPrimary,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.item.name,
                        style: TextStyle(
                          color: p.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        widget.item.subCategory,
                        style: TextStyle(
                          color: p.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.item.description,
                        style: TextStyle(
                          color: p.textSecondary,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => state.toggleFavorite(widget.item.id),
                  icon: Icon(
                    isFav
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFav ? p.primary : p.textSecondary,
                  ),
                ),
              ],
            ),

            // Size / Portion / Bottle selector from real menu pricing
            if (_options.length > 1) ...[
              const SizedBox(height: 20),
              Text(
                'Choose Portion / Size',
                style: TextStyle(
                  color: p.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: List.generate(_options.length, (i) {
                  final selected = _selectedOption == i;
                  final opt = _options[i];
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedOption = i),
                      child: Container(
                        margin: EdgeInsets.only(
                          right: i == _options.length - 1 ? 0 : 10,
                        ),
                        padding: const EdgeInsets.symmetric(
                          vertical: 11,
                          horizontal: 6,
                        ),
                        decoration: BoxDecoration(
                          gradient: selected ? p.primaryGradient : null,
                          color: selected
                              ? null
                              : p.surfaceElevated.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: selected ? Colors.transparent : p.border,
                          ),
                          boxShadow: selected ? p.primaryGlow : null,
                        ),
                        child: Column(
                          children: [
                            Text(
                              opt.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: selected ? Colors.white : p.textPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Rs. ${opt.price}',
                              style: TextStyle(
                                color: selected
                                    ? Colors.white.withValues(alpha: 0.9)
                                    : p.primary,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],

            if (_isPizza) ...[
              const SizedBox(height: 16),
              Text(
                'Crust Style',
                style: TextStyle(
                  color: p.textPrimary,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(_crusts.length, (i) {
                  final selected = _selectedCrust == i;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCrust = i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? p.surfaceWarm
                            : p.surfaceElevated.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: selected ? p.primary : p.border,
                        ),
                      ),
                      child: Text(
                        _crusts[i],
                        style: TextStyle(
                          color: selected ? p.primary : p.textSecondary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],

            const SizedBox(height: 22),
            Row(
              children: [
                // Quantity control
                Container(
                  decoration: BoxDecoration(
                    color: p.surfaceElevated.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: p.border),
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: _quantity > 1
                            ? () => setState(() => _quantity--)
                            : null,
                        icon: Icon(
                          Icons.remove_rounded,
                          color: _quantity > 1 ? p.textPrimary : p.textMuted,
                          size: 18,
                        ),
                      ),
                      Text(
                        '$_quantity',
                        style: TextStyle(
                          color: p.textPrimary,
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                        ),
                      ),
                      IconButton(
                        onPressed: () => setState(() => _quantity++),
                        icon: Icon(
                          Icons.add_rounded,
                          color: p.primary,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      final chosenSize = _options[_selectedOption].label;
                      final note = _isPizza
                          ? '$chosenSize • ${_crusts[_selectedCrust]}'
                          : _options.length > 1
                              ? '$chosenSize • ${widget.item.subCategory}'
                              : widget.item.shortNote;
                      state.addToCart(
                        widget.item,
                        quantity: _quantity,
                        customization: note,
                        unitPriceOverride: _unitPrice,
                      );
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Added $_quantity× ${widget.item.name} ($chosenSize) to cart',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Container(
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: p.primaryGradient,
                        borderRadius: BorderRadius.circular(18),
                        boxShadow: p.primaryGlow,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'Add to Cart',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              'Rs. ${_unitPrice * _quantity}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
