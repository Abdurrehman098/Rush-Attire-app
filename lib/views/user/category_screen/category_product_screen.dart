
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';

import '../../../../providers/home_provider.dart';
import '../../../widgets/product_card.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String categoryName;

  const CategoryProductsScreen({
    super.key,
    required this.categoryName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 16),
              Row(
                children: [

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
                        size: 15,
                        color: Color(0xff8B8179),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Text(
                    categoryName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: primary1Color,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // PRODUCTS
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
                          style: const TextStyle(
                            color: Colors.red,
                          ),
                        ),
                      );
                    }

                    // product ko filter karta hai by category
                    final products =
                    provider.getProductsByCategory(categoryName);

                    // EMPTY PRODUCTS
                    if (products.isEmpty) {
                      return const Center(
                        child: Text(
                          'No products available',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }

                    return GridView.builder(
                      padding: const EdgeInsets.only(bottom: 16),

                      itemCount: products.length,

                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.68,
                      ),

                      itemBuilder: (context, index) {
                        final product = products[index];

                        return ProductCard(
                          product: product,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
