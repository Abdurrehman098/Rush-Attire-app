
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CheckoutRepository {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  CheckoutRepository({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String get _userId {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please login first.');
    }

    return user.uid;
  }

  Future<void> saveDeliveryInfo(
      Map<String, dynamic> data,
      ) async {
    await _firestore
        .collection('users')
        .doc(_userId)
        .collection('checkout')
        .doc('delivery')
        .set(data);
  }

  Future<Map<String, dynamic>?> getDeliveryInfo() async {
    final document = await _firestore
        .collection('users')
        .doc(_userId)
        .collection('checkout')
        .doc('delivery')
        .get();

    if (!document.exists) {
      return null;
    }

    return document.data();
  }
}
