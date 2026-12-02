
import 'package:rush_attire_ecomerce/data/model/product_model.dart';

class CartItem {
  final ProductModel product;
  final String selectedSize;
  final String selectedColor;
  int quantity;

  CartItem({
    required this.product,
    required this.selectedSize,
    required this.selectedColor,
    this.quantity = 1,
  });

  String get key => '${product.id}_${selectedSize}_$selectedColor';

  Map<String, dynamic> toMap() {
    return {
      'productId': product.id,
      'productData': product.toMap(),
      'selectedSize': selectedSize,
      'selectedColor': selectedColor,
      'quantity': quantity,
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    final productId = map['productId'] ?? '';

    return CartItem(
      product: ProductModel.fromMap(
        productId,
        Map<String, dynamic>.from(map['productData'] ?? {}),
      ),
      selectedSize: map['selectedSize'] ?? '',
      selectedColor: map['selectedColor'] ?? '',
      quantity: map['quantity'] ?? 1,
    );
  }
}
