class Product {
  const Product({
    required this.id,
    required this.title,
    this.description,
    required this.price,
    required this.thumbnail,
    this.images = const [],
    this.category,
    this.brand,
    this.rating,
    this.stock,
  });

  final int id;
  final String title;
  final String? description;
  final double price;
  final String thumbnail;
  final List<String> images;
  final String? category;
  final String? brand;
  final double? rating;
  final int? stock;

  String get name => title;

  String get imageUrl => thumbnail;

  String get categoryName => category ?? 'غير مصنف';

  String get categoryId => category ?? 'other';

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      thumbnail: json['thumbnail'] as String? ?? '',
      images: (json['images'] as List<dynamic>?)
              ?.map((image) => image.toString())
              .toList() ??
          const [],
      category: json['category'] as String?,
      brand: json['brand'] as String?,
      rating: _parseRating(json['rating']),
      stock: (json['stock'] as num?)?.toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'thumbnail': thumbnail,
      'images': images,
      'category': category,
      'brand': brand,
      'rating': rating,
      'stock': stock,
    };
  }

  static double? _parseRating(dynamic value) {
    if (value == null) {
      return null;
    }

    if (value is num) {
      return value.toDouble();
    }

    if (value is Map<String, dynamic>) {
      final rate = value['rate'];
      if (rate is num) {
        return rate.toDouble();
      }
    }

    return null;
  }
}
