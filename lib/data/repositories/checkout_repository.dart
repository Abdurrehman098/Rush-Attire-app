import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/checkout_model.dart';

class CheckoutRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> placeOrder(CheckoutModel order) async {
    await _firestore.collection('orders').add(order.toMap());
  }
}