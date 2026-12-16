import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/app_header.dart';
import '../widgets/food_artwork.dart';
import '../widgets/item_detail_sheet.dart';
import '../widgets/liquid_glass.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);
    final deal = state.dealOfTheDay;
    final items = state.filteredExploreItems;

    return Column(
      children: [
        const AppHeader(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              r.horizontalPadding,
              6,
              r.horizontalPadding,
              r.bottomContentPadding,
            ),
            children: [
              // Filter pills (All, Popular, Veggie, Meat, Seafood, Sawan)
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: ExploreFilter.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 9),
                  itemBuilder: (context, index) {
                    final filter = ExploreFilter.values[index];
                    final selected = state.selectedExploreFilter == filter;
                    return GestureDetector(
                      onTap: () => state.selectExploreFilter(filter),
                      child: selected
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 9,
                              ),
                              decoration: BoxDecoration(
                                gradient: p.primaryGradient,
                                borderRadius: BorderRadius.circular(99),
                                boxShadow: p.primaryGlow,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                filter.label,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            )
                          : LiquidGlassSurface(
                              borderRadius: 99,
                              blurSigma: 14,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 8,
                              ),
                              child: Center(
                                child: Text(
                                  filter.label,
                                  style: TextStyle(
                                    color: p.textSecondary,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              // DEAL OF THE DAY Liquid Glass Featured Card
              GestureDetector(
                onTap: () => showItemDetailSheet(context, deal),
                child: LiquidGlassSurface(
                  borderRadius: 24,
                  blurSigma: 22,
                  gradient: p.dealCardGradient,
                  borderColor: p.borderAccent,
                  padding: EdgeInsets.all(r.isTablet ? 22 : 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: p.goldBg,
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(
                                  color: p.gold.withValues(alpha: 0.45),
                                ),
                              ),
                              child: Text(
                                'DEAL OF THE DAY',
                                style: TextStyle(
                                  color: p.gold,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.9,
                                ),
                              ),
                            ),
                            const SizedBox(height: 9),
                            Text(
                              deal.name,
                              style: TextStyle(
                                color: p.textPrimary,
                                fontSize: r.isTablet ? 22 : 19,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              deal.dealSubtitle ?? deal.description,
                              style: TextStyle(
                                color: p.textSecondary,
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  'Rs. ${deal.price}',
                                  style: TextStyle(
                                    color: p.primary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    state.addToCart(
                                      deal,
                                      customization: 'Deal: 1 Large + 1 Medium',
                                    );
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Deal of the Day added to your cart!',
                                        ),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 5.5,
                                    ),
                                    decoration: BoxDecoration(
                                      gradient: p.primaryGradient,
                                      borderRadius: BorderRadius.circular(99),
                                    ),
                                    child: const Text(
                                      '+ Claim',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: p.primaryGradient,
                          boxShadow: p.primaryGlow,
                        ),
                        child: FoodPhoto(
                          item: deal,
                          size: r.isTablet ? 104 : 88,
                          circular: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // Recommended Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Recommended',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: p.textPrimary,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${items.length} dishes',
                    style: TextStyle(
                      color: p.textMuted,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (r.menuGridColumns > 1)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: r.menuGridColumns,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    mainAxisExtent: 136,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _RecommendedCard(
                      item: item,
                      compactMargin: true,
                      onTap: () => showItemDetailSheet(context, item),
                      onQuickAdd: () => _quickAdd(context, state, item),
                    );
                  },
                )
              else
                ...items.map(
                  (item) => _RecommendedCard(
                    item: item,
                    onTap: () => showItemDetailSheet(context, item),
                    onQuickAdd: () => _quickAdd(context, state, item),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  void _quickAdd(BuildContext context, AppState state, MenuItem item) {
    state.addToCart(item);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Added ${item.name} to cart'),
        duration: const Duration(milliseconds: 1400),
      ),
    );
  }
}

class _RecommendedCard extends StatelessWidget {
  const _RecommendedCard({
    required this.item,
    required this.onTap,
    required this.onQuickAdd,
    this.compactMargin = false,
  });

  final MenuItem item;
  final VoidCallback onTap;
  final VoidCallback onQuickAdd;
  final bool compactMargin;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return GestureDetector(
      onTap: onTap,
      child: LiquidGlassSurface(
        margin: EdgeInsets.only(bottom: compactMargin ? 0 : 14),
        borderRadius: 22,
        blurSigma: 18,
        padding: const EdgeInsets.all(13),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FoodPhoto(
              item: item,
              size: 84,
              borderRadius: 16,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (item.badge != null || item.isVeg || item.isSeafood) ...[
                    Wrap(
                      spacing: 6,
                      children: [
                        if (item.badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: item.badge == 'FRESH'
                                  ? p.freshBg
                                  : item.isSeafood
                                      ? p.seafoodBg
                                      : p.goldBg,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              item.badge!,
                              style: TextStyle(
                                color: item.badge == 'FRESH'
                                    ? p.fresh
                                    : item.isSeafood
                                        ? p.seafood
                                        : p.gold,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.6,
                              ),
                            ),
                          ),
                        if (item.isVeg && item.badge != 'FRESH')
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: p.freshBg,
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Text(
                              'VEG',
                              style: TextStyle(
                                color: p.fresh,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                  ],
                  Text(
                    item.name,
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
                    item.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: p.textSecondary,
                      fontSize: 12,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Rs. ${item.price}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: p.primary,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(Icons.star_rounded, color: p.gold, size: 15),
                      const SizedBox(width: 3),
                      Text(
                        item.rating.toStringAsFixed(1),
                        style: TextStyle(
                          color: p.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onQuickAdd,
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  gradient: p.primaryGradient,
                  shape: BoxShape.circle,
                  boxShadow: p.primaryGlow,
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 22,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
