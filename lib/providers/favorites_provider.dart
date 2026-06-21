import 'package:flutter/foundation.dart';

import '../models/product.dart';

class FavoritesProvider extends ChangeNotifier {
  final Map<String, Product> _favorites = {};

  List<Product> get favorites => List.unmodifiable(_favorites.values);

  bool get isEmpty => _favorites.isEmpty;

  void addToFavorites(Product product) {
    if (_favorites.containsKey(product.id)) {
      return;
    }

    _favorites[product.id] = product;
    notifyListeners();
  }

  void removeFromFavorites(Product product) {
    if (_favorites.remove(product.id) != null) {
      notifyListeners();
    }
  }

  void toggleFavorite(Product product) {
    if (isFavorite(product)) {
      removeFromFavorites(product);
    } else {
      addToFavorites(product);
    }
  }

  bool isFavorite(Product product) {
    return _favorites.containsKey(product.id);
  }
}
