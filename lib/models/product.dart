class Product {
  const Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.categoryName,
    required this.imageUrl,
    required this.price,
    required this.description,
  });

  final String id;
  final String name;
  final String categoryId;
  final String categoryName;
  final String imageUrl;
  final double price;
  final String description;
}
