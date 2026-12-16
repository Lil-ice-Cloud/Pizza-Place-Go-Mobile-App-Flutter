import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pizzaplacego/data/mock_data.dart';
import 'package:pizzaplacego/main.dart';
import 'package:pizzaplacego/widgets/brand_logo.dart';
import 'package:pizzaplacego/widgets/floating_nav_bar.dart';
import 'package:pizzaplacego/widgets/food_artwork.dart';

void main() {
  testWidgets('Seasonal splash shows Christmas_logo.png in December',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      PizzaPlaceGoApp(dateOverride: DateTime(2026, 12, 1)),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(
      find.byKey(const ValueKey('splash_logo_${AppAssets.christmasLogo}')),
      findsOneWidget,
    );
    expect(SeasonalBrand.logoAssetForDate(DateTime(2026, 12, 1)),
        AppAssets.christmasLogo);

    // Advance past splash timer and confirm transition to AuthScreen (Login Page)
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('Seasonal splash shows logo.png from January to November',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      PizzaPlaceGoApp(dateOverride: DateTime(2026, 6, 15)),
    );
    await tester.pump(const Duration(milliseconds: 200));

    expect(
      find.byKey(const ValueKey('splash_logo_${AppAssets.logo}')),
      findsOneWidget,
    );
    expect(SeasonalBrand.logoAssetForDate(DateTime(2026, 1, 1)), AppAssets.logo);
    expect(
        SeasonalBrand.logoAssetForDate(DateTime(2026, 11, 30)), AppAssets.logo);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets(
      'Phone layout renders all 5 screens, Light & Dark modes, and auth flow',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const PizzaPlaceGoApp(skipSplash: true, initialSignedIn: true),
    );
    await tester.pump();

    // Verify Dark Mode default + phone pill nav bar
    expect(find.byType(FloatingPillNavBar), findsOneWidget);
    expect(find.byType(LiquidGlassNavRail), findsNothing);
    expect(find.byType(PlaceholderProfileAvatar), findsWidgets);
    expect(find.text('Good Morning!'), findsWidgets);
    expect(find.text('30% OFF'), findsOneWidget);
    expect(find.text('Popular Pizzas'), findsOneWidget);

    // Toggle to Light Mode from Liquid Glass header button
    await tester.tap(find.byKey(const ValueKey('header_theme_toggle')).first);
    await tester.pump();
    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.theme?.brightness, Brightness.light);

    // Switch to Screen 2: Explore (Deal of the Day + Recommended)
    await tester.tap(find.bySemanticsLabel('Explore'));
    await tester.pump();
    expect(find.text('DEAL OF THE DAY'), findsOneWidget);
    expect(find.text('Recommended'), findsOneWidget);

    // Switch to Screen 3: Cart & Checkout
    await tester.tap(find.bySemanticsLabel('Cart'));
    await tester.pump();
    expect(find.text('Order Summary'), findsOneWidget);
    expect(find.text('Rs. 1825'), findsWidgets);

    // Place Order -> awards +50 Pizza Points and moves to Track Order
    await tester.dragUntilVisible(
      find.text('Place Order'),
      find.byType(ListView),
      const Offset(0, -240),
    );
    await tester.pump();
    await tester.tap(find.text('Place Order'));
    await tester.pump();

    // Screen 4: Track Order
    expect(find.text('ESTIMATED ARRIVAL'), findsOneWidget);
    expect(find.text('15–20 min'), findsOneWidget);
    expect(find.text('Out for Delivery'), findsOneWidget);
    expect(find.text('Marco'), findsOneWidget);

    // Switch to Screen 5: My Profile
    await tester.tap(find.bySemanticsLabel('Profile'));
    await tester.pump();
    expect(find.text('PIZZA POINTS'), findsOneWidget);
    expect(find.text('500'), findsOneWidget);
    final initialName = tester
        .widget<Text>(find.byKey(const ValueKey('profile_user_name')))
        .data;
    await tester.tap(find.byKey(const ValueKey('profile_randomize_name')));
    await tester.pump();
    final newName = tester
        .widget<Text>(find.byKey(const ValueKey('profile_user_name')))
        .data;
    expect(newName, isNot(equals(initialName)));

    // Sign Out -> Website-themed Welcome Back Auth Screen
    await tester.dragUntilVisible(
      find.text('Sign Out'),
      find.byType(ListView),
      const Offset(0, -240),
    );
    await tester.pump();
    await tester.tap(find.text('Sign Out'));
    await tester.pump();
    expect(find.text('Welcome Back'), findsOneWidget);

    // Log back in -> returns to Home
    await tester.dragUntilVisible(
      find.text('Log In').last,
      find.byType(SingleChildScrollView),
      const Offset(0, -240),
    );
    await tester.pump();
    await tester.tap(find.text('Log In').last);
    await tester.pump();
    expect(find.text('Popular Pizzas'), findsOneWidget);
  });

  testWidgets('Full categorized menu displays real Kottu, Sawan, Drinks & Desserts',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const PizzaPlaceGoApp(skipSplash: true, initialSignedIn: true),
    );
    await tester.pump();

    // Kottu category & Cheese Kottu sub-category filter
    await tester.tap(find.text('Kottu').first);
    await tester.pump();
    expect(find.text('Chicken Kottu'), findsOneWidget);
    await tester.ensureVisible(find.text('Cheese Kottu'));
    await tester.pump();
    await tester.tap(find.text('Cheese Kottu'));
    await tester.pump();
    expect(find.text('Chicken Cheese Kottu'), findsOneWidget);

    // Rice & Sawan category
    await tester.ensureVisible(find.text('Rice & Sawan'));
    await tester.pump();
    await tester.tap(find.text('Rice & Sawan'));
    await tester.pump();
    await tester.dragUntilVisible(
      find.text('Biriyani Sawan'),
      find.byType(ListView).first,
      const Offset(0, -180),
    );
    expect(find.text('Biriyani Sawan'), findsOneWidget);

    // Scroll back up to category strip for Drinks & Desserts
    final categoryStrip = find.byKey(const ValueKey('home_category_strip'));
    await tester.dragUntilVisible(
      categoryStrip,
      find.byType(ListView).first,
      const Offset(0, 260),
    );
    await tester.pump();

    // Drinks category
    await tester.dragUntilVisible(
      find.text('Drinks'),
      categoryStrip,
      const Offset(-160, 0),
    );
    await tester.pump();
    await tester.tap(find.text('Drinks'));
    await tester.pump();
    expect(find.text('Coca-Cola'), findsOneWidget);
    expect(find.text('Sprite'), findsOneWidget);

    // Desserts category
    await tester.dragUntilVisible(
      find.text('Desserts'),
      categoryStrip,
      const Offset(-160, 0),
    );
    await tester.pump();
    await tester.tap(find.text('Desserts'));
    await tester.pump();
    expect(find.text('Watalappan'), findsOneWidget);

    // Claim 30% OFF promo -> applies FIRST30 and navigates to Cart
    await tester.ensureVisible(find.text('Claim Now'));
    await tester.pump();
    await tester.tap(find.text('Claim Now'));
    await tester.pump();
    expect(find.textContaining('FIRST30 active'), findsOneWidget);
  });

  testWidgets('Tablet screen layout renders LiquidGlassNavRail and split views cleanly',
      (WidgetTester tester) async {
    // 1024x768 landscape tablet viewport
    tester.view.physicalSize = const Size(2048, 1536);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const PizzaPlaceGoApp(skipSplash: true, initialSignedIn: true),
    );
    await tester.pump();

    // Tablet uses LiquidGlassNavRail instead of bottom pill bar
    expect(find.byType(LiquidGlassNavRail), findsOneWidget);
    expect(find.byType(FloatingPillNavBar), findsNothing);

    // Navigate all 5 tablet screens cleanly
    for (final label in ['Explore', 'Cart', 'Track', 'Profile', 'Home']) {
      await tester.tap(find.bySemanticsLabel(label));
      await tester.pump();
    }
    expect(find.text('Popular Pizzas'), findsOneWidget);
  });
}
