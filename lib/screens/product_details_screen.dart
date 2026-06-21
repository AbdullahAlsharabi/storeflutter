import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/favorite_provider.dart';
import '../widgets/cart_badge.dart';
import 'cart_screen.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.product});

  final Product product;

  void _openCart(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const CartScreen()));
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title),
        actions: [CartBadge(onPressed: () => _openCart(context))],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          AspectRatio(
            aspectRatio: 16 / 11,
            child: Image.network(
              product.thumbnail,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: Icon(
                    Icons.chair_alt_outlined,
                    size: 72,
                    color: theme.colorScheme.primary,
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }

                return Container(
                  color: theme.colorScheme.surfaceContainerHighest,
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.categoryName,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  product.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '${product.price.toStringAsFixed(0)} \$',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (product.brand != null)
                      Chip(
                        avatar: const Icon(Icons.storefront, size: 18),
                        label: Text('العلامة: ${product.brand}'),
                      ),
                    if (product.rating != null)
                      Chip(
                        avatar: const Icon(Icons.star, size: 18),
                        label: Text('التقييم: ${product.rating!.toStringAsFixed(1)}'),
                      ),
                    if (product.stock != null)
                      Chip(
                        avatar: const Icon(Icons.inventory_2_outlined, size: 18),
                        label: Text('المخزون: ${product.stock}'),
                      ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  product.description ?? 'لا يوجد وصف متاح لهذا المنتج.',
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
                ),
                const SizedBox(height: 28),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          context.read<CartProvider>().addToCart(product);
                          _showMessage(context, 'تمت إضافة المنتج إلى السلة');
                        },
                        icon: const Icon(Icons.add_shopping_cart),
                        label: const Text('إضافة للسلة'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Consumer<FavoriteProvider>(
                        builder: (context, favoriteProvider, child) {
                          final isFavorite = favoriteProvider.isFavorite(
                            product.id,
                          );

                          return OutlinedButton.icon(
                            onPressed: () async {
                              await favoriteProvider.toggleFavorite(product);
                              if (!context.mounted) {
                                return;
                              }
                              _showMessage(
                                context,
                                isFavorite
                                    ? 'تمت إزالة المنتج من المفضلة'
                                    : 'تمت إضافة المنتج إلى المفضلة',
                              );
                            },
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                            ),
                            label: Text(
                              isFavorite ? 'إزالة من المفضلة' : 'إضافة للمفضلة',
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
