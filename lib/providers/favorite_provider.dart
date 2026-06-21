import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/local_json_storage_service.dart';

class FavoriteProvider extends ChangeNotifier {
  FavoriteProvider({LocalJsonStorageService? storageService})
      : _storageService = storageService ?? LocalJsonStorageService();

  final LocalJsonStorageService _storageService;
  final List<Product> _favorites = [];

  List<Product> get favorites => List.unmodifiable(_favorites);

  bool get isEmpty => _favorites.isEmpty;

  Future<void> loadFavorites() async {
    try {
      final savedFavorites = await _storageService.loadFavorites();
      _favorites
        ..clear()
        ..addAll(savedFavorites);
      notifyListeners();
    } catch (_) {
      _favorites.clear();
      notifyListeners();
    }
  }

  Future<void> addFavorite(Product product) async {
    if (isFavorite(product.id)) {
      return;
    }

    _favorites.add(product);
    notifyListeners();
    await _persistFavorites();
  }

  Future<void> removeFavorite(int productId) async {
    final removedCount =
        _favorites.where((product) => product.id == productId).length;

    if (removedCount == 0) {
      return;
    }

    _favorites.removeWhere((product) => product.id == productId);
    notifyListeners();
    await _persistFavorites();
  }

  Future<void> toggleFavorite(Product product) async {
    if (isFavorite(product.id)) {
      await removeFavorite(product.id);
    } else {
      await addFavorite(product);
    }
  }

  bool isFavorite(int productId) {
    return _favorites.any((product) => product.id == productId);
  }

  Future<void> _persistFavorites() async {
    try {
      await _storageService.saveFavorites(_favorites);
    } catch (_) {
      // Keep in-memory favorites even if persistence fails temporarily.
    }
  }
}
