import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class StoreService extends ChangeNotifier {
  final List<CartItem> _cart = [];
  final List<Product> _products = _initializeProducts();

  List<CartItem> get cart => List.unmodifiable(_cart);
  List<Product> get products => List.unmodifiable(_products);

  double get cartTotal =>
      _cart.fold(0, (total, item) => total + item.subtotal);

  int get cartItemCount =>
      _cart.fold(0, (count, item) => count + item.quantity);

  static List<Product> _initializeProducts() {
    return [
      const Product(
        id: '1',
        name: 'Premium Headphones',
        category: 'Electronics',
        price: 129.99,
        rating: 4.5,
        stock: 15,
        description: 'High-quality wireless headphones with noise cancellation.',
      ),
      const Product(
        id: '2',
        name: 'Smartwatch Pro',
        category: 'Electronics',
        price: 299.99,
        rating: 4.8,
        stock: 8,
        description: 'Advanced smartwatch with fitness tracking and GPS.',
      ),
      const Product(
        id: '3',
        name: 'Yoga Mat',
        category: 'Sports',
        price: 35.00,
        rating: 4.2,
        stock: 25,
        description: 'Non-slip yoga mat for comfortable practice.',
      ),
      const Product(
        id: '4',
        name: 'Coffee Maker',
        category: 'Home',
        price: 45.50,
        rating: 4.6,
        stock: 12,
        description: 'Automatic coffee maker with thermal carafe.',
      ),
      const Product(
        id: '5',
        name: 'Running Shoes',
        category: 'Sports',
        price: 89.99,
        rating: 4.7,
        stock: 20,
        description: 'Lightweight running shoes with superior comfort.',
      ),
    ];
  }

  void addToCart(Product product) {
    final existingIndex =
        _cart.indexWhere((item) => item.product.id == product.id);

    if (existingIndex >= 0) {
      _cart[existingIndex].incrementQuantity();
    } else {
      _cart.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _cart.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateCartItemQuantity(String productId, int quantity) {
    final item = _cart.firstWhere(
      (item) => item.product.id == productId,
      orElse: () => CartItem(
        product: const Product(
          id: '',
          name: '',
          category: '',
          price: 0,
          rating: 0,
          stock: 0,
          description: '',
        ),
      ),
    );

    if (quantity <= 0) {
      removeFromCart(productId);
    } else {
      item.quantity = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;

    return _products
        .where((product) =>
            product.name.toLowerCase().contains(query.toLowerCase()) ||
            product.category.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  List<Product> getProductsByCategory(String category) {
    return _products
        .where((product) => product.category == category)
        .toList();
  }
}
