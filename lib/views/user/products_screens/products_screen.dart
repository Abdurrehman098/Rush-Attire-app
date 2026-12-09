
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';

import '../../../../providers/home_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  final bool showBackButton;

  const ProductsScreen({
    super.key,
    this.showBackButton = false,
  });

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String selectedCategory = 'All';
  String searchText = '';
  bool showSearch = false;

  final TextEditingController searchController =
  TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        final filterProducts = provider.filteredProducts;

        final categoryProducts = selectedCategory == 'All'
            ? filterProducts
            : filterProducts.where((product) {
          return _normalize(product.category) ==
              _normalize(selectedCategory);
        }).toList();

        final filteredProducts = categoryProducts.where((product) {
          final query = searchText.trim().toLowerCase();

          return product.name.toLowerCase().contains(query) ||
              product.category.toLowerCase().contains(query) ||
              product.subCategory.toLowerCase().contains(query);
        }).toList();

        return Scaffold(
          backgroundColor: Colors.white,
          body: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.fromLTRB(
                  16,
                  MediaQuery.paddingOf(context).top + 18,
                  16,
                  14,
                ),
                decoration: const BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(20),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            if (widget.showBackButton) ...[
                              Container(
                                height: 44,
                                width: 44,
                                decoration: BoxDecoration(
                                  color: fieldColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: IconButton(
                                  padding: EdgeInsets.zero,
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  icon: const Icon(
                                    Icons.arrow_back_ios_new,
                                    color: primary1Color,
                                    size: 20,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                            ],
                            const Text(
                              'Products',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          height: 35,
                          width: 35,
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              setState(() {
                                showSearch = !showSearch;

                                if (!showSearch) {
                                  searchText = '';
                                  searchController.clear();
                                }
                              });
                            },
                            icon: showSearch
                                ? const Icon(
                              Icons.close,
                              color: Colors.white,
                              size: 20,
                            )
                                : Image.asset(
                              '$iconAssets/search.png',
                              width: 14,
                              height: 14.34,
                              color: whiteColor,
                            ),
                          ),
                        ),
                      ],
                    ),

                    if (showSearch) ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: searchController,
                        onChanged: (value) {
                          setState(() {
                            searchText = value;
                          });
                        },
                        style: const TextStyle(fontSize: 13),
                        decoration: InputDecoration(
                          hintText: 'Search products...',
                          hintStyle: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Image.asset(
                            "$iconAssets/search.png",
                            scale: 4,
                            color: primaryColor,
                          ),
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
                              color: primaryColor,
                            ),
                          )
                              : null,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              SizedBox(
                height: 54,
                child: provider.isCategoryLoading
                    ? const Center(
                  child: CircularProgressIndicator(),
                )
                    : ListView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  scrollDirection: Axis.horizontal,
                  children: [
                    _categoryChip('All'),
                    ...provider.categories.map((category) {
                      return _categoryChip(category.name);
                    }),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filteredProducts.length} Products',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    if (provider.selectedColors.isNotEmpty ||
                        provider.selectedSizes.isNotEmpty ||
                        provider.selectedPriceRange.start > 0 ||
                        provider.selectedPriceRange.end < 200 ||
                        provider.selectedFilterCategory != 'All')
                      GestureDetector(
                        onTap: () {
                          provider.resetFilters();
                        },
                        child: const Text(
                          'Clear Filters',
                          style: TextStyle(
                            fontSize: 11,
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              Expanded(
                child: _buildProductGrid(
                  provider,
                  filteredProducts,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _categoryChip(String category) {
    final isSelected =
        _normalize(selectedCategory) == _normalize(category);

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 17,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: isSelected ? primaryColor : lightColor,
          borderRadius: BorderRadius.circular(25),
        ),
        child: Center(
          child: Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontSize: 11,
              fontWeight:
              isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductGrid(
      HomeProvider provider,
      List products,
      ) {
    if (provider.isProductLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (provider.productError != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            provider.productError!,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ),
      );
    }

    if (products.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 55,
              color: Colors.grey,
            ),
            SizedBox(height: 12),
            Text(
              'No products found',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Try changing your filters',
              style: TextStyle(
                fontSize: 11,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
      itemCount: products.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.72,
      ),
      itemBuilder: (context, index) {
        return ProductCard(
          product: products[index],
        );
      },
    );
  }
}
