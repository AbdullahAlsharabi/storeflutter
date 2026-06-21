import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/product.dart';
import 'local_json_storage_service.dart';

LocalJsonStorageService createLocalJsonStorageService() {
  return _LocalJsonStorageServiceIo();
}

class _LocalJsonStorageServiceIo implements LocalJsonStorageService {
  Future<File> _getFile(String fileName) async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$fileName');
  }

  @override
  Future<List<Product>> loadFavorites() async {
    return _loadProductsFromFile(LocalJsonStorageService.favoritesFileName);
  }

  @override
  Future<void> saveFavorites(List<Product> products) async {
    await _saveProductsToFile(
      LocalJsonStorageService.favoritesFileName,
      products,
    );
  }

  @override
  Future<List<Product>> loadProductsCache() async {
    return _loadProductsFromFile(LocalJsonStorageService.productsCacheFileName);
  }

  @override
  Future<void> saveProductsCache(List<Product> products) async {
    await _saveProductsToFile(
      LocalJsonStorageService.productsCacheFileName,
      products,
    );
  }

  Future<List<Product>> _loadProductsFromFile(String fileName) async {
    try {
      final file = await _getFile(fileName);

      if (!await file.exists()) {
        return [];
      }

      final content = await file.readAsString();

      if (content.trim().isEmpty) {
        return [];
      }

      final decoded = json.decode(content);

      if (decoded is! List<dynamic>) {
        throw const FormatException('Expected a JSON array');
      }

      return decoded
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FormatException {
      throw Exception('فشل قراءة ملف $fileName: تنسيق JSON غير صالح');
    } catch (error) {
      throw Exception('فشل قراءة ملف $fileName: $error');
    }
  }

  Future<void> _saveProductsToFile(
    String fileName,
    List<Product> products,
  ) async {
    try {
      final file = await _getFile(fileName);
      final encoded = json.encode(products.map((product) => product.toJson()).toList());
      await file.writeAsString(encoded);
    } catch (error) {
      throw Exception('فشل حفظ ملف $fileName: $error');
    }
  }
}
