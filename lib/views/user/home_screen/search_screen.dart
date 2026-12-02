import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';

import '../../../../providers/home_provider.dart';
import '../../../widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  final String initialQuery;

  const SearchScreen({
    super.key,
    this.initialQuery = '',
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchController;

  String searchText = '';

  @override
  void initState() {
    super.initState();

    searchController = TextEditingController(
      text: widget.initialQuery,
    );

    searchText = widget.initialQuery.trim().toLowerCase();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // Search Products
  List<dynamic> searchProducts(HomeProvider provider) {
    if (searchText.isEmpty) {
      return [];
    }

    return provider.products.where((product) {
      final name = product.name.toLowerCase();
      final category = product.category.toLowerCase();
      final subCategory = product.subCategory.toLowerCase();
      final description = product.description.toLowerCase();

      return name.contains(searchText) ||
          category.contains(searchText) ||
          subCategory.contains(searchText) ||
          description.contains(searchText);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        final filteredProducts = searchProducts(provider);

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [

              // SEARCH HEADER

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  16, 70, 16, 20,
                ),
                child: Row(
                  children: [

                    // back button

                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xff87786B).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 17,
                          color: primaryColor,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // SEARCH FIELD

                    Expanded(
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xff87786B).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: TextField(
                          controller: searchController,
                          onChanged: (value) {
                            setState(() {
                              searchText =
                                  value.trim().toLowerCase();
                            });
                          },
                          decoration: InputDecoration(
                            hintText: 'Search products...',
                            hintStyle: const TextStyle(
                              color: primaryColor,
                              fontSize: 12,
                            ),
                            prefixIcon: Image.asset("$iconAssets/search.png", color: primaryColor,scale: 3,),
                            suffixIcon: searchText.isNotEmpty
                                ? IconButton(
                              onPressed: () {
                                searchController.clear();
                                setState(() {
                                  searchText = '';
                                });
                              },
                              icon: const Icon(
                                Icons.close,
                                size: 18,
                              ),
                            )
                                : null,
                            border: InputBorder.none,
                            contentPadding:
                            const EdgeInsets.symmetric(
                              vertical: 11,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // SEARCH RESULTS

              Expanded(
                child: provider.isProductLoading
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : provider.productError != null
                    ? Center(
                  child: Text(provider.productError!),
                )
                    : searchText.isEmpty
                    ? const Center(
                  child: Text(
                    'Search for your favorite products',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                )
                    : Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    // RESULTS COUNT

                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 4,
                      ),
                      child: Text(
                        '${filteredProducts.length} Results',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // PRODUCTS GRID

                    Expanded(
                      child: filteredProducts.isEmpty
                          ? const Center(
                        child: Text(
                          'No products found',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      )
                          : GridView.builder(
                        padding:
                        const EdgeInsets.fromLTRB(
                          16, 0, 16, 20,
                        ),
                        itemCount:
                        filteredProducts.length,
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 16,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder:
                            (context, index) {
                          return ProductCard(
                            product:
                            filteredProducts[index],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
