import 'package:flutter/foundation.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderService extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => List.unmodifiable(_orders);

  void createOrder(List<CartItem> items, String userId) {
    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      items: items,
      status: OrderStatus.pending,
      createdAt: DateTime.now(),
      userId: userId,
    );
    _orders.add(order);
    notifyListeners();
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final orderIndex = _orders.indexWhere((order) => order.id == orderId);
    if (orderIndex >= 0) {
      _orders[orderIndex] = Order(
        id: _orders[orderIndex].id,
        items: _orders[orderIndex].items,
        status: status,
        createdAt: _orders[orderIndex].createdAt,
        userId: _orders[orderIndex].userId,
      );
      notifyListeners();
    }
  }

  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  List<Order> getUserOrders(String userId) {
    return _orders.where((order) => order.userId == userId).toList();
  }

  double calculateTotalRevenue() {
    return _orders
        .where((order) => order.status != OrderStatus.cancelled)
        .fold(0, (total, order) => total + order.totalAmount);
  }
}
