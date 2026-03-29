import 'package:flutter_test/flutter_test.dart';
import 'package:shop_master/models/product.dart';
import 'package:shop_master/models/cart_item.dart';
import 'package:shop_master/models/order.dart';

void main() {
  group('Product Model Tests', () {
    test('Product should be created with correct values', () {
      const product = Product(
        id: '1',
        name: 'Test Product',
        category: 'Electronics',
        price: 99.99,
        rating: 4.5,
        stock: 10,
        description: 'A test product',
      );

      expect(product.id, '1');
      expect(product.name, 'Test Product');
      expect(product.price, 99.99);
      expect(product.stock, 10);
      expect(product.isAvailable, true);
    });

    test('Product should not be available when stock is 0', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Test',
        price: 10.0,
        rating: 4.0,
        stock: 0,
        description: 'Test',
      );

      expect(product.isAvailable, false);
    });

    test('Product equality should work based on id and price', () {
      const p1 = Product(
        id: '1',
        name: 'A',
        category: 'Cat1',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      const p2 = Product(
        id: '1',
        name: 'B',
        category: 'Cat2',
        price: 10.0,
        rating: 3.0,
        stock: 10,
        description: 'Other',
      );

      expect(p1, p2);
    });

    test('Product hash code should be consistent', () {
      const product = Product(
        id: 'test',
        name: 'Product',
        category: 'Cat',
        price: 5.0,
        rating: 4.0,
        stock: 3,
        description: 'Desc',
      );

      expect(product.hashCode, product.hashCode);
    });
  });

  group('CartItem Model Tests', () {
    test('CartItem should calculate subtotal correctly', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final item = CartItem(product: product, quantity: 3);

      expect(item.subtotal, 30.0);
    });

    test('CartItem quantity should default to 1', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final item = CartItem(product: product);

      expect(item.quantity, 1);
    });

    test('incrementQuantity should increase quantity', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final item = CartItem(product: product, quantity: 2);
      item.incrementQuantity();

      expect(item.quantity, 3);
    });

    test('decrementQuantity should decrease quantity but not below 1', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      final item = CartItem(product: product, quantity: 2);
      item.decrementQuantity();

      expect(item.quantity, 1);

      item.decrementQuantity();
      expect(item.quantity, 1);
    });
  });

  group('Order Model Tests', () {
    test('Order should calculate total amount correctly', () {
      const product1 = Product(
        id: '1',
        name: 'P1',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );
      const product2 = Product(
        id: '2',
        name: 'P2',
        category: 'Cat',
        price: 20.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );

      final items = [
        CartItem(product: product1, quantity: 2),
        CartItem(product: product2, quantity: 1),
      ];

      final order = Order(
        id: 'order1',
        items: items,
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
        userId: 'user1',
      );

      expect(order.totalAmount, 40.0);
    });

    test('Order should calculate item count correctly', () {
      const product = Product(
        id: '1',
        name: 'Test',
        category: 'Cat',
        price: 10.0,
        rating: 4.0,
        stock: 5,
        description: 'Desc',
      );

      final items = [CartItem(product: product, quantity: 5)];

      final order = Order(
        id: 'order1',
        items: items,
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
        userId: 'user1',
      );

      expect(order.itemCount, 5);
    });

    test('Order equality should work based on id', () {
      final order1 = Order(
        id: 'same',
        items: [],
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
        userId: 'user1',
      );

      final order2 = Order(
        id: 'same',
        items: [],
        status: OrderStatus.shipped,
        createdAt: DateTime.now(),
        userId: 'user2',
      );

      expect(order1, order2);
    });
  });
}
