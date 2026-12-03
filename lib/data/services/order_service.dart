
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/order_model.dart';

class OrderService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  OrderService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  // Get current user's orders
  Stream<List<OrderModel>> getOrders() {
    final user = _auth.currentUser;

    if (user == null) {
      return Stream.value([]);
    }

    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: user.uid)
        .snapshots()
        .map((snapshot) {
      final orders = snapshot.docs
          .map((doc) => OrderModel.fromFirestore(doc))
          .toList();

      orders.sort(
            (a, b) => b.createdAt.compareTo(a.createdAt),
      );

      return orders;
    });
  }

  // Create new order
  Future<void> createOrder({
    required List<OrderProduct> products,
    required double totalAmount,
    required Map<String, dynamic> deliveryDetails,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    if (products.isEmpty) {
      throw Exception('Your cart is empty.');
    }

    await _firestore.collection('orders').add({
      'userId': user.uid,
      'status': 'Pending',
      'paymentStatus': 'Pending',
      'products': products.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      ...deliveryDetails,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  // Cancel only selected product
  Future<void> cancelProduct({
    required String orderId,
    required int productIndex,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    final orderRef = _firestore.collection('orders').doc(orderId);

    await _firestore.runTransaction((transaction) async {
      final document = await transaction.get(orderRef);

      if (!document.exists) {
        throw Exception('Order not found.');
      }

      final data = document.data()!;

      if (data['userId'] != user.uid) {
        throw Exception('You cannot cancel this order.');
      }

      final products = List<Map<String, dynamic>>.from(
        (data['products'] as List? ?? []).map(
              (item) => Map<String, dynamic>.from(item as Map),
        ),
      );

      if (productIndex < 0 || productIndex >= products.length) {
        throw Exception('Product not found.');
      }

      final selectedProduct = products[productIndex];

      final productStatus =
          selectedProduct['status'] ?? data['status'] ?? 'Pending';

      if (productStatus != 'Pending') {
        throw Exception('Only pending products can be cancelled.');
      }

      // Change only selected product status
      products[productIndex]['status'] = 'Cancel';

      // Check whether all products are cancelled
      final allCancelled = products.every(
            (product) => product['status'] == 'Cancel',
      );

      transaction.update(orderRef, {
        'products': products,
        'status': allCancelled ? 'Cancel' : 'Pending',
      });
    });
  }

  // Update order status (admin operation)
  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    final orderRef = _firestore.collection('orders').doc(orderId);

    await _firestore.runTransaction((transaction) async {
      final document = await transaction.get(orderRef);

      if (!document.exists) {
        throw Exception('Order not found.');
      }

      final data = document.data()!;

      final products = List<Map<String, dynamic>>.from(
        (data['products'] as List? ?? []).map(
              (item) => Map<String, dynamic>.from(item as Map),
        ),
      );

      for (final product in products) {
        product['status'] = status;
      }

      transaction.update(orderRef, {
        'status': status,
        'products': products,
      });
    });
  }
}
