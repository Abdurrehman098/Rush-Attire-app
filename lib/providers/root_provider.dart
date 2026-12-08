import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:rush_attire_ecomerce/views/user/products_screens/products_screen.dart';
import 'package:rush_attire_ecomerce/views/user/profile_screen/profile_screen.dart';

import '../views/user/cart_screen/cart_screen.dart';
import '../views/user/home_screen/home_screen.dart';
import '../views/user/order_screen/orders_screen.dart';

class RootProvider extends ChangeNotifier {
  int selectedIndex = 0;
  StreamSubscription<User?>? _authSubscription;

  RootProvider() {
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (selectedIndex != 0) {
        selectedIndex = 0;
        notifyListeners();
      }
    });
  }

  void onClick(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void resetIndex() {
    selectedIndex = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    super.dispose();
  }
}

List<Widget> screens = [
  HomeScreen(),
  ProductsScreen(),
  CartScreen(),
  OrdersScreen(),
  ProfileScreen(),
];