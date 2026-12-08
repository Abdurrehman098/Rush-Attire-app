import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart' hide FirebaseService;
import 'package:rush_attire_ecomerce/data/repositories/auth_repository.dart';
import 'package:rush_attire_ecomerce/data/repositories/home_repository.dart';
import 'package:rush_attire_ecomerce/data/services/firebase_auth_service.dart';
import 'package:rush_attire_ecomerce/data/services/firebase_services.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/providers/cart_provider.dart';
import 'package:rush_attire_ecomerce/providers/checkout_provider.dart';
import 'package:rush_attire_ecomerce/providers/home_provider.dart';
import 'package:rush_attire_ecomerce/providers/notification_provider.dart';
import 'package:rush_attire_ecomerce/providers/order_provider.dart';
import 'package:rush_attire_ecomerce/providers/root_provider.dart';
import 'package:rush_attire_ecomerce/providers/wishlist_provider.dart';
import 'package:rush_attire_ecomerce/views/user/splash_screen/splash_screen.dart';

import 'data/repositories/cart_repository.dart';
import 'data/repositories/checkout_repository.dart';
import 'data/services/cart_services.dart';
import 'data/services/order_service.dart';

import 'firebase_options.dart';

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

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
