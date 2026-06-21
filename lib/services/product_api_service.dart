import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/product.dart';

class ProductApiService {
  static const String _baseUrl = 'https://dummyjson.com/products';

  Future<List<Product>> fetchProducts() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl?limit=100'));

      if (response.statusCode != 200) {
        throw Exception('فشل جلب المنتجات. رمز الحالة: ${response.statusCode}');
      }

      final decoded = json.decode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('تنسيق استجابة المنتجات غير صالح');
      }

      final productsJson = decoded['products'];

      if (productsJson is! List<dynamic>) {
        throw Exception('تنسيق قائمة المنتجات غير صالح');
      }

      return productsJson
          .map((item) => Product.fromJson(item as Map<String, dynamic>))
          .toList();
    } on FormatException catch (error) {
      throw Exception('فشل تحويل بيانات المنتجات: ${error.message}');
    } catch (error) {
      throw Exception('فشل الاتصال بالخادم: $error');
    }
  }

  Future<Product> fetchProductById(int id) async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/$id'));

      if (response.statusCode != 200) {
        throw Exception('فشل جلب المنتج. رمز الحالة: ${response.statusCode}');
      }

      final decoded = json.decode(response.body);

      if (decoded is! Map<String, dynamic>) {
        throw Exception('تنسيق استجابة المنتج غير صالح');
      }

      return Product.fromJson(decoded);
    } on FormatException catch (error) {
      throw Exception('فشل تحويل بيانات المنتج: ${error.message}');
    } catch (error) {
      throw Exception('فشل الاتصال بالخادم: $error');
    }
  }
}
