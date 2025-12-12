import 'package:flutter/foundation.dart';

class CartProduct {
  final String id;
  final String name;
  final double price;
  final String image;

  CartProduct({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
  });
}

class CartItem {
  final CartProduct product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class CartService extends ChangeNotifier {
  CartService._internal();
  static final CartService instance = CartService._internal();

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  void addProduct(CartProduct product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void removeProduct(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (!_items.containsKey(productId)) return;
    if (quantity <= 0) {
      _items.remove(productId);
    } else {
      _items[productId]!.quantity = quantity;
    }
    notifyListeners();
  }

  double get subtotal => _items.values.fold(0.0,
      (prev, item) => prev + item.product.price * item.quantity);

  /// Total de unidades en el carrito (suma de cantidades)
  int get totalItems => _items.values.fold(0, (prev, item) => prev + item.quantity);

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
