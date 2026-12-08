import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/strings.dart';
import 'package:rush_attire_ecomerce/views/user/category_screen/categories_screen.dart';
import 'package:rush_attire_ecomerce/views/user/home_screen/search_screen.dart';
import 'package:rush_attire_ecomerce/views/user/products_screens/summer_sale_product.dart';

import '../../../../providers/home_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/banner_cart.dart';
import '../../../widgets/category_card.dart';
import '../../../widgets/fliter_bottom_sheet.dart';
import '../../../widgets/product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController searchController = TextEditingController();

  int currentBannerIndex = 0;
  String searchText = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          backgroundColor: Colors.white,

          body: RefreshIndicator(
            onRefresh: () async {
              await Future<void>.delayed(const Duration(milliseconds: 500));
            },

            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),

              slivers: [
                SliverToBoxAdapter(
                  child: Container(
                    height: 182,

                    padding: const EdgeInsets.only(
                      top: 66,
                      left: 24,
                      right: 24,
                      bottom: 24,
                    ),

                    decoration: const BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(24),
                      ),
                    ),

                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Image.asset(
                              "$staticAssets/logo.png",
                              width: 111.52,
                              height: 28,
                              color: whiteColor,
                              fit: BoxFit.contain,
                            ),

                            Container(
                              width: 34,
                              height: 34,

                              decoration: BoxDecoration(
                                color: whiteColor.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(11),
                              ),

                              child: Center(
                                child: Image.asset(
                                  "$iconAssets/bel.png",
                                  width: 14,
                                  height: 16.47,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Search and Filter
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 44,

                                decoration: BoxDecoration(
                                  color: whiteColor,
                                  borderRadius: BorderRadius.circular(14),
                                ),

                                child: TextField(
                                  showCursor: false,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SearchScreen(),
                                      ),
                                    );
                                  },
                                  controller: searchController,

                                  textAlignVertical: TextAlignVertical.center,

                                  onChanged: (value) {
                                    setState(() {
                                      searchText = value.trim().toLowerCase();
                                    });
                                  },

                                  decoration: InputDecoration(
                                    hintText: "Search",

                                    hintStyle: const TextStyle(
                                      color: primaryColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),

                                    prefixIcon: Padding(
                                      padding: const EdgeInsets.only(
                                        left: 16,
                                        right: 8,
                                      ),

                                      child: Image.asset(
                                        "$iconAssets/search.png",
                                        width: 16,
                                        height: 16,
                                      ),
                                    ),

                                    prefixIconConstraints: const BoxConstraints(
                                      minWidth: 44,
                                      minHeight: 44,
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

                                    border: InputBorder.none,

                                    contentPadding: EdgeInsets.zero,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(width: 16),

                            // Filter Button
                            Container(
                              height: 44,
                              width: 44,

                              decoration: BoxDecoration(
                                color: whiteColor,
                                borderRadius: BorderRadius.circular(13),
                              ),

                              child: IconButton(
                                padding: EdgeInsets.zero,
                                onPressed: () {
                                  FilterBottomSheet.show(context);
                                },

                                icon: Image.asset(
                                  "$iconAssets/filter.png",
                                  width: 23.04,
                                  height: 15.36,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // BANNERS
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),

                    child: _buildBanners(provider),
                  ),
                ),

                // CATEGORIES HEADING
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 10),

                    child: _sectionHeading('Categories', 'See All', () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CategoryScreen(),
                        ),
                      );
                    }),
                  ),
                ),

                // CATEGORIES
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 88,
                    child: _buildCategories(provider),
                  ),
                ),

                // SUMMER SALE HEADING
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),

                    child: _sectionHeading('Summer Sale', 'See All', () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SaleProductsScreen(),
                        ),
                      );
                    }),
                  ),
                ),

                // SALE PRODUCTS
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 210,
                    child: _buildSaleProducts(provider),
                  ),
                ),

                // Bottom Spacing
                const SliverToBoxAdapter(child: SizedBox(height: 25)),
              ],
            ),
          ),
        );
      },
    );
  }

  // BANNER SECTION

  Widget _buildBanners(HomeProvider provider) {
    if (provider.isBannerLoading) {
      return const SizedBox(
        height: 145,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (provider.bannerError != null) {
      return SizedBox(height: 145, child: _errorWidget(provider.bannerError!));
    }

    if (provider.banners.isEmpty) {
      return const SizedBox(
        height: 145,
        child: Center(child: Text('No banners available')),
      );
    }

    // Keep current index valid if Firebase data changes.
    if (currentBannerIndex >= provider.banners.length) {
      currentBannerIndex = 0;
    }

    return Column(
      children: [
        SizedBox(
          height: 145,

          child: PageView.builder(
            itemCount: provider.banners.length,

            onPageChanged: (index) {
              setState(() {
                currentBannerIndex = index;
              });
            },

            itemBuilder: (context, index) {
              return BannerCard(
                banner: provider.banners[index],

                onTap: () {
                  // Banner navigation
                },
              );
            },
          ),
        ),

        const SizedBox(height: 8),

        // Banner Indicators
        Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: List.generate(provider.banners.length, (index) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),

              margin: const EdgeInsets.symmetric(horizontal: 3),

              height: 5,

              width: currentBannerIndex == index ? 16 : 5,

              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
            );
          }),
        ),
      ],
    );
  }

  // CATEGORY SECTION

  Widget _buildCategories(HomeProvider provider) {
    if (provider.isCategoryLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.categoryError != null) {
      return _errorWidget(provider.categoryError!);
    }

    if (provider.categories.isEmpty) {
      return const Center(child: Text('No categories available'));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      scrollDirection: Axis.horizontal,

      itemCount: provider.categories.length,

      separatorBuilder: (_, _) {
        return const SizedBox(width: 9);
      },

      itemBuilder: (context, index) {
        final category = provider.categories[index];

        return SizedBox(
          width: 112,

          child: CategoryCard(
            category: category,

            onTap: () {
              // Navigate to products
              // with selected category.
            },
          ),
        );
      },
    );
  }

  // SALE PRODUCTS SECTION

  Widget _buildSaleProducts(HomeProvider provider) {
    if (provider.isProductLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.productError != null) {
      return _errorWidget(provider.productError!);
    }

    // Get sale products from Provider
    final products = provider.saleProducts.where((product) {
      final name = product.name.toLowerCase();
      final category = product.category.toLowerCase();
      final subCategory = product.subCategory.toLowerCase();
      final description = product.description.toLowerCase();

      return name.contains(searchText) ||
          category.contains(searchText) ||
          subCategory.contains(searchText) ||
          description.contains(searchText);
    }).toList();

    if (products.isEmpty) {
      return const Center(child: Text('No sale products found'));
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),

      scrollDirection: Axis.horizontal,

      itemCount: products.length,

      separatorBuilder: (_, _) {
        return const SizedBox(width: 10);
      },

      itemBuilder: (context, index) {
        final product = products[index];

        return SizedBox(width: 125, child: ProductCard(product: product));
      },
    );
  }

  // SECTION HEADING

  Widget _sectionHeading(String title, String action, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(
          title,

          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        GestureDetector(
          onTap: onTap,

          child: Text(
            action,

            style: const TextStyle(fontSize: 10, color: primaryColor),
          ),
        ),
      ],
    );
  }

  // ERROR WIDGET

  Widget _errorWidget(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Text(
          message,

          maxLines: 2,
          overflow: TextOverflow.ellipsis,

          textAlign: TextAlign.center,

          style: const TextStyle(color: Colors.red, fontSize: 12),
        ),
      ),
    );
  }
}
