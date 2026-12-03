
import 'dart:async';

import 'package:flutter/material.dart';

import '../data/model/order_model.dart';
import '../data/services/order_service.dart';

class OrderProvider extends ChangeNotifier {
  final OrderService service;

  OrderProvider(this.service) {
    getOrders();
  }

  StreamSubscription<List<OrderModel>>? _subscription;

  List<OrderModel> orders = [];

  bool isLoading = true;
  String? error;

  int selectedTab = 0;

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

  void getOrders() {
    isLoading = true;
    error = null;
    notifyListeners();

    _subscription?.cancel();

    _subscription = service.getOrders().listen(
          (data) {
        orders = data;
        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (e) {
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
    super.dispose();
  }
}
