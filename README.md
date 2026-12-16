# Pizza Place Go

A cross-platform **Flutter** mobile and tablet food-ordering application for **Pizza Place Go** in Sri Lanka, combining an **Apple-style Liquid Glass** interface (`BackdropFilter` frosted glass, specular rims, and ambient mesh orbs) with **Dark Mode** (obsidian & flame-orange) and **Light Mode** (pearlescent frosted crimson).

---

## Features

### Visuals, Theme & Seasonal Branding
- **Liquid Glass UI (iOS & Android):** Translucent multi-stop frosted glass cards, pill controls, modal sheets, and navigation surfaces built with `LiquidGlassSurface` and `LiquidGlassBackdrop` (`lib/widgets/liquid_glass.dart`).
- **Dark & Light Modes:** Instant theme switching from the header button or Profile settings—deep obsidian + glowing flame orange in Dark Mode, and airy frosted ivory + crimson in Light Mode (`lib/theme/app_theme.dart`).
- **Seasonal Splash Screen:** Automatically displays `assets/images/Christmas_logo.png` with subtle festive sparkles throughout **December (Dec 1 – Dec 31)** and `assets/images/logo.png` from **January – November** (`lib/screens/splash_screen.dart`, `lib/widgets/brand_logo.dart`).
- **Smooth Navigation & Transitions:**
  - **Phone:** Floating Liquid Glass pill dock with a sliding glowing droplet indicator that glides smoothly from icon to icon—no pop-up overhang (`lib/widgets/floating_nav_bar.dart`).
  - **Tablet (`≥ 600dp` / `≥ 960dp`):** Adaptive Liquid Glass side navigation rail (compact or extended) and responsive multi-column / split-pane layouts across every screen (`lib/utils/responsive.dart`).
  - **Tab Transitions:** Directional slide + fade animation between tabs while preserving scroll and search state (`lib/screens/main_shell.dart`).

### Screens & Core Flows
1. **Seasonal Splash (`lib/screens/splash_screen.dart`):** Animated logo reveal with automatic December vs. Jan–Nov branding.
2. **Home (`lib/screens/home_screen.dart`):** Greeting header, live search bar, `30% OFF First Order` promo banner (`Claim Now` applies `FIRST30`), 6 primary categories with sub-category chips, and item customization sheets (`lib/widgets/item_detail_sheet.dart`) with portion/size & crust selection.
3. **Explore & Deals (`lib/screens/explore_screen.dart`):** Dietary & specialty filters (`All`, `Popular`, `Veggie`, `Meat`, `Seafood`, `Sawan`), **Deal of the Day** (`Pepperoni Party`), and **Recommended** dishes.
4. **Cart & Checkout (`lib/screens/cart_screen.dart`):** Live quantity steppers, **Delivery vs. Dine-In (+10% service charge)** toggle, promo codes (`FIRST30`, `PIZZA10`), editable delivery address with branch selection, and order placement that awards `+50` Pizza Points.
5. **Track Order (`lib/screens/track_order_screen.dart`):** Animated live delivery map (`lib/widgets/delivery_map_view.dart`) with pulsing rider marker, ETA, interactive 4-step status timeline, and rider contact card (**Marco ★ 4.9**) with quick chat & call actions.
6. **My Profile (`lib/screens/profile_screen.dart`):** Circular placeholder avatar (`PlaceholderProfileAvatar`), randomized member name with 1-tap shuffle, **Pizza Points** loyalty progress bar, **Order History** (1-tap reorder), **My Addresses**, **Branches & Oven Hours**, **Payment Methods**, **Favorites**, **Notifications**, and **Appearance Mode** toggle.
7. **Club Auth Portal (`lib/screens/auth_screen.dart`):** Accessible via **Sign Out**—segmented Log In / Sign Up card and Sri Lankan branch highlights.

---

## Full Categorized Menu

All prices are in **Sri Lankan Rupees (Rs.)** (`lib/data/mock_data.dart`):

- **Pizza:** Classic Margherita, Supreme Overload, Pepperoni Party, Super Supreme (`Small / Medium / Large`), Cheese & Tomato, Cheese Onion
- **Kottu (6 Ways + 1 KG):** Classic Kottu, Cheese Kottu, Noodles Kottu, Rice Kottu, Pasta Kottu, Masala Kottu, and 1 KG Killo Kottu
- **Rice & Sawan:** Kiri Samba & Basmathi Fried Rice Set Menus, Biriyani Sawan, Rice Sawan, Kottu Sawan, Nasi Sawan, Chopsuey Sawan (`Person 4 / Person 6`)
- **Sides & Soup:** Devilled Chicken Fried, Seafood Soup, Chicken & Sweet Corn Soup, Vegetable Soup
- **Drinks:** Coca-Cola (`400ml / 1L`), Sprite (`400ml / 1L`), Water Bottle (`1L / 1.5L`), and Fresh Juices (Mix Fruit, Mango, Avocado, Papaya, Lime)
- **Desserts:** Watalappan, Fruit Salad, Ice Cream Trio

---

## Branches & Hours

- **Hingurakgoda:** Pizza Place Airport Road, Hingurakgoda — `+94 27 224-5030` | `+94 71 0466 566`
- **Habarana:** Pizza Place Dambulla Road, Habarana — `+94 71 333-4440`
- **Hours:** Mon – Sun, 11:00 AM – 10:00 PM

---

## Project Structure

```text
assets/
  images/                  # Seasonal logos (logo.png, Christmas_logo.png) & food/drink photos
lib/
  data/mock_data.dart      # Categorized menu items, branch details, addresses & payment methods
  models/menu_item.dart    # Domain models (MenuItem, PriceOption, CartItem, OrderRecord, etc.)
  screens/
    auth_screen.dart       # Log In / Sign Up portal
    cart_screen.dart       # Cart, promo codes, Delivery/Dine-In toggle & checkout
    explore_screen.dart    # Deal of the Day & filtered recommendations
    home_screen.dart       # Search, promo banner, category & sub-category menu
    main_shell.dart        # Responsive Phone Pill / Tablet Rail shell + tab transitions
    profile_screen.dart    # Loyalty points, history, addresses, branches & theme toggle
    splash_screen.dart     # Seasonal December / Jan–Nov splash screen
    track_order_screen.dart# Live animated map & delivery timeline
  state/app_state.dart     # InheritedNotifier state management
  theme/app_theme.dart     # Dark & Light Liquid Glass color tokens & ThemeData
  utils/responsive.dart    # Phone / Tablet / Wide-Tablet breakpoints
  widgets/
    app_header.dart        # Greeting header, theme toggle & notifications sheet
    brand_logo.dart        # Seasonal logo switcher & Pizza Place Go Club badge
    delivery_map_view.dart # Custom-painted animated delivery map
    floating_nav_bar.dart  # Sliding Liquid Glass pill bar & tablet rail
    food_artwork.dart      # FoodPhoto, PlaceholderProfileAvatar, RiderAvatar & fallbacks
    item_detail_sheet.dart # Portion/size/crust customization modal
    liquid_glass.dart      # LiquidGlassSurface, LiquidGlassBackdrop & LiquidGlassIconButton
  main.dart                # App entry point
test/
  widget_test.dart         # Seasonal splash, phone/tablet layouts, menu & auth widget tests
```

---

## Getting Started

### Prerequisites
- Flutter SDK (`>= 3.13.2` Dart SDK)
- Android build toolchain configured with **Gradle `9.5.0`**, **AGP `9.3.1`**, and **Kotlin `2.4.20`**

### Setup, Run & Verify

```bash
# Install dependencies
flutter pub get

# Static analysis
flutter analyze --no-fatal-infos

# Run widget tests (splash, phone, tablet, menu, themes, auth)
flutter test

# Run on connected device / emulator
flutter run

# Build debug APK
flutter build apk --debug
```
