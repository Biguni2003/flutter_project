class CartItem {
  final String name;
  final int basePrice;
  final String image;
  int quantity;
  final List<String> addons;

  CartItem({
    required this.name,
    required this.basePrice,
    required this.image,
    required this.quantity,
    required this.addons,
  });

  int get addonsTotal {
    int total = 0;
    if (addons.contains('Cheese')) total += 200;
    if (addons.contains('Sauce')) total += 100;
    if (addons.contains('Drink')) total += 300;
    return total;
  }

  int get totalPrice {
    return (basePrice + addonsTotal) * quantity;
  }
}

List<CartItem> cartItems = [];
List<CartItem> wishlistItems = [];
