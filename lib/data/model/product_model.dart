
class ProductModel {
  final String id;

  // Basic Information
  final String name;
  final String description;
  final String imageUrl;

  // Product Categories
  // Men, Women, Kids
  final String category;

  // Shoes, Clothes, Accessories
  final String subCategory;

  // Summer, Winter, All Season
  final String season;

  // Pricing
  final double price;
  final double oldPrice;

  // Product Status
  final bool isOnSale;
  final bool isFeatured;

  // Product Details
  final List<String> sizes;
  final List<String> colors;
  final int stock;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.category,
    required this.subCategory,
    required this.season,
    required this.price,
    required this.oldPrice,
    required this.isOnSale,
    required this.isFeatured,
    required this.sizes,
    required this.colors,
    required this.stock,
  });

  // Firestore to Model
  factory ProductModel.fromMap(
      String id,
      Map<String, dynamic> data,
      ) {
    return ProductModel(
      id: id,

      // Basic Information
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      imageUrl: data['imageUrl'] ?? '',

      // Categories
      category: data['category'] ?? '',
      subCategory: data['subCategory'] ?? '',
      season: data['season'] ?? 'All Season',

      // Pricing
      price: (data['price'] as num?)?.toDouble() ?? 0.0,
      oldPrice: (data['oldPrice'] as num?)?.toDouble() ?? 0.0,

      // Status
      isOnSale: data['isOnSale'] ?? false,
      isFeatured: data['isFeatured'] ?? false,

      // Product Details
      sizes: List<String>.from(data['sizes'] ?? []),
      colors: List<String>.from(data['colors'] ?? []),

      stock: (data['stock'] as num?)?.toInt() ?? 0,
    );
  }

  // Model to Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'imageUrl': imageUrl,

      'category': category,
      'subCategory': subCategory,
      'season': season,

      'price': price,
      'oldPrice': oldPrice,

      'isOnSale': isOnSale,
      'isFeatured': isFeatured,

      'sizes': sizes,
      'colors': colors,

      'stock': stock,
    };
  }
}
