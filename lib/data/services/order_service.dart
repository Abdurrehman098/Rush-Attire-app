import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import '../model/order_model.dart';
import 'notification_services.dart';

class OrderService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;
  final NotificationService _notificationService;

  OrderService({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
    NotificationService? notificationService,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance,
        _notificationService =
            notificationService ?? NotificationService(firestore: firestore);

  Future<void> _sendNotification({
    required String userId,
    required String title,
    required String message,
    required String type,
  }) async {
    try {
      await _notificationService.addNotification(
        userId: userId,
        title: title,
        message: message,
        type: type,
      );
    } catch (e) {
      debugPrint('Notification Error: $e');
    }
  }

  Stream<List<OrderModel>> getOrders([String? uid]) {
    final userId = uid ?? _auth.currentUser?.uid;

    if (userId == null || userId.isEmpty) {
      return Stream.value([]);
    }

    debugPrint('Fetching Orders for User UID: $userId');

    return _firestore
        .collection('orders')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      debugPrint('Orders Found: ${snapshot.docs.length}');

      final orders =
      snapshot.docs.map((doc) => OrderModel.fromFirestore(doc)).toList();

      orders.sort(
            (a, b) => b.createdAt.compareTo(a.createdAt),
      );

      return orders;
    });
  }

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

    final orderRef = await _firestore.collection('orders').add({
      ...deliveryDetails,
      'userId': user.uid,
      'status': 'Pending',
      'paymentStatus': 'Pending',
      'products': products.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await _sendNotification(
      userId: user.uid,
      title: 'Order Placed Successfully',
      message:
      'Your order has been placed successfully. Order ID: ${orderRef.id}',
      type: 'order_placed',
    );
  }

  Future<void> cancelProduct({
    required String orderId,
    required int productIndex,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    final orderRef = _firestore.collection('orders').doc(orderId);

    final productName = await _firestore.runTransaction<String>(
          (transaction) async {
        final document = await transaction.get(orderRef);

        if (!document.exists) {
          throw Exception('Order not found.');
        }

        final data = document.data()!;

        if (data['userId'] != user.uid) {
          throw Exception('You cannot cancel this order.');
        }

        final rawProducts = data['products'] as List? ?? [];
        final products = rawProducts
            .map((item) => Map<String, dynamic>.from(item as Map))
            .toList();

        if (productIndex < 0 || productIndex >= products.length) {
          throw Exception('Product not found.');
        }

        final selectedProduct = products[productIndex];

        final productStatus =
            selectedProduct['status'] ?? data['status'] ?? 'Pending';

        if (productStatus != 'Pending') {
          throw Exception('Only pending products can be cancelled.');
        }

        products[productIndex]['status'] = 'Cancel';

        final allCancelled = products.every(
              (product) => product['status'] == 'Cancel',
        );

        transaction.update(orderRef, {
          'products': products,
          'status': allCancelled ? 'Cancel' : 'Pending',
        });

        return selectedProduct['name']?.toString() ?? 'Product';
      },
    );

    await _sendNotification(
      userId: user.uid,
      title: 'Product Cancelled',
      message: '$productName has been cancelled successfully.',
      type: 'product_cancelled',
    );
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
  }) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    final tokenResult = await user.getIdTokenResult(true);

    if (tokenResult.claims?['admin'] != true) {
      throw Exception('Only admin can update order status.');
    }

    final orderRef = _firestore.collection('orders').doc(orderId);

    await _firestore.runTransaction((transaction) async {
      final document = await transaction.get(orderRef);

      if (!document.exists) {
        throw Exception('Order not found.');
      }

      final data = document.data()!;

      final rawProducts = data['products'] as List? ?? [];
      final products = rawProducts
          .map((item) => Map<String, dynamic>.from(item as Map))
          .toList();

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