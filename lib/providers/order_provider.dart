import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/model/order_model.dart';
import '../data/services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService service;

  StreamSubscription<List<OrderModel>>? _subscription;
  StreamSubscription<User?>? _authSubscription;

  List<OrderModel> orders = [];

  bool isLoading = true;
  String? error;

  int selectedTab = 0;

  OrderProvider(this.service) {
    _authSubscription =
        FirebaseAuth.instance.authStateChanges().listen((User? user) {
          if (user != null) {
            getOrders(user.uid);
          } else {
            _subscription?.cancel();
            orders = [];
            isLoading = false;
            error = null;
            notifyListeners();
          }
        });
  }

  String get selectedStatus {
    switch (selectedTab) {
      case 0:
        return 'Pending';
      case 1:
        return 'Delivered';
      case 2:
        return 'Cancel';
      default:
        return 'Pending';
    }
  }

  List<OrderModel> get currentOrders {
    return orders.where((order) {
      return order.products.any(
            (product) => product.status == selectedStatus,
      );
    }).toList();
  }

  void getOrders([String? uid]) {
    final targetUid = uid ?? FirebaseAuth.instance.currentUser?.uid;

    if (targetUid == null) {
      orders = [];
      isLoading = false;
      error = null;
      notifyListeners();
      return;
    }

    isLoading = true;
    error = null;
    notifyListeners();

    _subscription?.cancel();

    _subscription = service.getOrders(targetUid).listen(
          (data) {
        orders = data;
        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (e) {
        debugPrint('Order Stream Error: $e');
        error = e.toString();
        isLoading = false;
        notifyListeners();
      },
    );
  }

  void changeTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  Future<bool> cancelProduct({
    required String orderId,
    required int productIndex,
  }) async {
    try {
      await service.cancelProduct(
        orderId: orderId,
        productIndex: productIndex,
      );

      return true;
    } catch (e) {
      debugPrint('Cancel Product Error: $e');
      return false;
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _authSubscription?.cancel();
    super.dispose();
  }
}