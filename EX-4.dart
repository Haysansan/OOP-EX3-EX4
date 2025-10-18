enum OrderType { pickup, delivery }

class Product {
  final int id;
  final String name;
  final double price;

  const Product({required this.id, required this.name, required this.price});
}

class OrderItem {
  final Product product;
  final int quantity;

  OrderItem({required this.product, required this.quantity}) {
    if (quantity <= 0) throw Exception("Quantity must be > 0");
  }

  double get subtotal => product.price * quantity;

  @override
  String toString() => "${product.name} x$quantity = \$${subtotal.toStringAsFixed(2)}";
}

class Order {
  final int id;
  final String customerName;
  final List<OrderItem> items;
  final OrderType type;
  final String? note;

  Order({
    required this.id,
    required this.customerName,
    required List<OrderItem> items,
    required this.type,
    this.note,
  }) : items = List.unmodifiable(items);

  factory Order.pickup({
    required int id,
    required String customerName,
    required List<OrderItem> items,
    String? note,
  }) {
    return Order(
      id: id,
      customerName: customerName,
      items: items,
      type: OrderType.pickup,
      note: note,
    );
  }

  factory Order.delivery({
    required int id,
    required String customerName,
    required List<OrderItem> items,
    String? note,
  }) {
    return Order(
      id: id,
      customerName: customerName,
      items: items,
      type: OrderType.delivery,
      note: note,
    );
  }

  double get total => items.fold(0, (sum, item) => sum + item.subtotal);

  @override
  String toString() {
    final typeName = type.name;
    return "Order #$id for $customerName ($typeName)\n"
           "${items.join("\n")}\n"
           "Total: \$${total.toStringAsFixed(2)}${note != null ? "\nNote: $note" : ""}";
  }
}

void main() {
  final p1 = Product(id: 1, name: "IPhone17", price: 1300.00);
  final p2 = Product(id: 2, name: "Macbook", price: 1600.00);

  final order0 = Order.pickup(
    id: 1001,
    customerName: "Ronan",
    items: [
      OrderItem(product: p1, quantity: 2),
      OrderItem(product: p2, quantity: 1),
    ],
    note: "Will pick up after 5 PM",
  );

  
  print(order0);
}
