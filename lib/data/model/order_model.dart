
import 'package:cloud_firestore/cloud_firestore.dart';

class OrderProduct {
  final String name;
  final String imageUrl;
  final String color;
  final String size;
  final double price;
  final int quantity;
  final String status;

  OrderProduct({
    required this.name,
    required this.imageUrl,
    required this.color,
    required this.size,
    required this.price,
    required this.quantity,
    this.status = 'Pending',
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'imageUrl': imageUrl,
      'color': color,
      'size': size,
      'price': price,
      'quantity': quantity,
      'status': status,
    };
  }

  factory OrderProduct.fromMap(
      Map<String, dynamic> map, {
        String fallbackStatus = 'Pending',
      }) {
    return OrderProduct(
      name: map['name'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      color: map['color'] ?? '',
      size: map['size'] ?? '',
      price: (map['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      status: map['status'] ?? fallbackStatus,
    );
  }
}

class OrderModel {
  final String id;
  final String userId;
  final String status;
  final List<OrderProduct> products;
  final double totalAmount;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.status,
    required this.products,
    required this.totalAmount,
    required this.createdAt,
  });

  factory OrderModel.fromFirestore(
      DocumentSnapshot<Map<String, dynamic>> doc,
      ) {
    final data = doc.data() ?? {};

    final orderStatus = data['status'] ?? 'Pending';
    final productsList = data['products'] as List? ?? [];

    return OrderModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      status: orderStatus,
      products: productsList.map((item) {
        return OrderProduct.fromMap(
          Map<String, dynamic>.from(item as Map),
          fallbackStatus: orderStatus,
        );
      }).toList(),
      totalAmount:
      (data['totalAmount'] as num?)?.toDouble() ?? 0.0,
      createdAt: data['createdAt'] is Timestamp
          ? (data['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'status': status,
      'products': products.map((item) => item.toMap()).toList(),
      'totalAmount': totalAmount,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
