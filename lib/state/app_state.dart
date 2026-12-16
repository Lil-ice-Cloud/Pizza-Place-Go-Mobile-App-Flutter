import 'dart:math';

import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../models/menu_item.dart';

class AppNotificationItem {
  const AppNotificationItem({
    required this.title,
    required this.body,
    required this.timeAgo,
    this.isUnread = true,
  });

  final String title;
  final String body;
  final String timeAgo;
  final bool isUnread;
}

class AppState extends ChangeNotifier {
  AppState({bool initialSignedIn = false}) : _isSignedIn = initialSignedIn {
    _cartItems = [
      CartItem(
        item: MockData.menuItems.first,
        quantity: 1,
        customization: 'Thin crust, fresh basil',
      ),
    ];
    _addresses = List<SavedAddress>.from(MockData.initialAddresses);
    _activeAddressId = _addresses.first.id;
    _favoriteIds = {
      'classic-margherita',
      'cheese-kottu-chicken',
      'biriyani-sawan',
      'watalappan',
    };
    _activeOrder = OrderRecord(
      orderId: '#PPG-2048',
      dateLabel: 'Today • Just now',
      items: List<CartItem>.from(_cartItems),
      total: 1825,
      statusStep: OrderStatusStep.outForDelivery,
      branchName: 'Hingurakgoda (Airport Rd)',
      estimatedArrival: '15–20 min',
      riderName: 'Marco',
      riderRating: 4.9,
    );
    _orderHistory = [
      _activeOrder,
      OrderRecord(
        orderId: '#PPG-1984',
        dateLabel: 'Yesterday • 7:40 PM',
        items: [
          CartItem(
            item: MockData.menuItems.firstWhere((m) => m.id == 'super-supreme'),
            quantity: 1,
          ),
          CartItem(
            item: MockData.menuItems
                .firstWhere((m) => m.id == 'cheese-kottu-chicken'),
            quantity: 1,
          ),
        ],
        total: 3640,
        statusStep: OrderStatusStep.delivered,
        branchName: 'Habarana (Dambulla Rd)',
        estimatedArrival: 'Delivered',
        riderName: 'Kasun',
        riderRating: 4.9,
      ),
    ];
  }

  // Navigation & Theme
  int _selectedTab = 0;
  bool _isWebDarkTheme = true;
  bool _isSignedIn;

  // User Profile
  static const List<String> sampleNames = [
    'Alex Johnson',
    'Kasun Silva',
    'Nethmi Fernando',
    'Rohan Wijesinghe',
    'Maya Perera',
    'Liam Carter',
  ];

  late String _userName =
      sampleNames[Random().nextInt(sampleNames.length)];
  String _userEmail = 'guest@pizzaplacego.lk';
  int _pizzaPoints = 450;
  final int _freePizzaGoal = 500;
  bool _notificationsEnabled = true;

  // Discovery / Search / Sub-Categories
  String _searchQuery = '';
  MenuCategory _selectedHomeCategory = MenuCategory.pizza;
  String? _selectedSubCategory;
  ExploreFilter _selectedExploreFilter = ExploreFilter.all;

  // Cart, Promo & Fulfillment
  late List<CartItem> _cartItems;
  String? _appliedPromoCode;
  double _promoDiscountRate = 0.0;
  OrderFulfillment _fulfillment = OrderFulfillment.delivery;

  // Addresses & Payments
  late List<SavedAddress> _addresses;
  late String _activeAddressId;
  String _selectedPaymentMethod = MockData.paymentMethods.first;

  // Favorites & Orders
  late Set<String> _favoriteIds;
  late OrderRecord _activeOrder;
  late List<OrderRecord> _orderHistory;

  final List<AppNotificationItem> _notifications = [
    const AppNotificationItem(
      title: 'Marco is on the way!',
      body: 'Your Classic Margherita left our Hingurakgoda wood-fired oven.',
      timeAgo: '4m ago',
    ),
    const AppNotificationItem(
      title: '30% OFF First Order',
      body: 'Use code FIRST30 at checkout for 30% off your cart.',
      timeAgo: '1h ago',
    ),
    const AppNotificationItem(
      title: '50 pts away from Free Pizza!',
      body: 'Place one more order to unlock your Pizza Place Go Club reward.',
      timeAgo: 'Yesterday',
      isUnread: false,
    ),
  ];

  // Getters
  int get selectedTab => _selectedTab;
  bool get isWebDarkTheme => _isWebDarkTheme;
  bool get isSignedIn => _isSignedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;
  int get pizzaPoints => _pizzaPoints;
  int get freePizzaGoal => _freePizzaGoal;
  int get pointsRemaining =>
      (_freePizzaGoal - _pizzaPoints).clamp(0, _freePizzaGoal);
  double get pointsProgress =>
      (_pizzaPoints / _freePizzaGoal).clamp(0.0, 1.0);
  bool get notificationsEnabled => _notificationsEnabled;
  String get searchQuery => _searchQuery;
  MenuCategory get selectedHomeCategory => _selectedHomeCategory;
  String? get selectedSubCategory => _selectedSubCategory;
  ExploreFilter get selectedExploreFilter => _selectedExploreFilter;
  List<CartItem> get cartItems => List.unmodifiable(_cartItems);
  String? get appliedPromoCode => _appliedPromoCode;
  double get promoDiscountRate => _promoDiscountRate;
  OrderFulfillment get fulfillment => _fulfillment;
  List<SavedAddress> get addresses => List.unmodifiable(_addresses);
  String get selectedPaymentMethod => _selectedPaymentMethod;
  Set<String> get favoriteIds => Set.unmodifiable(_favoriteIds);
  OrderRecord get activeOrder => _activeOrder;
  List<OrderRecord> get orderHistory => List.unmodifiable(_orderHistory);
  List<AppNotificationItem> get notifications =>
      List.unmodifiable(_notifications);

  SavedAddress get activeAddress => _addresses.firstWhere(
        (a) => a.id == _activeAddressId,
        orElse: () => _addresses.first,
      );

  int get cartItemCount =>
      _cartItems.fold(0, (sum, entry) => sum + entry.quantity);

  int get subtotal =>
      _cartItems.fold(0, (sum, entry) => sum + entry.lineTotal);

  int get deliveryFee {
    if (_cartItems.isEmpty) return 0;
    return _fulfillment == OrderFulfillment.delivery ? 200 : 0;
  }

  int get serviceCharge {
    if (_cartItems.isEmpty || _fulfillment != OrderFulfillment.dineIn) return 0;
    return (subtotal * 0.10).round();
  }

  int get tax {
    if (_cartItems.isEmpty) return 0;
    if (_fulfillment == OrderFulfillment.dineIn) return 0;
    if (subtotal == 1500) return 125;
    return (subtotal * 0.0833).round();
  }

  int get discount => (subtotal * _promoDiscountRate).round();

  int get total {
    if (_cartItems.isEmpty) return 0;
    final computed = subtotal - discount + deliveryFee + tax + serviceCharge;
    return computed < 0 ? 0 : computed;
  }

  MenuItem get dealOfTheDay => MockData.menuItems.firstWhere(
        (item) => item.isDealOfDay,
        orElse: () => MockData.menuItems[2],
      );

  List<String> get subCategoriesForSelectedCategory {
    final subs = <String>[];
    for (final item in MockData.menuItems) {
      if (item.category == _selectedHomeCategory &&
          !subs.contains(item.subCategory)) {
        subs.add(item.subCategory);
      }
    }
    return subs;
  }

  List<MenuItem> get filteredHomeItems {
    final query = _searchQuery.trim().toLowerCase();
    return MockData.menuItems.where((item) {
      if (query.isNotEmpty) {
        return item.name.toLowerCase().contains(query) ||
            item.description.toLowerCase().contains(query) ||
            item.subCategory.toLowerCase().contains(query) ||
            item.category.label.toLowerCase().contains(query);
      }
      if (item.category != _selectedHomeCategory) return false;
      if (_selectedSubCategory != null &&
          item.subCategory != _selectedSubCategory) {
        return false;
      }
      return true;
    }).toList();
  }

  List<MenuItem> get filteredExploreItems {
    return MockData.menuItems.where((item) {
      if (_selectedExploreFilter == ExploreFilter.all) return true;
      return item.tags.contains(_selectedExploreFilter);
    }).toList();
  }

  List<MenuItem> get favoriteItems =>
      MockData.menuItems.where((m) => _favoriteIds.contains(m.id)).toList();

  // Actions
  void selectTab(int index) {
    if (index == _selectedTab) return;
    _selectedTab = index;
    notifyListeners();
  }

  void toggleThemeMode() {
    _isWebDarkTheme = !_isWebDarkTheme;
    notifyListeners();
  }

  void setDarkTheme(bool isDark) {
    if (_isWebDarkTheme == isDark) return;
    _isWebDarkTheme = isDark;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void selectHomeCategory(MenuCategory category) {
    _selectedHomeCategory = category;
    _selectedSubCategory = null;
    notifyListeners();
  }

  void selectSubCategory(String? subCategory) {
    _selectedSubCategory = subCategory;
    notifyListeners();
  }

  void selectExploreFilter(ExploreFilter filter) {
    _selectedExploreFilter = filter;
    notifyListeners();
  }

  void setFulfillment(OrderFulfillment mode) {
    if (_fulfillment == mode) return;
    _fulfillment = mode;
    notifyListeners();
  }

  void toggleFavorite(String itemId) {
    if (_favoriteIds.contains(itemId)) {
      _favoriteIds.remove(itemId);
    } else {
      _favoriteIds.add(itemId);
    }
    notifyListeners();
  }

  bool isFavorite(String itemId) => _favoriteIds.contains(itemId);

  void addToCart(
    MenuItem item, {
    int quantity = 1,
    String? customization,
    int? unitPriceOverride,
  }) {
    final resolvedNote = customization ?? item.shortNote;
    final resolvedPrice = unitPriceOverride ?? item.price;
    final idx = _cartItems.indexWhere(
      (entry) =>
          entry.item.id == item.id &&
          entry.subtitle == resolvedNote &&
          entry.unitPrice == resolvedPrice,
    );
    if (idx != -1) {
      final current = _cartItems[idx];
      _cartItems[idx] = current.copyWith(quantity: current.quantity + quantity);
    } else {
      _cartItems.add(
        CartItem(
          item: item,
          quantity: quantity,
          customization: resolvedNote,
          unitPriceOverride: resolvedPrice,
        ),
      );
    }
    notifyListeners();
  }

  void incrementCartItem(int index) {
    if (index < 0 || index >= _cartItems.length) return;
    final entry = _cartItems[index];
    _cartItems[index] = entry.copyWith(quantity: entry.quantity + 1);
    notifyListeners();
  }

  void decrementCartItem(int index) {
    if (index < 0 || index >= _cartItems.length) return;
    final entry = _cartItems[index];
    if (entry.quantity <= 1) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index] = entry.copyWith(quantity: entry.quantity - 1);
    }
    notifyListeners();
  }

  String? applyPromoCode(String rawCode) {
    final code = rawCode.trim().toUpperCase();
    if (code.isEmpty) return 'Enter a promo code (try FIRST30 or PIZZA10)';
    if (code == 'FIRST30' || code == 'WELCOME30') {
      _appliedPromoCode = code;
      _promoDiscountRate = 0.30;
      notifyListeners();
      return null;
    }
    if (code == 'PIZZA10' || code == 'CLUB10') {
      _appliedPromoCode = code;
      _promoDiscountRate = 0.10;
      notifyListeners();
      return null;
    }
    return 'Code not found. Try FIRST30 (30% off) or PIZZA10 (10% off).';
  }

  void removePromoCode() {
    _appliedPromoCode = null;
    _promoDiscountRate = 0.0;
    notifyListeners();
  }

  void selectAddress(String addressId) {
    _activeAddressId = addressId;
    notifyListeners();
  }

  void updateActiveAddress({
    required String street,
    required String instructions,
    required String branch,
  }) {
    final idx = _addresses.indexWhere((a) => a.id == _activeAddressId);
    if (idx != -1) {
      _addresses[idx] = _addresses[idx].copyWith(
        street: street,
        instructions: instructions,
        branch: branch,
      );
      notifyListeners();
    }
  }

  void selectPaymentMethod(String method) {
    _selectedPaymentMethod = method;
    notifyListeners();
  }

  void setNotificationsEnabled(bool enabled) {
    _notificationsEnabled = enabled;
    notifyListeners();
  }

  OrderRecord? placeOrder() {
    if (_cartItems.isEmpty) return null;
    final orderNumber = 2049 + _orderHistory.length;
    final newOrder = OrderRecord(
      orderId: '#PPG-$orderNumber',
      dateLabel: 'Today • Just placed',
      items: List<CartItem>.from(_cartItems),
      total: total,
      statusStep: OrderStatusStep.outForDelivery,
      branchName: activeAddress.branch,
      estimatedArrival:
          _fulfillment == OrderFulfillment.dineIn ? '10–15 min (Table)' : '15–20 min',
      riderName: 'Marco',
      riderRating: 4.9,
    );
    _activeOrder = newOrder;
    _orderHistory.insert(0, newOrder);
    _pizzaPoints = (_pizzaPoints + 50).clamp(0, 9999);
    _cartItems = [];
    _appliedPromoCode = null;
    _promoDiscountRate = 0.0;
    _selectedTab = 3;
    notifyListeners();
    return newOrder;
  }

  void reorder(OrderRecord order) {
    _cartItems = order.items
        .map((e) => CartItem(
              item: e.item,
              quantity: e.quantity,
              customization: e.customization,
              unitPriceOverride: e.unitPriceOverride,
            ))
        .toList();
    _selectedTab = 2;
    notifyListeners();
  }

  void setOrderStatusStep(OrderStatusStep step) {
    final eta = switch (step) {
      OrderStatusStep.confirmed => '25–30 min',
      OrderStatusStep.preparing => '20–25 min',
      OrderStatusStep.outForDelivery => '15–20 min',
      OrderStatusStep.delivered => 'Arrived!',
    };
    _activeOrder = _activeOrder.copyWith(
      statusStep: step,
      estimatedArrival: eta,
    );
    notifyListeners();
  }

  void signOut() {
    _isSignedIn = false;
    notifyListeners();
  }

  void signIn({String? email, String? name}) {
    if (email != null && email.trim().isNotEmpty) {
      _userEmail = email.trim();
    }
    if (name != null && name.trim().isNotEmpty) {
      _userName = name.trim();
    }
    _isSignedIn = true;
    _selectedTab = 0;
    notifyListeners();
  }

  void randomizeUserName() {
    final candidates =
        sampleNames.where((name) => name != _userName).toList();
    _userName = candidates[Random().nextInt(candidates.length)];
    notifyListeners();
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
