import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../data/model/product_model.dart';
import '../../../../providers/cart_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../widgets/app_image.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {


  static const Color lightColor = Color(0xFFF0EEEC);
  static const Color textColor = Color(0xFF222222);

  // Selected Options
  String? selectedColor;
  String? selectedSize;

  // Quantity
  int quantity = 1;

  // Favorite
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    // Default Color
    if (product.colors.isNotEmpty) {
      selectedColor = product.colors.first;
    }

    // Default Size
    if (product.sizes.isNotEmpty) {
      selectedSize = product.sizes.first;
    }
  }

  // Increase Quantity
  void increaseQuantity() {
    final stock = widget.product.stock;

    if (stock > 0 && quantity >= stock) {
      return;
    }

    setState(() {
      quantity++;
    });
  }

  // Decrease Quantity
  void decreaseQuantity() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  // Add To Cart
  void addToCart() {
    final product = widget.product;

    // Validate Color
    if (product.colors.isNotEmpty && selectedColor == null) {
      showMessage('Please select a color');
      return;
    }

    // Validate Size
    if (product.sizes.isNotEmpty && selectedSize == null) {
      showMessage('Please select a size');
      return;
    }

    // Validate Stock when stock is specified
    if (product.stock > 0 && quantity > product.stock) {
      showMessage('Only ${product.stock} items available');
      return;
    }

    context.read<CartProvider>().addToCart(
      product: product,
      size: selectedSize ?? '',
      color: selectedColor ?? '',
      quantity: quantity,
    );

    showMessage('Product added to cart successfully');
  }

  // Show SnackBar
  void showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    final topPadding = MediaQuery.paddingOf(context).top;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        top: false,
        child: Column(
          children: [


            SizedBox(
              height: screenWidth * 0.98,
              width: double.infinity,

              child: Stack(
                fit: StackFit.expand,
                children: [

                  // Product Image

                  AppImage(
                    imageUrl: product.imageUrl,
                  ),

                  // Back Button

                  Positioned(
                    top: topPadding + 12,
                    left: 16,

                    child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },

                      child: Container(
                        height: 44,
                        width: 44,

                        decoration: BoxDecoration(
                          color: Colors.white.withValues(
                            alpha: 0.25,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),

                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 17.5,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),


                  Positioned(
                    bottom: 14,
                    left: 0,
                    right: 0,

                    child: Center(
                      child: Container(
                        width: 22,
                        height: 4,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  16, 16, 16, 15,
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // PRODUCT NAME AND PRICE

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Expanded(
                          child: Text(
                            product.name,

                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,

                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          '\$${product.price.toStringAsFixed(2)}',

                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    // OLD PRICE

                    // if (product.isOnSale &&
                    //     product.oldPrice > product.price) ...[
                    //
                    //   const SizedBox(height: 5),
                    //
                    //   Text(
                    //     '\$${product.oldPrice.toStringAsFixed(2)}',
                    //
                    //     style: const TextStyle(
                    //       fontSize: 11,
                    //       color: Colors.grey,
                    //       decoration: TextDecoration.lineThrough,
                    //     ),
                    //   ),
                    // ],

                    const SizedBox(height: 9),

                    // DESCRIPTION

                    Text(
                      product.description.isEmpty
                          ? 'No description available.'
                          : product.description,

                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,

                      style: const TextStyle(
                        fontSize: 10,
                        height: 1.5,
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 20),



                    const Text(
                      'Color',

                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 11),

                    if (product.colors.isNotEmpty)

                      Wrap(
                        spacing: 10,
                        runSpacing: 10,

                        children: product.colors.map((color) {

                          final isSelected =
                              selectedColor == color;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedColor = color;
                              });
                            },

                            child: AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 180,
                              ),

                              padding: const EdgeInsets.symmetric(
                                horizontal: 18,
                                vertical: 8,
                              ),

                              decoration: BoxDecoration(
                                color: isSelected
                                    ? primaryColor
                                    : lightColor,

                                borderRadius:
                                BorderRadius.circular(9),

                                border: Border.all(
                                  color: isSelected
                                      ? primaryColor
                                      : Colors.transparent,
                                ),
                              ),

                              child: Text(
                                color,

                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,

                                  color: isSelected
                                      ? Colors.white
                                      : textColor,
                                ),
                              ),
                            ),
                          );

                        }).toList(),
                      )

                    else

                      const Text(
                        'No colors available',

                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),

                    const SizedBox(height: 20),


                    const Text(
                      'Shoes Size',

                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 11),

                    if (product.sizes.isNotEmpty)

                      Wrap(
                        spacing: 9,
                        runSpacing: 9,

                        children: product.sizes.map((size) {

                          final isSelected =
                              selectedSize == size;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedSize = size;
                              });
                            },

                            child: AnimatedContainer(
                              duration: const Duration(
                                milliseconds: 180,
                              ),

                              width: 39,
                              height: 36,

                              alignment: Alignment.center,

                              decoration: BoxDecoration(
                                color: isSelected
                                    ? primaryColor
                                    : lightColor,

                                borderRadius:
                                BorderRadius.circular(8),
                              ),

                              child: Text(
                                size,

                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,

                                  color: isSelected
                                      ? Colors.white
                                      : textColor,
                                ),
                              ),
                            ),
                          );

                        }).toList(),
                      )

                    else

                      const Text(
                        'No sizes available',

                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey,
                        ),
                      ),

                    const SizedBox(height: 20),


                    const Text(
                      'Quantity',

                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),

                    const SizedBox(height: 11),

                    Container(
                      height: 34,

                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),

                      decoration: BoxDecoration(
                        color: lightColor,
                        borderRadius: BorderRadius.circular(9),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [

                          // Minus

                          _quantityButton(
                            icon: Icons.remove,
                            onTap: decreaseQuantity,
                          ),

                          Container(
                            height: 18,
                            width: 1,
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),

                          // Quantity

                          SizedBox(
                            width: 22,

                            child: Text(
                              '$quantity',

                              textAlign: TextAlign.center,

                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          Container(
                            height: 18,
                            width: 1,
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),

                          // Plus

                          _quantityButton(
                            icon: Icons.add,
                            onTap: increaseQuantity,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),


            Container(
              padding: const EdgeInsets.fromLTRB(
                16, 9, 16, 15,
              ),

              color: Colors.white,

              child: Row(
                children: [

                  // FAVORITE BUTTON

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },

                    child: AnimatedContainer(
                      duration: const Duration(
                        milliseconds: 180,
                      ),

                      height: 56,
                      width: 56,

                      decoration: BoxDecoration(
                        color: lightColor,
                        borderRadius: BorderRadius.circular(11),
                      ),

                      child: Icon(
                        isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,

                        color: isFavorite
                            ? Colors.red
                            : primaryColor,

                        size: 30,
                      ),
                      // child: Image.asset(
                      //   '$iconAssets/heart.png',
                      //   scale: 4,
                      //   color: isFavorite ? Colors.red : primaryColor,
                      // ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  // ADD TO CART

                  Expanded(
                    child: SizedBox(
                      height: 56,

                      child: ElevatedButton(
                        onPressed: addToCart,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(25),
                          ),
                        ),

                        child: const Text(
                          'Add to Cart',

                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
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


  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: SizedBox(
        height: 30,
        width: 19,

        child: Icon(
          icon,
          size: 15,
          color: primaryColor,
        ),
      ),
    );
  }
}
