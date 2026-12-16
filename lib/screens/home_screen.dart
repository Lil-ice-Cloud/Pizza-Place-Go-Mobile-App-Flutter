import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../utils/responsive.dart';
import '../widgets/app_header.dart';
import '../widgets/brand_logo.dart';
import '../widgets/food_artwork.dart';
import '../widgets/item_detail_sheet.dart';
import '../widgets/liquid_glass.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final state = AppStateScope.of(context);
    final r = Responsive.of(context);
    final items = state.filteredHomeItems;
    final subCats = state.subCategoriesForSelectedCategory;

    final sectionTitle = state.searchQuery.trim().isNotEmpty
        ? 'Search Results (${items.length})'
        : switch (state.selectedHomeCategory) {
            MenuCategory.pizza => 'Popular Pizzas',
            MenuCategory.kottu => 'Six-Way Kottu Menu',
            MenuCategory.riceAndSawan => 'Fried Rice & Sawan Platters',
            MenuCategory.sides => 'Devilled & Hot Soups',
            MenuCategory.drinks => 'Fresh Juices & Soft Drinks',
            MenuCategory.desserts => 'Sri Lankan Desserts',
          };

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
              // Liquid Glass Search Bar
              LiquidGlassSurface(
                borderRadius: 20,
                blurSigma: 20,
                child: TextField(
                  controller: _searchController,
                  onChanged: state.setSearchQuery,
                  style: TextStyle(color: p.textPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Search pizza, kottu, sawan, juices...',
                    hintStyle: TextStyle(color: p.textMuted, fontSize: 14),
                    filled: false,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: p.primary,
                      size: 21,
                    ),
                    suffixIcon: state.searchQuery.isNotEmpty
                        ? IconButton(
                            icon: Icon(
                              Icons.close_rounded,
                              color: p.textMuted,
                              size: 18,
                            ),
                            onPressed: () {
                              _searchController.clear();
                              state.setSearchQuery('');
                            },
                          )
                        : null,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Hero 30% OFF First Order Liquid Glass Promo Banner (with seasonal logo)
              _PromoBanner(
                isTablet: r.isTablet,
                onClaim: () {
                  state.applyPromoCode('FIRST30');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Promo FIRST30 (30% OFF) applied to your cart!',
                      ),
                    ),
                  );
                  state.selectTab(2);
                },
              ),
              const SizedBox(height: 18),

              // Primary Category Pills (Pizza, Kottu, Rice & Sawan, Sides & Soup, Drinks, Desserts)
              SizedBox(
                height: 42,
                child: ListView.separated(
                  key: const ValueKey('home_category_strip'),
                  scrollDirection: Axis.horizontal,
                  itemCount: MenuCategory.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = MenuCategory.values[index];
                    final isSelected =
                        state.selectedHomeCategory == category &&
                            state.searchQuery.trim().isEmpty;

                    return GestureDetector(
                      onTap: () {
                        if (state.searchQuery.isNotEmpty) {
                          _searchController.clear();
                          state.setSearchQuery('');
                        }
                        state.selectHomeCategory(category);
                      },
                      child: isSelected
                          ? Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                gradient: p.primaryGradient,
                                borderRadius: BorderRadius.circular(99),
                                boxShadow: p.primaryGlow,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                category.label,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            )
                          : LiquidGlassSurface(
                              borderRadius: 99,
                              blurSigma: 14,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 9,
                              ),
                              child: Center(
                                child: Text(
                                  category.label,
                                  style: TextStyle(
                                    color: p.textSecondary,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                    );
                  },
                ),
              ),

              // Sub-category filter chips (e.g. Kottu, Cheese Kottu, Noodles Kottu, Killo Kottu)
              if (state.searchQuery.trim().isEmpty && subCats.length > 1) ...[
                const SizedBox(height: 11),
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: subCats.length + 1,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final isAll = index == 0;
                      final sub = isAll ? null : subCats[index - 1];
                      final selected = state.selectedSubCategory == sub;
                      return GestureDetector(
                        onTap: () => state.selectSubCategory(sub),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? p.primary.withValues(alpha: 0.18)
                                : p.glassTint,
                            borderRadius: BorderRadius.circular(99),
                            border: Border.all(
                              color: selected ? p.primary : p.glassEdge,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            isAll ? 'All ${state.selectedHomeCategory.label}' : sub!,
                            style: TextStyle(
                              color: selected ? p.primary : p.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
              const SizedBox(height: 18),

              // Section Header
              Row(
                children: [
                  Expanded(
                    child: Text(
                      sectionTitle,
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
                  GestureDetector(
                    onTap: () => state.selectTab(1),
                    child: Text(
                      'See deals',
                      style: TextStyle(
                        color: p.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              if (items.isEmpty)
                LiquidGlassSurface(
                  borderRadius: 22,
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    children: [
                      Icon(
                        Icons.local_pizza_outlined,
                        color: p.textMuted,
                        size: 38,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'No items match "${state.searchQuery}"',
                        style: TextStyle(
                          color: p.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              else if (r.menuGridColumns > 1)
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: r.menuGridColumns,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    mainAxisExtent: 118,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return _HomeMenuCard(
                      item: item,
                      compactMargin: true,
                      onTap: () => showItemDetailSheet(context, item),
                      onQuickAdd: () => _quickAdd(context, state, item),
                    );
                  },
                )
              else
                ...items.map(
                  (item) => _HomeMenuCard(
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

class _PromoBanner extends StatelessWidget {
  const _PromoBanner({
    required this.isTablet,
    required this.onClaim,
  });

  final bool isTablet;
  final VoidCallback onClaim;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final festive = SeasonalBrand.isDecember();

    return LiquidGlassSurface(
      borderRadius: 24,
      blurSigma: 22,
      gradient: p.promoBannerGradient,
      borderColor: Colors.white.withValues(alpha: 0.30),
      constraints: BoxConstraints(minHeight: isTablet ? 156 : 140),
      boxShadow: [
        BoxShadow(
          color: p.primary.withValues(alpha: p.isDark ? 0.34 : 0.25),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
      ],
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 170,
              height: 170,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFFD166).withValues(alpha: 0.18),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              isTablet ? 24 : 18,
              16,
              isTablet ? 24 : 16,
              16,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (festive)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.20),
                            borderRadius: BorderRadius.circular(99),
                          ),
                          child: const Text(
                            'DECEMBER FESTIVE OFFER',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      const Text(
                        '30% OFF',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.4,
                          height: 1.05,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'First Order • Wood-Fired & Kottu',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.92),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: onClaim,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(99),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.22),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Text(
                            'Claim Now',
                            style: TextStyle(
                              color: p.isDark
                                  ? const Color(0xFFD84315)
                                  : p.crimson,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                PizzaPlaceLogo(size: isTablet ? 108 : 92, showGlow: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HomeMenuCard extends StatelessWidget {
  const _HomeMenuCard({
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
        margin: EdgeInsets.only(bottom: compactMargin ? 0 : 13),
        borderRadius: 22,
        blurSigma: 18,
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            FoodPhoto(
              item: item,
              size: 78,
              borderRadius: 16,
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                  Row(
                    children: [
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
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          '• ${item.subCategory}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: p.textMuted,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 4.5,
                    ),
                    decoration: BoxDecoration(
                      gradient: p.primaryGradient,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      'Rs. ${item.price}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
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
