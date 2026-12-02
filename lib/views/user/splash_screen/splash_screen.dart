
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/views/auth/login_screen.dart';

import '../root_screen/root_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeIn,
      ),
    );

    _controller.forward();

    // AUTHENTICATION CHECK AFTER 3 SECONDS
    _navigationTimer = Timer(
      const Duration(seconds: 3),
          () {
        if (!mounted) return;

        if (FirebaseAuth.instance.currentUser == null) {
          // User is not logged in
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const LoginScreen(),
            ),
          );
        } else {
          // User is already logged in
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => RootScreen(),
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              primaryColor,
              primary1Color,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // DECORATIVE CIRCLES
              Positioned(
                top: -100,
                right: -90,
                child: _decorativeCircle(250),
              ),

              Positioned(
                bottom: -120,
                left: -100,
                child: _decorativeCircle(280),
              ),

              // MAIN CONTENT
              Center(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return FadeTransition(
                      opacity: _fadeAnimation,
                      child: ScaleTransition(
                        scale: _scaleAnimation,
                        child: child,
                      ),
                    );
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // APP LOGO
                      Container(
                        height: 115,
                        width: 115,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 25,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Icon(
                            Icons.shopping_bag_outlined,
                            size: 58,
                            color: primaryColor,
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // APP NAME
                      const Text(
                        'RUSH ATTIRE',
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 4,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 10),

                      // TAGLINE
                      Text(
                        'STYLE THAT DEFINES YOU',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 3,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // BOTTOM LOADING INDICATOR
              Positioned(
                bottom: 35,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    SizedBox(
                      height: 3,
                      width: 65,
                      child: LinearProgressIndicator(
                        backgroundColor:
                        Colors.white.withValues(alpha: 0.2),
                        valueColor:
                        const AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'YOUR STYLE, YOUR STORY',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 2,
                        color: Colors.white.withValues(alpha: 0.65),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _decorativeCircle(double size) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: 0.05),
      ),
    );
  }
}
