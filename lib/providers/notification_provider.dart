
import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../data/model/notification_model.dart';
import '../data/repositories/notification_repository.dart';

class NotificationProvider extends ChangeNotifier {
  final NotificationRepository _repository;
  final FirebaseAuth _auth;

  NotificationProvider({
    NotificationRepository? repository,
    FirebaseAuth? auth,
  })  : _repository = repository ?? NotificationRepository(),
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

  List<NotificationModel> _notifications = [];

  List<NotificationModel> get notifications => _notifications;

  bool _isLoading = true;

  bool get isLoading => _isLoading;

  String? _error;

  String? get error => _error;

  String? _userId;

  String? get userId => _userId;

  bool get isLoggedIn => _userId != null;

  StreamSubscription<User?>? _authSubscription;

  StreamSubscription<List<NotificationModel>>?
  _notificationSubscription;

  // Unread Notifications Count
  int get unreadCount {
    return _notifications.where((item) => !item.isRead).length;
  }

  // Authentication Changes
  Future<void> _handleAuthChange(User? user) async {
    await _notificationSubscription?.cancel();

    _notificationSubscription = null;
    _userId = user?.uid;
    _notifications = [];
    _error = null;

    if (user == null) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    _notificationSubscription = _repository
        .getNotifications(user.uid)
        .listen(
          (notifications) {
        _notifications = notifications;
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

  // Add Notification
  Future<bool> addNotification({
    required String title,
    required String message,
    required String type,
  }) async {
    final currentUserId = _userId;

    if (currentUserId == null) {
      _error = 'Please login first';
      notifyListeners();
      return false;
    }

    try {
      await _repository.addNotification(
        userId: currentUserId,
        title: title,
        message: message,
        type: type,
      );

      _error = null;
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Mark as Read
  Future<bool> markAsRead(String notificationId) async {
    final currentUserId = _userId;

    if (currentUserId == null) return false;

    try {
      await _repository.markAsRead(
        userId: currentUserId,
        notificationId: notificationId,
      );

      _error = null;
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Delete Notification
  Future<bool> deleteNotification(String notificationId) async {
    final currentUserId = _userId;

    if (currentUserId == null) return false;

    try {
      await _repository.deleteNotification(
        userId: currentUserId,
        notificationId: notificationId,
      );

      _error = null;
      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  @override
  void dispose() {
    _authSubscription?.cancel();
    _notificationSubscription?.cancel();
    super.dispose();
  }
}
