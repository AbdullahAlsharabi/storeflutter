import 'package:flutter/material.dart';

import '../models/category.dart';

class CategoryHelper {
  const CategoryHelper._();

  static Category fromApiCategory(String apiCategory) {
    return Category(
      id: apiCategory,
      name: _displayName(apiCategory),
      icon: _iconForCategory(apiCategory),
    );
  }

  static String _displayName(String apiCategory) {
    switch (apiCategory) {
      case 'smartphones':
        return 'هواتف ذكية';
      case 'laptops':
        return 'حاسبات محمولة';
      case 'fragrances':
        return 'عطور';
      case 'skincare':
        return 'عناية بالبشرة';
      case 'groceries':
        return 'بقالة';
      case 'home-decoration':
        return 'ديكور منزلي';
      case 'furniture':
        return 'أثاث';
      case 'tops':
        return 'ملابس علوية';
      case 'womens-dresses':
        return 'فساتين نسائية';
      case 'womens-shoes':
        return 'أحذية نسائية';
      case 'mens-shirts':
        return 'قمصان رجالية';
      case 'mens-shoes':
        return 'أحذية رجالية';
      case 'mens-watches':
        return 'ساعات رجالية';
      case 'womens-watches':
        return 'ساعات نسائية';
      case 'womens-bags':
        return 'حقائب نسائية';
      case 'womens-jewellery':
        return 'مجوهرات نسائية';
      case 'sunglasses':
        return 'نظارات شمسية';
      case 'automotive':
        return 'سيارات';
      case 'motorcycle':
        return 'دراجات نارية';
      case 'lighting':
        return 'إضاءة';
      case 'smartphones-accessories':
        return 'إكسسوارات الهاتف';
      case 'mobile-accessories':
        return 'إكسسوارات الجوال';
      case 'tablets':
        return 'أجهزة لوحية';
      case 'vehicle':
        return 'مركبات';
      case 'sports-accessories':
        return 'إكسسوارات رياضية';
      case 'kitchen-accessories':
        return 'إكسسوارات مطبخ';
      default:
        return apiCategory.replaceAll('-', ' ');
    }
  }

  static IconData _iconForCategory(String apiCategory) {
    switch (apiCategory) {
      case 'smartphones':
      case 'mobile-accessories':
      case 'smartphones-accessories':
        return Icons.smartphone;
      case 'laptops':
      case 'tablets':
        return Icons.laptop_mac;
      case 'fragrances':
        return Icons.spa;
      case 'skincare':
        return Icons.face_retouching_natural;
      case 'groceries':
        return Icons.shopping_basket;
      case 'home-decoration':
      case 'lighting':
        return Icons.light;
      case 'furniture':
        return Icons.chair_alt_outlined;
      case 'tops':
      case 'womens-dresses':
      case 'mens-shirts':
        return Icons.checkroom;
      case 'womens-shoes':
      case 'mens-shoes':
        return Icons.directions_walk;
      case 'mens-watches':
      case 'womens-watches':
        return Icons.watch;
      case 'womens-bags':
        return Icons.shopping_bag_outlined;
      case 'womens-jewellery':
        return Icons.diamond_outlined;
      case 'sunglasses':
        return Icons.wb_sunny_outlined;
      case 'automotive':
      case 'vehicle':
      case 'motorcycle':
        return Icons.directions_car_filled_outlined;
      case 'sports-accessories':
        return Icons.sports_soccer;
      case 'kitchen-accessories':
        return Icons.kitchen;
      default:
        return Icons.category_outlined;
    }
  }
}
