import 'dart:convert';

import 'package:web/web.dart' as web;

import '../models/product.dart';
import 'local_json_storage_service.dart';

LocalJsonStorageService createLocalJsonStorageService() {
  return _LocalJsonStorageServiceWeb();
}

class _LocalJsonStorageServiceWeb implements LocalJsonStorageService {
  @override
  Future<List<Product>> loadFavorites() async {
    return _loadProducts(LocalJsonStorageService.favoritesFileName);
  }

  @override
  Future<void> saveFavorites(List<Product> products) async {
    await _saveProducts(LocalJsonStorageService.favoritesFileName, products);
  }

  @override
  Future<List<Product>> loadProductsCache() async {
    return _loadProducts(LocalJsonStorageService.productsCacheFileName);
  }

  @override
  Future<void> saveProductsCache(List<Product> products) async {
    await _saveProducts(
      LocalJsonStorageService.productsCacheFileName,
      products,
    );
  }

  List<Product> _loadProducts(String key) {
    try {
      final content = web.window.localStorage.getItem(key);

      if (content == null || content.trim().isEmpty) {
        return [];
      }

      final decoded = json.decode(content);

      if (decoded is! List<dynamic>) {
        return [];
      }

      return decoded
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveProducts(String key, List<Product> products) async {
    final encoded = json.encode(products.map((product) => product.toJson()).toList());
    web.window.localStorage.setItem(key, encoded);
  }
}
