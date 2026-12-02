import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firebase =
      FirebaseFirestore.instance;

  // Get Products
  Stream<QuerySnapshot<Map<String, dynamic>>> getProducts() {
    return _firebase
        .collection('products')
        .snapshots();
  }

  // Get Categories
  Stream<QuerySnapshot<Map<String, dynamic>>> getCategories() {
    return _firebase
        .collection('categories')
        .snapshots();
  }

  // Get Banners
  Stream<QuerySnapshot<Map<String, dynamic>>> getBanners() {
    return _firebase
        .collection('banners')
        .snapshots();
  }
}