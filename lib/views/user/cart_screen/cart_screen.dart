import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/cart_provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../data/model/cart_model.dart';
import '../../../widgets/app_image.dart';
import '../checkout_screens/contact_delivery_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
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
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  // PRODUCT LIST

                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(18, 18, 18, 15),

                      itemCount: cart.items.length,

                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 18),

                      itemBuilder: (context, index) {
                        final item = cart.items[index];

                        return _cartItem(context, cart, item);
                      },
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      // boxShadow: [
                      //   BoxShadow(
                      //     color: Colors.black.withValues(alpha: 0.08),
                      //     blurRadius: 8,
                      //     offset: const Offset(0, -3),
                      //   ),
                      // ],
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // DIVIDER

                        Divider(
                          color: primaryColor.withValues(alpha: 0.7),
                          thickness: 1,
                          height: 15,
                        ),

                        const SizedBox(height: 8),

                        // SUBTOTAL
                        _summaryRow('Sub total : ', cart.subtotal),

                        const SizedBox(height: 9),

                        // DELIVERY FEE
                        _summaryRow('Delivery Fee : ', cart.shippingFee),

                        const SizedBox(height: 9),

                        // TOTAL
                        _summaryRow('Total : ', cart.grandTotal, isTotal: true),

                        const SizedBox(height: 19),

                        // CHECKOUT BUTTON
                        SizedBox(
                          width: double.infinity,
                          height: 56,

                          child: ElevatedButton(
                            onPressed: () {
                              if (cart.items.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Your cart is empty.'),
                                  ),
                                );
                                return;
                              }

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ContactDeliveryScreen(),
                                ),
                              );
                            },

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

  Widget _cartItem(BuildContext context, CartProvider cart, CartItem item) {
    return SizedBox(
      height: 110,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // product ki image show karny kay liye

          ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: SizedBox(
              width: 130,
              height: 110,

              child: AppImage(imageUrl: item.product.imageUrl),
            ),
          ),

          const SizedBox(width: 10),

          // product details kay liye
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // product name show karny kay liye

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

                Row(
                  children: [
                    Flexible(
                      child: Text(
                        item.selectedColor.isEmpty ? '-' : item.selectedColor,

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
                      item.selectedSize.isEmpty ? '-' : item.selectedSize,

                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 7),

                Text(
                  '\$${item.product.price.toStringAsFixed(2)}',

                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),

                const Spacer(),

                // quantity and remove kay liye
                Row(
                  children: [
                    Container(
                      height: 29,

                      padding: const EdgeInsets.symmetric(horizontal: 7),

                      decoration: BoxDecoration(
                        color: lightColor,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // minus karny kay liye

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
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                          ),

                          // quantity kay liye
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
                            margin: const EdgeInsets.symmetric(horizontal: 5),
                          ),

                          // PLUS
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

                    //button remove karny kay liye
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

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: SizedBox(
        width: 17,
        height: 25,

        child: Icon(icon, size: 13, color: primaryColor),
      ),
    );
  }

  Widget _summaryRow(String title, double amount, {bool isTotal = false}) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,

          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
            color: textColor,
          ),
        ),

        Text(
          '\$${amount.toStringAsFixed(2)}',

          style: TextStyle(
            fontSize: isTotal ? 16 : 14,
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
