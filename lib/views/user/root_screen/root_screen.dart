import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/providers/root_provider.dart';

import '../../../core/constants/app_colors.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<RootProvider>().resetIndex();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<RootProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          body: screens[provider.selectedIndex],
          bottomNavigationBar: Container(
            padding: const EdgeInsets.only(top: 5),
            width: double.infinity,
            height: 70,
            decoration: BoxDecoration(
              color: whiteColor,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    provider.onClick(0);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "$iconAssets/home.png",
                        color: provider.selectedIndex == 0
                            ? primaryColor
                            : primaryColor.withValues(alpha: 0.5),
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "Home",
                        style: TextStyle(
                          color: provider.selectedIndex == 0
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    provider.onClick(1);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "$iconAssets/products.png",
                        color: provider.selectedIndex == 1
                            ? primaryColor
                            : primaryColor.withValues(alpha: 0.5),
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "Products",
                        style: TextStyle(
                          color: provider.selectedIndex == 1
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    provider.onClick(2);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "$iconAssets/cart.png",
                        color: provider.selectedIndex == 2
                            ? primaryColor
                            : primaryColor.withValues(alpha: 0.5),
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "Cart",
                        style: TextStyle(
                          color: provider.selectedIndex == 2
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    provider.onClick(3);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "$iconAssets/orders.png",
                        color: provider.selectedIndex == 3
                            ? primaryColor
                            : primaryColor.withValues(alpha: 0.5),
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "Orders",
                        style: TextStyle(
                          color: provider.selectedIndex == 3
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                InkWell(
                  onTap: () {
                    provider.onClick(4);
                  },
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "$iconAssets/profile.png",
                        color: provider.selectedIndex == 4
                            ? primaryColor
                            : primaryColor.withValues(alpha: 0.5),
                        width: 20,
                        height: 20,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        "Profile",
                        style: TextStyle(
                          color: provider.selectedIndex == 4
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}