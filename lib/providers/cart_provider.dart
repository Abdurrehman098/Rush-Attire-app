
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/model/cart_model.dart';
import '../data/model/product_model.dart';
import '../data/repositories/cart_repository.dart';

class CartProvider extends ChangeNotifier {
  final CartRepository repository;

  CartProvider(this.repository) {
    _listenToAuth();
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final double deliveryFee = 10.0;

  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  bool isLoading = true;
  String? error;

  StreamSubscription<User?>? _authSubscription;
  StreamSubscription<List<CartItem>>? _cartSubscription;

  String? get _uid => _auth.currentUser?.uid;

  // Listen to login and logout
  void _listenToAuth() {
    _authSubscription = _auth.authStateChanges().listen((user) {
      _cartSubscription?.cancel();
      _items.clear();

      if (user == null) {
        isLoading = false;
        error = null;
        notifyListeners();
        return;
      }

      _listenToCart(user.uid);
    });
  }

  // Listen to Firebase cart
  void _listenToCart(String uid) {
    isLoading = true;
    error = null;
    notifyListeners();

    _cartSubscription = repository.getCart(uid).listen(
          (cartItems) {
        _items.clear();

        for (final item in cartItems) {
          _items[item.key] = item;
        }

        isLoading = false;
        error = null;
        notifyListeners();
      },
      onError: (e) {
        isLoading = false;
        error = e.toString();
        notifyListeners();
      },
    );
  }

  // Total quantity
  int get totalItems {
    return _items.values.fold(
      0,
          (total, item) => total + item.quantity,
    );
  }

  // Subtotal
  double get subtotal {
    return _items.values.fold(
      0.0,
          (total, item) =>
      total + (item.product.price * item.quantity),
    );
  }

  // Shipping
  double get shippingFee {
    return _items.isEmpty ? 0 : deliveryFee;
  }

  // Grand total
  double get grandTotal => subtotal + shippingFee;

  // Add to cart
  Future<void> addToCart({
    required ProductModel product,
    required String size,
    required String color,
    int quantity = 1,
  }) async {
    final uid = _uid;

    if (uid == null || quantity < 1) return;

    final key = '${product.id}_${size}_$color';
    final existingItem = _items[key];

    final newQuantity =
        (existingItem?.quantity ?? 0) + quantity;

    if (product.stock > 0 && newQuantity > product.stock) {
      return;
    }

    final item = CartItem(
      product: product,
      selectedSize: size,
      selectedColor: color,
      quantity: newQuantity,
    );

    await repository.saveCartItem(uid, item);
  }

  // Increase quantity
  Future<void> increaseQuantity(String key) async {
    final uid = _uid;
    final item = _items[key];

    if (uid == null || item == null) return;

    if (item.product.stock > 0 &&
        item.quantity >= item.product.stock) {
      return;
    }

    final updatedItem = CartItem(
      product: item.product,
      selectedSize: item.selectedSize,
      selectedColor: item.selectedColor,
      quantity: item.quantity + 1,
    );

    await repository.saveCartItem(uid, updatedItem);
  }

  // Decrease quantity
  Future<void> decreaseQuantity(String key) async {
    final uid = _uid;
    final item = _items[key];

    if (uid == null || item == null) return;

    if (item.quantity > 1) {
      final updatedItem = CartItem(
        product: item.product,
        selectedSize: item.selectedSize,
        selectedColor: item.selectedColor,
        quantity: item.quantity - 1,
      );

      await repository.saveCartItem(uid, updatedItem);
    }
  }

  // Remove item
  Future<void> removeItem(String key) async {
    final uid = _uid;

    if (uid == null) return;

    await repository.removeCartItem(uid, key);
  }

  // Clear complete cart
  Future<void> clearCart() async {
    final uid = _uid;

    if (uid == null) return;

    await repository.clearCart(uid);
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _cartSubscription?.cancel();
    super.dispose();
  }
}
