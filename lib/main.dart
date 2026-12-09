import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart' hide FirebaseService;
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:rush_attire_ecomerce/data/repositories/auth_repository.dart';
import 'package:rush_attire_ecomerce/data/repositories/home_repository.dart';

import 'package:rush_attire_ecomerce/data/services/firebase_auth_service.dart';
import 'package:rush_attire_ecomerce/data/services/firebase_services.dart';
import 'package:rush_attire_ecomerce/data/services/push_notification_services.dart';
import 'package:rush_attire_ecomerce/data/services/cart_services.dart';
import 'package:rush_attire_ecomerce/data/services/order_service.dart';

import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/providers/cart_provider.dart';
import 'package:rush_attire_ecomerce/providers/checkout_provider.dart';
import 'package:rush_attire_ecomerce/providers/home_provider.dart';
import 'package:rush_attire_ecomerce/providers/notification_provider.dart';
import 'package:rush_attire_ecomerce/providers/order_provider.dart';
import 'package:rush_attire_ecomerce/providers/profile_provider.dart';
import 'package:rush_attire_ecomerce/providers/root_provider.dart';
import 'package:rush_attire_ecomerce/providers/wishlist_provider.dart';

import 'package:rush_attire_ecomerce/views/user/splash_screen/splash_screen.dart';

import 'data/repositories/cart_repository.dart';
import 'data/repositories/checkout_repository.dart';
import 'data/repositories/user_profile_repository.dart';

import 'firebase_options.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

// Firestore Emulator Configuration
const bool useFirebaseEmulator = false;
const String emulatorHost = '192.168.1.17';

// Background Notification Handler
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  debugPrint('Background Message: ${message.messageId}');
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Connect Firestore Emulator
  if (useFirebaseEmulator) {
    FirebaseFirestore.instance.useFirestoreEmulator(emulatorHost, 8080);

    debugPrint('Firestore Emulator Connected');
  }

  // Register Background Handler
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // Initialize Push Notifications
  try {
    await PushNotificationService.initialize();
  } catch (e) {
    debugPrint('Push Notification Error: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => RootProvider()),

        ChangeNotifierProvider(
          create: (_) => MyAuthProvider(AuthRepository(FirebaseAuthServices())),
        ),

        ChangeNotifierProvider(
          create: (_) => CartProvider(CartRepository(CartService())),
        ),

        ChangeNotifierProvider(
          create: (_) => HomeProvider(HomeRepository(FirebaseService())),
        ),

        ChangeNotifierProvider(
          create: (_) => CheckoutProvider(CheckoutRepository(), OrderService()),
        ),

        ChangeNotifierProvider(create: (_) => OrderProvider(OrderService())),

        ChangeNotifierProvider(create: (_) => WishlistProvider()),

        ChangeNotifierProvider(create: (_) => NotificationProvider()),

        ChangeNotifierProvider(
          create: (_) => ProfileProvider(ProfileRepository()),
        ),
      ],
      child: MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
      ),
    );
  }
}
