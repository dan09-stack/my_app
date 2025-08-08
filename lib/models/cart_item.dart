class CartItem {
  final int supplyId;
  final String name;
  final double price;
  int quantity;

  CartItem({
    required this.supplyId,
    required this.name,
    required this.price,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;

  CartItem copyWith({
    int? supplyId,
    String? name,
    double? price,
    int? quantity,
  }) {
    return CartItem(
      supplyId: supplyId ?? this.supplyId,
      name: name ?? this.name,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
    );
  }
}
