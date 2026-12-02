
import '../model/cart_model.dart';
import '../services/cart_services.dart';

class CartRepository {
  final CartService service;

  CartRepository(this.service);

  Stream<List<CartItem>> getCart(String uid) {
    return service.getCart(uid).map((snapshot) {
      return snapshot.docs.map((doc) {
        return CartItem.fromMap(doc.data());
      }).toList();
    });
  }

  Future<void> saveCartItem(
      String uid,
      CartItem item,
      ) async {
    await service.saveCartItem(
      uid,
      item.key,
      item.toMap(),
    );
  }

  Future<void> removeCartItem(String uid, String key) async {
    await service.removeCartItem(uid, key);
  }

  Future<void> clearCart(String uid) async {
    await service.clearCart(uid);
  }
}
