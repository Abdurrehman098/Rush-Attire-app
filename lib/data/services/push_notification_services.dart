
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class PushNotificationService {
  static final FirebaseMessaging _messaging =
      FirebaseMessaging.instance;

  static final FirebaseAuth _auth = FirebaseAuth.instance;

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static final FlutterLocalNotificationsPlugin _localNotifications =
  FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel =
  AndroidNotificationChannel(
    'rush_attire_channel',
    'Rush Attire Notifications',
    description: 'Order and account notifications',
    importance: Importance.high,
  );

  static bool _isInitialized = false;

  static StreamSubscription<User?>? _authSubscription;
  static StreamSubscription<String>? _tokenSubscription;
  static StreamSubscription<RemoteMessage>? _messageSubscription;

  // Initialize Notifications
  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      const androidSettings =
      AndroidInitializationSettings('ic_notification');

      const initializationSettings = InitializationSettings(
        android: androidSettings,
      );

      await _localNotifications.initialize(
        settings: initializationSettings,
      );

      await _localNotifications
          .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>()
          ?.createNotificationChannel(_channel);

      await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      // Save token when user logs in
      _authSubscription =
          _auth.authStateChanges().listen((user) async {
            if (user != null) {
              await saveToken(user.uid);
            }
          });

      // Save refreshed token
      _tokenSubscription =
          _messaging.onTokenRefresh.listen((newToken) async {
            final user = _auth.currentUser;

            if (user != null) {
              await saveToken(user.uid, newToken);
            }
          });

      // Foreground notifications
      _messageSubscription =
          FirebaseMessaging.onMessage.listen(showNotification);

      _isInitialized = true;
    } catch (e) {
      debugPrint('Push Notification Error: $e');
    }
  }

  // Save FCM Token in Firestore
  static Future<void> saveToken(
      String userId, [
        String? newToken,
      ]) async {
    try {
      final token = newToken ?? await _messaging.getToken();

      if (token == null || token.isEmpty) return;

      await _firestore
          .collection('users')
          .doc(userId)
          .collection('fcmTokens')
          .doc(token)
          .set({
        'token': token,
        'createdAt': FieldValue.serverTimestamp(),
      });

      debugPrint('FCM Token Saved Successfully');
    } catch (e) {
      debugPrint('Token Save Error: $e');
    }
  }

  // Show Foreground Notification
  static Future<void> showNotification(
      RemoteMessage message,
      ) async {
    final title = message.notification?.title ??
        message.data['title'] ??
        'Rush Attire';

    final body = message.notification?.body ??
        message.data['message'] ??
        '';

    if (body.isEmpty) return;

    const androidDetails = AndroidNotificationDetails(
      'rush_attire_channel',
      'Rush Attire Notifications',
      channelDescription: 'Order and account notifications',
      importance: Importance.max,
      priority: Priority.high,
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
    );

    await _localNotifications.show(
      id: message.hashCode,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
    );
  }

  // Close Listeners
  static Future<void> dispose() async {
    await _authSubscription?.cancel();
    await _tokenSubscription?.cancel();
    await _messageSubscription?.cancel();

    _authSubscription = null;
    _tokenSubscription = null;
    _messageSubscription = null;

    _isInitialized = false;
  }
}
