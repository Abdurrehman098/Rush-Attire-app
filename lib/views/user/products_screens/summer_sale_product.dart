
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/providers/home_provider.dart';
import 'package:rush_attire_ecomerce/widgets/product_card.dart';

class SaleProductsScreen extends StatelessWidget {
  const SaleProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
              child: Row(
                children: [
                  // BACK BUTTON
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 44,
                      width: 44,
                      decoration: BoxDecoration(
                        color: primary1Color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: primaryColor,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // SCREEN TITLE
                  const Text(
                    'Summer Sale',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: primary1Color,
                    ),
                  ),
                ],
              ),
            ),

            // SALE PRODUCTS GRID
            Expanded(
              child: Consumer<HomeProvider>(
                builder: (context, provider, child) {
                  // LOADING
                  if (provider.isProductLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  // ERROR
                  if (provider.productError != null) {
                    return Center(
                      child: Text(
                        provider.productError!,
                        textAlign: TextAlign.center,
                      ),
                    );
                  }

                  // SALE PRODUCTS
                  final products = provider.saleProducts;

                  // EMPTY STATE
                  if (products.isEmpty) {
                    return const Center(
                      child: Text(
                        'No sale products available',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    );
                  }

                  // PRODUCTS GRID
                  return GridView.builder(
                    padding: const EdgeInsets.fromLTRB(
                      16,
                      0,
                      16,
                      20,
                    ),
                    itemCount: products.length,
                    gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.68,
                    ),
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: products[index],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
