
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../providers/cart_provider.dart';
import '../../../../providers/checkout_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/model/cart_model.dart';
import '../../../widgets/app_image.dart';
import '../checkout_screens/contact_delivery_screen.dart';
import '../checkout_screens/shipping_payment_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  // Open checkout
  Future<void> _checkout(
      BuildContext context,
      CartProvider cart,
      ) async {
    if (cart.items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your cart is empty.'),
        ),
      );
      return;
    }

    final checkoutProvider = context.read<CheckoutProvider>();

    // Load saved delivery address
    final hasSavedAddress =
    await checkoutProvider.loadSavedDeliveryInfo();

    if (!context.mounted) return;

    if (hasSavedAddress) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ShippingPaymentScreen(),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ContactDeliveryScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CartProvider>(
      builder: (context, cart, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                // Header
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.paddingOf(context).top + 18,
                    20,
                    20,
                  ),
                  decoration: const BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(20),
                      bottomRight: Radius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'Cart',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // Empty Cart
                if (cart.items.isEmpty)
                  Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_bag_outlined,
                            size: 65,
                            color: primaryColor.withValues(alpha: 0.5),
                          ),
                          const SizedBox(height: 14),
                          const Text(
                            'Your cart is empty',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Add products to your cart',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )

                // Cart Products
                else ...[
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        18,
                        18,
                        18,
                        15,
                      ),
                      itemCount: cart.items.length,
                      separatorBuilder: (context, index) =>
                      const SizedBox(height: 18),
                      itemBuilder: (context, index) {
                        final item = cart.items[index];

                        return _cartItem(
                          context,
                          cart,
                          item,
                        );
                      },
                    ),
                  ),

                  // Cart Summary
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(
                      18,
                      14,
                      18,
                      16,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Divider(
                          color: primaryColor.withValues(alpha: 0.7),
                          thickness: 1,
                          height: 15,
                        ),

                        const SizedBox(height: 8),

                        // Subtotal
                        _summaryRow(
                          'Sub total : ',
                          cart.subtotal,
                        ),

                        const SizedBox(height: 9),

                        // Delivery Fee
                        _summaryRow(
                          'Delivery Fee : ',
                          cart.shippingFee,
                        ),

                        const SizedBox(height: 9),

                        // Total
                        _summaryRow(
                          'Total : ',
                          cart.grandTotal,
                          isTotal: true,
                        ),

                        const SizedBox(height: 19),

                        // Checkout Button
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () => _checkout(
                              context,
                              cart,
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryColor,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Checkout',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '\$${cart.grandTotal.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  // Cart Item
  Widget _cartItem(
      BuildContext context,
      CartProvider cart,
      CartItem item,
      ) {
    return SizedBox(
      height: 110,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              width: 130,
              height: 110,
              child: AppImage(
                imageUrl: item.product.imageUrl,
              ),
            ),
          ),

          const SizedBox(width: 10),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  item.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.3,
                    fontWeight: FontWeight.w500,
                    color: textColor,
                  ),
                ),

                const SizedBox(height: 7),

                // Color and Size
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        item.selectedColor.isEmpty
                            ? '-'
                            : item.selectedColor,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 9),
                      child: Text(
                        '-',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text(
                      item.selectedSize.isEmpty
                          ? '-'
                          : item.selectedSize,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 7),

                // Product Price
                Text(
                  '\$${item.product.price.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const Spacer(),

                // Quantity and Remove
                Row(
                  children: [
                    Container(
                      height: 29,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                      ),
                      decoration: BoxDecoration(
                        color: lightColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Decrease Quantity
                          _quantityButton(
                            icon: Icons.remove,
                            onTap: () {
                              cart.decreaseQuantity(item.key);
                            },
                          ),

                          Container(
                            width: 1,
                            height: 15,
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 5,
                            ),
                          ),

                          // Quantity
                          SizedBox(
                            width: 18,
                            child: Text(
                              '${item.quantity}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.grey,
                              ),
                            ),
                          ),

                          Container(
                            width: 1,
                            height: 15,
                            color: Colors.white,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 5,
                            ),
                          ),

                          // Increase Quantity
                          _quantityButton(
                            icon: Icons.add,
                            onTap: () {
                              cart.increaseQuantity(item.key);
                            },
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Remove Item
                    GestureDetector(
                      onTap: () {
                        cart.removeItem(item.key);
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 5),
                        child: Text(
                          'Remove',
                          style: TextStyle(
                            fontSize: 9,
                            color: primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Quantity Button
  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 17,
        height: 25,
        child: Icon(
          icon,
          size: 13,
          color: primaryColor,
        ),
      ),
    );
  }

  // Summary Row
  Widget _summaryRow(
      String title,
      double amount, {
        bool isTotal = false,
      }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal
                ? FontWeight.w600
                : FontWeight.w500,
            color: textColor,
          ),
        ),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal
                ? FontWeight.w600
                : FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
