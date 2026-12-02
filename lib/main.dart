import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/data/repositories/auth_repository.dart';
import 'package:rush_attire_ecomerce/data/repositories/home_repository.dart';
import 'package:rush_attire_ecomerce/data/services/firebase_auth_service.dart';
import 'package:rush_attire_ecomerce/providers/auth_provider.dart';
import 'package:rush_attire_ecomerce/providers/cart_provider.dart';
import 'package:rush_attire_ecomerce/providers/checkout_provider.dart';
import 'package:rush_attire_ecomerce/providers/home_provider.dart';
import 'package:rush_attire_ecomerce/providers/root_provider.dart';
import 'package:rush_attire_ecomerce/data/services/firebase_services.dart';
import 'package:rush_attire_ecomerce/views/user/splash_screen/splash_screen.dart';

import 'data/repositories/cart_repository.dart';
import 'data/repositories/checkout_repository.dart';
import 'data/services/cart_services.dart';
import 'firebase_options.dart';

import 'package:firebase_core/firebase_core.dart' hide FirebaseService;

final scaffoldMessengerKey = GlobalKey<ScaffoldMessengerState>();
final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => RootProvider()),
        ChangeNotifierProvider(
          create: (context) =>
              MyAuthProvider(AuthRepository(FirebaseAuthServices())),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(CartRepository(CartService())),
        ),
        ChangeNotifierProvider(
          create: (context) => HomeProvider(HomeRepository(FirebaseService())),
        ),
        ChangeNotifierProvider(
          create: (_) => CheckoutProvider(
            CheckoutRepository(),
          ),
        ),

      ],
      child: MaterialApp(
        scaffoldMessengerKey: scaffoldMessengerKey,
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
