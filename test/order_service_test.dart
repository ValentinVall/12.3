import 'package:flutter_test/flutter_test.dart';
import 'package:shop_master/models/cart_item.dart';
import 'package:shop_master/models/order.dart';
import 'package:shop_master/models/product.dart';
import 'package:shop_master/services/order_service.dart';

void main() {
  late OrderService orderService;

  setUp(() {
    orderService = OrderService();
  });

  group('OrderService Tests', () {
    test('Initial orders list should be empty', () {
      expect(orderService.orders.length, 0);
    });

    test('createOrder should add order to list', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];
      orderService.createOrder(items, 'user1');

      expect(orderService.orders.length, 1);
      expect(orderService.orders[0].userId, 'user1');
      expect(orderService.orders[0].status, OrderStatus.pending);
    });

    test('updateOrderStatus should change order status', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];
      orderService.createOrder(items, 'user1');

      final orderId = orderService.orders[0].id;
      orderService.updateOrderStatus(orderId, OrderStatus.shipped);

      expect(orderService.orders[0].status, OrderStatus.shipped);
    });

    test('getOrderById should return correct order', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];
      orderService.createOrder(items, 'user1');

      final orderId = orderService.orders[0].id;
      final order = orderService.getOrderById(orderId);

      expect(order, isNotNull);
      expect(order!.id, orderId);
    });

    test('getOrderById with non-existent id should return null', () {
      final order = orderService.getOrderById('nonexistent');
      expect(order, null);
    });

    test('getUserOrders should return only user orders', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];

      orderService.createOrder(items, 'user1');
      orderService.createOrder(items, 'user1');
      orderService.createOrder(items, 'user2');

      final user1Orders = orderService.getUserOrders('user1');
      final user2Orders = orderService.getUserOrders('user2');

      expect(user1Orders.length, 2);
      expect(user2Orders.length, 1);
    });

    test('calculateTotalRevenue should exclude cancelled orders', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 100.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];

      orderService.createOrder(items, 'user1');
      orderService.createOrder(items, 'user2');

      final order2Id = orderService.orders[1].id;
      orderService.updateOrderStatus(order2Id, OrderStatus.cancelled);

      final revenue = orderService.calculateTotalRevenue();
      expect(revenue, 100.0);
    });

    test('orders should be unmodifiable from outside', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final items = [CartItem(product: product)];
      orderService.createOrder(items, 'user1');

      final orders = orderService.orders;
      expect(() {
        orders.clear();
      }, throwsUnsupportedError);
    });
  });
}
