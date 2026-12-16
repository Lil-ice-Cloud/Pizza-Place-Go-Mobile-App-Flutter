enum MenuCategory {
  pizza('Pizza'),
  kottu('Kottu'),
  riceAndSawan('Rice & Sawan'),
  sides('Sides & Soup'),
  drinks('Drinks'),
  desserts('Desserts');

  const MenuCategory(this.label);
  final String label;
}

enum ExploreFilter {
  all('All'),
  popular('Popular'),
  veggie('Veggie'),
  meat('Meat'),
  seafood('Seafood'),
  sawan('Sawan');

  const ExploreFilter(this.label);
  final String label;
}

enum OrderStatusStep {
  confirmed('Confirmed'),
  preparing('Wood-Fired Oven'),
  outForDelivery('Out for Delivery'),
  delivered('Delivered');

  const OrderStatusStep(this.label);
  final String label;
}

enum OrderFulfillment {
  delivery('Delivery'),
  dineIn('Dine-In (+10%)');

  const OrderFulfillment(this.label);
  final String label;
}

enum FoodArtworkType {
  margherita,
  supreme,
  pepperoni,
  cheeseKottu,
  biriyaniSawan,
  garlicBread,
  passionCooler,
  lavaCake,
}

class PriceOption {
  const PriceOption({
    required this.label,
    required this.price,
  });

  final String label;
  final int price;
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.subCategory,
    required this.description,
    required this.shortNote,
    required this.price,
    required this.rating,
    required this.artwork,
    required this.category,
    required this.tags,
    this.imageAsset,
    this.sizeOptions = const [],
    this.badge,
    this.isVeg = false,
    this.isSeafood = false,
    this.isStarSpecial = false,
    this.isDealOfDay = false,
    this.dealSubtitle,
  });

  final String id;
  final String name;
  final String subCategory;
  final String description;
  final String shortNote;
  final int price;
  final double rating;
  final FoodArtworkType artwork;
  final String? imageAsset;
  final MenuCategory category;
  final Set<ExploreFilter> tags;
  final List<PriceOption> sizeOptions;
  final String? badge;
  final bool isVeg;
  final bool isSeafood;
  final bool isStarSpecial;
  final bool isDealOfDay;
  final String? dealSubtitle;

  String get priceRangeLabel {
    if (sizeOptions.length <= 1) return 'Rs. $price';
    final minPrice = sizeOptions.first.price;
    final maxPrice = sizeOptions.last.price;
    if (minPrice == maxPrice) return 'Rs. $minPrice';
    return 'Rs. $minPrice – $maxPrice';
  }
}

class CartItem {
  const CartItem({
    required this.item,
    required this.quantity,
    this.customization,
    this.unitPriceOverride,
  });

  final MenuItem item;
  final int quantity;
  final String? customization;
  final int? unitPriceOverride;

  int get unitPrice => unitPriceOverride ?? item.price;
  int get lineTotal => unitPrice * quantity;
  String get subtitle => customization ?? item.shortNote;

  CartItem copyWith({
    MenuItem? item,
    int? quantity,
    String? customization,
    int? unitPriceOverride,
  }) {
    return CartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
      customization: customization ?? this.customization,
      unitPriceOverride: unitPriceOverride ?? this.unitPriceOverride,
    );
  }
}

class SavedAddress {
  const SavedAddress({
    required this.id,
    required this.label,
    required this.street,
    required this.instructions,
    required this.branch,
  });

  final String id;
  final String label;
  final String street;
  final String instructions;
  final String branch;

  SavedAddress copyWith({
    String? label,
    String? street,
    String? instructions,
    String? branch,
  }) {
    return SavedAddress(
      id: id,
      label: label ?? this.label,
      street: street ?? this.street,
      instructions: instructions ?? this.instructions,
      branch: branch ?? this.branch,
    );
  }
}

class BranchInfo {
  const BranchInfo({
    required this.name,
    required this.address,
    required this.phones,
    required this.hours,
  });

  final String name;
  final String address;
  final String phones;
  final String hours;
}

class OrderRecord {
  const OrderRecord({
    required this.orderId,
    required this.dateLabel,
    required this.items,
    required this.total,
    required this.statusStep,
    required this.branchName,
    required this.estimatedArrival,
    required this.riderName,
    required this.riderRating,
  });

  final String orderId;
  final String dateLabel;
  final List<CartItem> items;
  final int total;
  final OrderStatusStep statusStep;
  final String branchName;
  final String estimatedArrival;
  final String riderName;
  final double riderRating;

  OrderRecord copyWith({
    OrderStatusStep? statusStep,
    String? estimatedArrival,
  }) {
    return OrderRecord(
      orderId: orderId,
      dateLabel: dateLabel,
      items: items,
      total: total,
      statusStep: statusStep ?? this.statusStep,
      branchName: branchName,
      estimatedArrival: estimatedArrival ?? this.estimatedArrival,
      riderName: riderName,
      riderRating: riderRating,
    );
  }
}
