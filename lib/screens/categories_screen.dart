import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../providers/product_provider.dart';
import '../utils/category_helper.dart';
import '../widgets/cart_badge.dart';
import '../widgets/category_card.dart';
import 'cart_screen.dart';
import 'category_products_screen.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  void _openCategory(BuildContext context, Category category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CategoryProductsScreen(category: category),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CartScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الفئات'),
        actions: [CartBadge(onPressed: () => _openCart(context))],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          final categories = productProvider.categories
              .map(CategoryHelper.fromApiCategory)
              .toList(growable: false);

          if (productProvider.isLoading && categories.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (categories.isEmpty) {
            return Center(
              child: Text(
                productProvider.errorMessage ?? 'لا توجد فئات متاحة',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.15,
            ),
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];

              return CategoryCard(
                category: category,
                onTap: () => _openCategory(context, category),
              );
            },
          );
        },
      ),
    );
  }
}
