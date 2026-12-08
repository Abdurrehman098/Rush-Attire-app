
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/model/product_model.dart';
import '../data/services/wishlist_service.dart';

class WishlistProvider extends ChangeNotifier {
  final WishlistService _wishlistService;
  final FirebaseAuth _auth;

  WishlistProvider({
    WishlistService? wishlistService,
    FirebaseAuth? auth,
  })  : _wishlistService = wishlistService ?? WishlistService(),
        _auth = auth ?? FirebaseAuth.instance {
    _authSubscription = _auth.authStateChanges().listen(
      _handleAuthChange,
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  List<ProductModel> _wishlistProducts = [];

  List<ProductModel> get wishlistProducts => _wishlistProducts;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  String? _userId;
  bool get isLoggedIn => _userId != null;

  StreamSubscription<User?>? _authSubscription;
  StreamSubscription<List<ProductModel>>? _wishlistSubscription;

  // Listen to Login / Logout
  Future<void> _handleAuthChange(User? user) async {
    await _wishlistSubscription?.cancel();
    _wishlistSubscription = null;

    _userId = user?.uid;
    _wishlistProducts = [];
    _error = null;

    if (user == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    _wishlistSubscription = _wishlistService
        .getWishlist(user.uid)
        .listen(
          (products) {
        _wishlistProducts = products;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (error) {
        _error = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  // Check Favorite
  bool isFavorite(ProductModel product) {
    return _wishlistProducts.any(
          (item) => item.id == product.id,
    );
  }

  // Add / Remove Favorite
  Future<void> toggleWishlist(ProductModel product) async {
    if (_userId == null) {
      _error = 'Please login to use Wishlist';
      notifyListeners();
      return;
    }

    try {
      _error = null;

      if (isFavorite(product)) {
        await _wishlistService.removeFromWishlist(
          userId: _userId!,
          productId: product.id,
        );
      } else {
        await _wishlistService.addToWishlist(
          userId: _userId!,
          product: product,
        );
      }
    } catch (e) {
      _error = 'Wishlist update failed: $e';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _wishlistSubscription?.cancel();
    super.dispose();
  }
}
