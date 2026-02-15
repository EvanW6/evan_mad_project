class CartItem {
  final String ramenName;
  final double price;
  final String noodleFirmness;
  final int soupRichness;
  final int spiceLevel;
  final List<String> toppings;
  final int prepTime;

  CartItem({
    required this.ramenName,
    required this.price,
    required this.noodleFirmness,
    required this.soupRichness,
    required this.spiceLevel,
    required this.toppings,
    required this.prepTime,
  });
}

class Cart {
  static List<CartItem> items = [];
}
