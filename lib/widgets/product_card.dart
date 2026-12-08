
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rush_attire_ecomerce/core/constants/app_colors.dart';
import 'package:rush_attire_ecomerce/providers/wishlist_provider.dart';

import '../../data/model/product_model.dart';
import '../views/user/products_screens/product_detail_screen.dart';
import 'app_image.dart';

class ProductCard extends StatefulWidget {
  final ProductModel product;

  const ProductCard({
    super.key,
    required this.product,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductDetailsScreen(
              product: product,
            ),
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: blackColor.withValues(alpha: 0.09),
              blurRadius: 7,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        clipBehavior: Clip.antiAlias,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // PRODUCT IMAGE SECTION

            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [

                  // PRODUCT IMAGE

                  AppImage(
                    imageUrl: product.imageUrl,
                  ),

                  // SALE BADGE

                  if (product.isOnSale)
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'ON SALE',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                  Positioned(
                    top: 14,
                    right: 14,
                    child: Consumer<WishlistProvider>(
                      builder: (context, provider, child) {

                        final isFavorite =
                        provider.isFavorite(product);

                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,

                          onTap: () async {

                            if (!provider.isLoggedIn) {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please login to use Wishlist',
                                    ),
                                  ),
                                );
                              return;
                            }

                            await provider.toggleWishlist(product);

                            if (!context.mounted) return;

                            if (provider.error != null) {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text(provider.error!),
                                  ),
                                );
                            }
                          },

                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),

                            transitionBuilder: (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },

                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,

                              key: ValueKey(isFavorite),
                              color: isFavorite
                                  ? whiteColor
                                  : Colors.white,
                              size: 22,

                              shadows: const [
                                Shadow(
                                  color: Colors.black45,
                                  blurRadius: 4,
                                  offset: Offset(0, 1),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // PRODUCT DETAILS SECTION

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 8,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // PRODUCT NAME

                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      product.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  // PRODUCT PRICE

                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text(
                          '\$${product.price.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        if (product.isOnSale &&
                            product.oldPrice > product.price) ...[
                          const SizedBox(width: 7),

                          Text(
                            '\$${product.oldPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
