import 'cart_item.dart';

enum OrderStatus { pending, confirmed, shipped, delivered, cancelled }

class Order {
  final String id;
  final List<CartItem> items;
  final OrderStatus status;
  final DateTime createdAt;
  final String userId;

  Order({
    required this.id,
    required this.items,
    required this.status,
    required this.createdAt,
    required this.userId,
  });

  double get totalAmount => items.fold(0, (sum, item) => sum + item.subtotal);

  int get itemCount => items.fold(0, (sum, item) => sum + item.quantity);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Order &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
