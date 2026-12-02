
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';

import '../../../../providers/home_provider.dart';
import '../../../widgets/category_card.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 22),

              // HEADER
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },

                    child: Container(
                      height: 34,
                      width: 34,

                      decoration: BoxDecoration(
                        color: primary1Color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 17,
                        color: primaryColor,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  const Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: primary1Color,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // CATEGORIES GRID
              Expanded(
                child: Consumer<HomeProvider>(
                  builder: (context, provider, child) {

                    if (provider.isCategoryLoading) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    if (provider.categoryError != null) {
                      return Center(
                        child: Text(
                          provider.categoryError!,
                          textAlign: TextAlign.center,
                        ),
                      );
                    }

                    if (provider.categories.isEmpty) {
                      return const Center(
                        child: Text('No categories available'),
                      );
                    }

                    return GridView.builder(
                      padding: EdgeInsets.zero,

                      itemCount: provider.categories.length,

                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 18,
                        childAspectRatio: 1.12,
                      ),

                      itemBuilder: (context, index) {
                        final category = provider.categories[index];

                        return CategoryCard(
                          category: category,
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
