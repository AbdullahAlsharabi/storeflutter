import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../services/local_json_storage_service.dart';
import '../services/product_api_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductProvider({
    ProductApiService? apiService,
    LocalJsonStorageService? storageService,
  })  : _apiService = apiService ?? ProductApiService(),
        _storageService = storageService ?? LocalJsonStorageService();

  final ProductApiService _apiService;
  final LocalJsonStorageService _storageService;

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isOffline = false;

  List<Product> get products => List.unmodifiable(_products);

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get isOffline => _isOffline;

  List<String> get categories {
    final uniqueCategories = _products
        .map((product) => product.category)
        .whereType<String>()
        .toSet()
        .toList();
    uniqueCategories.sort();
    return uniqueCategories;
  }

  List<Product> productsByCategory(String category) {
    return _products
        .where((product) => product.category == category)
        .toList(growable: false);
  }

  Product? findProductById(int id) {
    for (final product in _products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final fetchedProducts = await _apiService.fetchProducts();
      _products = fetchedProducts;
      _isOffline = false;
      _errorMessage = null;
      await _storageService.saveProductsCache(fetchedProducts);
    } catch (_) {
      try {
        final cachedProducts = await _storageService.loadProductsCache();

        if (cachedProducts.isNotEmpty) {
          _products = cachedProducts;
          _isOffline = true;
          _errorMessage =
              'أنت الآن في وضع Offline ويتم عرض آخر بيانات محفوظة';
        } else {
          _products = [];
          _isOffline = true;
          _errorMessage =
              'تعذر تحميل المنتجات. تحقق من اتصال الإنترنت وحاول مرة أخرى.';
        }
      } catch (cacheError) {
        _products = [];
        _isOffline = true;
        _errorMessage = 'تعذر تحميل المنتجات: $cacheError';
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
