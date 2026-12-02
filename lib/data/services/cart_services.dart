
import 'package:cloud_firestore/cloud_firestore.dart';

class CartService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> userCart(String uid) {
    return _firestore
        .collection('users')
        .doc(uid)
        .collection('cart');
  }

  // Get cart items
  Stream<QuerySnapshot<Map<String, dynamic>>> getCart(String uid) {
    return userCart(uid).snapshots();
  }

  // Add or update cart item
  Future<void> saveCartItem(
      String uid,
      String key,
      Map<String, dynamic> data,
      ) async {
    await userCart(uid).doc(key).set(data);
  }

  // Delete one item
  Future<void> removeCartItem(String uid, String key) async {
    await userCart(uid).doc(key).delete();
  }

  // Delete complete cart
  Future<void> clearCart(String uid) async {
    final snapshot = await userCart(uid).get();

    final batch = _firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}
