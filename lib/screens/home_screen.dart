import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/category.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../utils/category_helper.dart';
import '../widgets/cart_badge.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import 'cart_screen.dart';
import 'categories_screen.dart';
import 'category_products_screen.dart';
import 'favorites_screen.dart';
import 'product_details_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openCart(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CartScreen()));
  }

  void _openFavorites(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const FavoritesScreen()));
  }

  void _openCategories(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CategoriesScreen()));
  }

  void _openCategory(BuildContext context, Category category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CategoryProductsScreen(category: category),
      ),
    );
  }

  void _openProduct(BuildContext context, Product product) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(product: product),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('متجر المفروشات'),
        actions: [
          IconButton(
            tooltip: 'المفضلة',
            onPressed: () => _openFavorites(context),
            icon: const Icon(Icons.favorite_border),
          ),
          CartBadge(onPressed: () => _openCart(context)),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, productProvider, child) {
          if (productProvider.isLoading && productProvider.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (productProvider.products.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.cloud_off_outlined,
                      size: 56,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      productProvider.errorMessage ??
                          'لا توجد منتجات متاحة حاليًا',
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: productProvider.loadProducts,
                      icon: const Icon(Icons.refresh),
                      label: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            );
          }

          final categories = productProvider.categories
              .map(CategoryHelper.fromApiCategory)
              .toList(growable: false);

          return CustomScrollView(
            slivers: [
              if (productProvider.isOffline)
                SliverToBoxAdapter(
                  child: MaterialBanner(
                    backgroundColor: Colors.orange.shade50,
                    content: Text(
                      productProvider.errorMessage ??
                          'أنت الآن في وضع Offline ويتم عرض آخر بيانات محفوظة',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    leading: Icon(
                      Icons.wifi_off,
                      color: Colors.orange.shade800,
                    ),
                    actions: const [SizedBox.shrink()],
                  ),
                ),
              if (productProvider.isLoading)
                const SliverToBoxAdapter(
                  child: LinearProgressIndicator(minHeight: 3),
                ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: _HomeHeader(theme: theme),
                ),
              ),
              SliverToBoxAdapter(
                child: _SectionHeader(
                  title: 'الفئات',
                  actionText: 'عرض الكل',
                  onActionPressed: () => _openCategories(context),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 150,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final category = categories[index];

                      return SizedBox(
                        width: 145,
                        child: CategoryCard(
                          category: category,
                          onTap: () => _openCategory(context, category),
                        ),
                      );
                    },
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemCount: categories.length,
                  ),
                ),
              ),
              for (final category in categories) ...[
                SliverToBoxAdapter(
                  child: _SectionHeader(
                    title: category.name,
                    actionText: 'المزيد',
                    onActionPressed: () => _openCategory(context, category),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 290,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        final products = productProvider.productsByCategory(
                          category.id,
                        );
                        final product = products[index];

                        return SizedBox(
                          width: 210,
                          child: ProductCard(
                            product: product,
                            onTap: () => _openProduct(context, product),
                          ),
                        );
                      },
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: 12),
                      itemCount: productProvider
                          .productsByCategory(category.id)
                          .length,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 8)),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=1200&q=80',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: theme.colorScheme.primary,
                child: const Icon(
                  Icons.chair_alt_outlined,
                  color: Colors.white,
                  size: 64,
                ),
              );
            },
          ),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerRight,
                end: Alignment.centerLeft,
                colors: [
                  Colors.black.withValues(alpha: .58),
                  Colors.black.withValues(alpha: .12),
                ],
              ),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 280),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'دار المفروشات',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'اختيارات هادئة للمنزل، من غرف النوم إلى السجاد والستائر.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.actionText,
    required this.onActionPressed,
  });

  final String title;
  final String actionText;
  final VoidCallback onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          TextButton(onPressed: onActionPressed, child: Text(actionText)),
        ],
      ),
    );
  }
}
