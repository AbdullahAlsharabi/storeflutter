import 'package:flutter/foundation.dart';

import '../models/product.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get totalPrice => product.price * quantity;

  CartItem copyWith({int? quantity}) {
    return CartItem(product: product, quantity: quantity ?? this.quantity);
  }
}

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => List.unmodifiable(_items.values);

  bool get isEmpty => _items.isEmpty;

  int get cartCount {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  double get totalPrice {
    return _items.values.fold(0, (sum, item) => sum + item.totalPrice);
  }

  void addToCart(Product product) {
    final existingItem = _items[product.id];

    if (existingItem == null) {
      _items[product.id] = CartItem(product: product, quantity: 1);
    } else {
      _items[product.id] = existingItem.copyWith(
        quantity: existingItem.quantity + 1,
      );
    }

    notifyListeners();
  }

  void decreaseQuantity(Product product) {
    final existingItem = _items[product.id];

    if (existingItem == null) {
      return;
    }

    if (existingItem.quantity <= 1) {
      _items.remove(product.id);
    } else {
      _items[product.id] = existingItem.copyWith(
        quantity: existingItem.quantity - 1,
      );
    }

    notifyListeners();
  }

  void removeFromCart(Product product) {
    if (_items.remove(product.id) != null) {
      notifyListeners();
    }
  }

  void clearCart() {
    if (_items.isEmpty) {
      return;
    }

    _items.clear();
    notifyListeners();
  }
}
