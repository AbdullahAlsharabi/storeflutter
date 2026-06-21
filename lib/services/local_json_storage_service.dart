import '../models/product.dart';

import 'local_json_storage_service_io.dart'
    if (dart.library.html) 'local_json_storage_service_web.dart';

abstract class LocalJsonStorageService {
  static const String favoritesFileName = 'favorites.json';
  static const String productsCacheFileName = 'products_cache.json';

  factory LocalJsonStorageService() => createLocalJsonStorageService();

  Future<List<Product>> loadFavorites();

  Future<void> saveFavorites(List<Product> products);

  Future<List<Product>> loadProductsCache();

  Future<void> saveProductsCache(List<Product> products);
}
