import '../utils/constants.dart';

class ProductModel {
  final String id;
  final String name;
  final double price;
  final String category;
  final String image;          // relative path jo backend se aata hai
  final String description;
  final int stock;
  final bool featured;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.image,
    required this.description,
    required this.stock,
    required this.featured,
  });

  // ✅ Yahi wo getter hai jo full image URL bana deta hai
  String get imageUrl {
    if (image.isEmpty) return '';
    return '${AppConstants.serverUrl}/$image';
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      stock: json['stock'] ?? 0,
      featured: json['featured'] ?? false,
    );
  }
}