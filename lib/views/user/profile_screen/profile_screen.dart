import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/views/auth/change%20password%20screen/change_password_screens.dart';
import 'package:rush_attire_ecomerce/views/user/About%20us%20screen/about_us_screen.dart';
import 'package:rush_attire_ecomerce/views/user/FAQs%20Screen/faqs_screen.dart';
import 'package:rush_attire_ecomerce/views/user/cart_screen/cart_screen.dart';
import 'package:rush_attire_ecomerce/views/user/contact%20Us/contact_us.dart';
import 'package:rush_attire_ecomerce/views/user/notification%20screens/notification_screen.dart';
import 'package:rush_attire_ecomerce/views/user/setting%20screen/setting_screen.dart';
import 'package:rush_attire_ecomerce/views/user/whishlist_screen/wishlist_screen.dart';

import '../../../core/constants/app_colors.dart';
import '../../../providers/profile_provider.dart';
import '../order_screen/orders_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: topPadding + 70,
            padding: EdgeInsets.fromLTRB(24, topPadding + 15, 16, 12),
            decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            alignment: Alignment.bottomLeft,
            child: const Text(
              'Profile',
              style: TextStyle(
                color: whiteColor,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 26),

                  Consumer<ProfileProvider>(
                    builder: (context, provider, child) {
                      if (provider.isLoading && provider.profile == null) {
                        return const SizedBox(
                          height: 220,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      if (provider.error != null && provider.profile == null) {
                        return SizedBox(
                          height: 220,
                          child: Center(child: Text(provider.error!)),
                        );
                      }

                      final profile = provider.profile;

                      if (profile == null) {
                        return const SizedBox(
                          height: 220,
                          child: Center(child: Text('Profile not found')),
                        );
                      }

                      return Column(
                        children: [
                          Center(
                            child: Container(
                              height: 136,
                              width: 136,
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: primaryColor,
                                  width: 2,
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 45,
                                backgroundColor: const Color(0xFFEFEDEC),
                                backgroundImage:
                                    profile.photoBase64 != null &&
                                        profile.photoBase64!.isNotEmpty
                                    ? MemoryImage(
                                        base64Decode(profile.photoBase64!),
                                      )
                                    : null,
                                child:
                                    profile.photoBase64 == null ||
                                        profile.photoBase64!.isEmpty
                                    ? const Icon(
                                        Icons.person,
                                        size: 55,
                                        color: primaryColor,
                                      )
                                    : null,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Center(
                            child: Text(
                              profile.name,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const SizedBox(height: 3),

                          Center(
                            child: Text(
                              profile.email,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 18),

                  const Divider(color: primary1Color, thickness: 1),

                  const SizedBox(height: 12),

                  const Text(
                    'Account Details',
                    style: TextStyle(
                      color: primary1Color,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 5),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.person,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primary1Color,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EditProfileScreen(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.favorite,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'My Wishlist',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => WishlistScreen(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.shopping_bag,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'My Cart',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CartScreen(showBackButton: true),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.notifications,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'Notification',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NotificationScreen(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.lock,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'Change Password',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ChangePasswordScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Order Details',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.receipt_long,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'My Orders',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              const OrdersScreen(showBackButton: true),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Others',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.settings,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'Setting',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SettingScreen(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.info,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'About Us',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AboutUsScreen(),
                        ),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.help,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'FAQS',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => FAQsScreen()),
                      );
                    },
                  ),

                  ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    visualDensity: const VisualDensity(vertical: -3),
                    leading: const Icon(
                      Icons.phone_in_talk,
                      size: 17,
                      color: primaryColor,
                    ),
                    title: const Text(
                      'Contact Us',
                      style: TextStyle(
                        fontSize: 16,
                        color: primary1Color,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                      size: 20,
                      color: primaryColor,
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ContactUsScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
