import 'package:flutter_test/flutter_test.dart';
import 'package:shop_master/services/store_service.dart';

void main() {
  late StoreService storeService;

  setUp(() {
    storeService = StoreService();
  });

  group('StoreService Tests', () {
    test('Initial cart should be empty', () {
      expect(storeService.cart.length, 0);
      expect(storeService.cartTotal, 0.0);
      expect(storeService.cartItemCount, 0);
    });

    test('Products list should not be empty after initialization', () {
      expect(storeService.products.isNotEmpty, true);
      expect(storeService.products.length, 5);
    });

    test('addToCart should add new product to cart', () {
      final product = storeService.products.first;
      storeService.addToCart(product);

      expect(storeService.cart.length, 1);
      expect(storeService.cartItemCount, 1);
      expect(storeService.cart[0].product.id, product.id);
    });

    test('addToCart should increase quantity for existing product', () {
      final product = storeService.products.first;
      storeService.addToCart(product);
      storeService.addToCart(product);

      expect(storeService.cart.length, 1);
      expect(storeService.cartItemCount, 2);
      expect(storeService.cart[0].quantity, 2);
    });

    test('removeFromCart should remove product from cart', () {
      final product = storeService.products.first;
      storeService.addToCart(product);
      storeService.removeFromCart(product.id);

      expect(storeService.cart.length, 0);
      expect(storeService.cartItemCount, 0);
    });

    test('updateCartItemQuantity should update item quantity', () {
      final product = storeService.products.first;
      storeService.addToCart(product);
      storeService.updateCartItemQuantity(product.id, 5);

      expect(storeService.cart[0].quantity, 5);
    });

    test('updateCartItemQuantity with 0 should remove item', () {
      final product = storeService.products.first;
      storeService.addToCart(product);
      storeService.updateCartItemQuantity(product.id, 0);

      expect(storeService.cart.length, 0);
    });

    test('clearCart should empty the cart', () {
      final product1 = storeService.products[0];
      final product2 = storeService.products[1];
      storeService.addToCart(product1);
      storeService.addToCart(product2);

      expect(storeService.cart.length, 2);

      storeService.clearCart();
      expect(storeService.cart.length, 0);
      expect(storeService.cartTotal, 0.0);
    });

    test('cartTotal should calculate correctly', () {
      final product1 = storeService.products[0]; // 129.99
      final product2 = storeService.products[1]; // 299.99
      storeService.addToCart(product1);
      storeService.addToCart(product2);

      final expectedTotal = product1.price + product2.price;
      expect(storeService.cartTotal, expectedTotal);
    });

    test('searchProducts should filter by name', () {
      final results = storeService.searchProducts('Headphones');
      expect(results.isNotEmpty, true);
      expect(results[0].name.contains('Headphones'), true);
    });

    test('searchProducts should filter by category', () {
      final results = storeService.searchProducts('Electronics');
      expect(results.isNotEmpty, true);
    });

    test('searchProducts with empty query should return all products', () {
      final results = storeService.searchProducts('');
      expect(results.length, storeService.products.length);
    });

    test('getProductsByCategory should return only matching products', () {
      final results = storeService.getProductsByCategory('Sports');
      expect(results.isNotEmpty, true);
      expect(results.every((p) => p.category == 'Sports'), true);
    });

    test('getProductsByCategory with no matches should return empty', () {
      final results = storeService.getProductsByCategory('NonExistent');
      expect(results.isEmpty, true);
    });

    test('cart should be unmodifiable from outside', () {
      final product = storeService.products.first;
      storeService.addToCart(product);

      final cart = storeService.cart;
      expect(() {
        cart.clear();
      }, throwsUnsupportedError);
    });
  });
}
