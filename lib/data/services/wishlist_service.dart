
import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/product_model.dart';

class WishlistService {
  final FirebaseFirestore _firestore;

  WishlistService({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  // User Wishlist Collection
  CollectionReference<Map<String, dynamic>> _wishlistCollection(
      String userId,
      ) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('wishlist');
  }

  // Add Product
  Future<void> addToWishlist({
    required String userId,
    required ProductModel product,
  }) async {
    await _wishlistCollection(userId)
        .doc(product.id)
        .set({
      ...product.toMap(),
      'addedAt': FieldValue.serverTimestamp(),
    });
  }

  // Remove Product
  Future<void> removeFromWishlist({
    required String userId,
    required String productId,
  }) async {
    await _wishlistCollection(userId)
        .doc(productId)
        .delete();
  }

  // Get Wishlist Products
  Stream<List<ProductModel>> getWishlist(String userId) {
    return _wishlistCollection(userId)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return ProductModel.fromMap(
          doc.id,
          doc.data(),
        );
      }).toList();
    });
  }
}
